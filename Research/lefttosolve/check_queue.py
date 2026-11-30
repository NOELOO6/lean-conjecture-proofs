"""Compare published results and checked certificates with current registry main.

Run from any directory with an authenticated GitHub CLI. All requests are read-only.
"""
from __future__ import annotations

import argparse
from collections import defaultdict
import json
from pathlib import Path
import re
import subprocess
import time

HERE = Path(__file__).resolve().parent
REPO = "lefttosolve2/open-math-agents"
OWNER = "NOELOO6"


def github(query, **variables):
    for delay in (0, 2, 5):
        if delay:
            time.sleep(delay)
        try:
            result = subprocess.run(
                ["gh", "api", "graphql", "--input", "-"],
                input=json.dumps({"query": query, "variables": variables}),
                text=True, capture_output=True, timeout=45,
            )
        except subprocess.TimeoutExpired:
            reason = "GitHub query timed out"
            continue
        if result.returncode:
            reason = result.stderr.strip() or "GitHub query failed"
            continue
        data = json.loads(result.stdout)
        if not data.get("errors"):
            return data["data"]
        reason = str(data["errors"])
    raise RuntimeError(reason)


def catalogue_ids(readme):
    ids = []
    for line in readme.splitlines():
        if not re.match(r"^\| #\d+ \|", line):
            continue
        label = line.split("|")[2].strip()
        match = re.match(r"(A|MO)\s*(\d+)\b", label)
        if not match:
            raise ValueError(f"Unrecognized numbered catalogue entry {label!r}")
        prefix, digits = match.groups()
        ids.append(("oeis-a" if prefix == "A" else "mo-") + digits)
    if not ids or len(ids) != len(set(ids)):
        raise ValueError("Expected distinct problem IDs in the numbered README table")
    return ids


def published_solution_ids(directory):
    ids = set()
    for path in directory.glob("*.md"):
        match = re.match(r"^(A|MO)(\d+)(?:-|\.)", path.name)
        if match:
            prefix, digits = match.groups()
            ids.add(("oeis-a" if prefix == "A" else "mo-") + digits)
    return ids


def verified_files(pr):
    listed = pr["files"]
    if listed and listed["totalCount"] == 1:
        return listed["nodes"]
    live = github('''query($n:Int!){repository(owner:"lefttosolve2",name:"open-math-agents"){
        pullRequest(number:$n){baseRef{target{oid}} headRefOid potentialMergeCommit{
        oid parents(first:2){nodes{oid}}}}}}''', n=pr["number"])["repository"]["pullRequest"]
    merge = live["potentialMergeCommit"]
    comparison = None
    if merge:
        parents = merge["parents"]["nodes"]
        if len(parents) == 2 and parents[1]["oid"] == live["headRefOid"]:
            comparison = (parents[0]["oid"], merge["oid"])
    if comparison is None and live.get("baseRef") and live.get("headRefOid"):
        comparison = (live["baseRef"]["target"]["oid"], live["headRefOid"])
    if comparison:
        base, head = comparison
        raw = subprocess.check_output(
            ["gh", "api", f"repos/{REPO}/compare/{base}...{head}", "--jq",
             "[.files[] | {path:.filename,changeType:(.status|ascii_upcase)}]"],
            text=True, timeout=60,
        )
        return json.loads(raw)
    if not listed or listed["totalCount"] > len(listed["nodes"]):
        raise RuntimeError(f"Could not verify all changed files for PR {pr['number']}")
    return listed["nodes"]


def own_proofs(staged_paths=()):
    page = None
    prs = []
    while True:
        result = github("""query($owner:String!,$after:String) {
          user(login:$owner) { pullRequests(first:80,after:$after) {
            pageInfo { hasNextPage endCursor }
            nodes { repository { nameWithOwner } baseRefName state number url headRefOid }
          } }
        }""", owner=OWNER, after=page)["user"]["pullRequests"]
        prs.extend(pr for pr in result["nodes"] if
                   pr["repository"]["nameWithOwner"].lower() == REPO and pr["baseRefName"] == "main")
        if not result["pageInfo"]["hasNextPage"]:
            break
        page = result["pageInfo"]["endCursor"]

    archive = HERE / "shorter-proofs.json"
    replacements = json.loads(archive.read_text()) if archive.exists() else []
    known = {(r["pr"], r["head"]): r["path"] for r in replacements if r.get("head")}
    by_path = defaultdict(list)
    for start in range(0, len(prs), 12):
        batch = prs[start:start + 12]
        fields = []
        for pr in batch:
            selected = ["headRefOid"]
            if (pr["number"], pr["headRefOid"]) not in known:
                selected.append("files(first:2){totalCount nodes{path changeType}}")
            if pr["state"] == "OPEN":
                selected.extend(["commits(last:1){nodes{commit{committedDate}}}",
                                 "comments(last:6){nodes{author{login} body createdAt url}}"])
            fields.append(f'p{pr["number"]}:pullRequest(number:{pr["number"]}){{' + " ".join(selected) + "}")
        details = github('query{repository(owner:"lefttosolve2",name:"open-math-agents"){' +
                         " ".join(fields) + "}}")["repository"]
        for pr in batch:
            detail = details[f'p{pr["number"]}']
            pr.update(detail)
            cached = known.get((pr["number"], pr["headRefOid"]))
            if cached:
                changed = [{"path": cached, "changeType": "MODIFIED"}]
            else:
                pr.setdefault("files", None)
                changed = verified_files(pr)
            commits = pr.get("commits", {}).get("nodes", [])
            pushed = commits[0]["commit"]["committedDate"] if commits else ""
            pr["rejection"] = next((
                comment["url"] for comment in reversed(pr.get("comments", {}).get("nodes", []))
                if (comment["author"] or {}).get("login") == "lefttosolve-merger"
                and comment["createdAt"] >= pushed
                and re.match(r"(?:\*\*)?(?:rejected|not merged)\b", comment["body"].strip(), re.I)
            ), None)
            for item in changed:
                if (item["path"].startswith("proofs/") or item["path"] in staged_paths) and item["changeType"] not in {"REMOVED", "DELETED"}:
                    by_path[item["path"]].append({**pr, "changeType": item["changeType"]})
    return by_path


def registry_api(endpoint):
    raw = subprocess.check_output(
        ["gh", "api", f"repos/{REPO}/{endpoint}"], text=True, timeout=90,
    )
    return json.loads(raw)


def registry_tree_files(tree_sha, paths):
    trees = {}

    def entries(sha):
        if sha not in trees:
            tree = registry_api(f"git/trees/{sha}")
            if tree["truncated"]:
                raise RuntimeError(f"GitHub returned an incomplete registry tree {sha}")
            trees[sha] = {entry["path"]: entry for entry in tree["tree"]}
        return trees[sha]

    files = {}
    for path in paths:
        entry = {"sha": tree_sha, "type": "tree"}
        for part in path.split("/"):
            if entry is None or entry["type"] != "tree":
                entry = None
                break
            entry = entries(entry["sha"]).get(part)
        files[path] = entry["sha"] if entry else None
    return files


def registry_files(paths):
    head = registry_api("commits/main")
    sha = head["sha"]
    files = {}
    try:
        for start in range(0, len(paths), 70):
            chunk = paths[start:start + 70]
            fields = [f'f{i}:object(expression:{json.dumps(sha + ":" + path)}){{oid}}'
                      for i, path in enumerate(chunk)]
            data = github('query { repository(owner:"lefttosolve2",name:"open-math-agents") {'
                          + " ".join(fields) + "} }")["repository"]
            files.update({path: (data[f"f{i}"] or {}).get("oid") for i, path in enumerate(chunk)})
    except RuntimeError:
        files = registry_tree_files(head["commit"]["tree"]["sha"], paths)
    return sha, files


def classify(problem, tracked, certificates, files, submissions):
    proof_path = "proofs/" + problem + ".lean"
    parent_path = (("reductions/" + problem.rsplit(".", 1)[0]) if "." in problem
                   else ("statements/" + problem)) + ".lean"
    if files[proof_path]:
        return "proof on main", []
    existing = submissions.get(proof_path, [])
    rejected = [pr["rejection"] for pr in existing if pr["state"] == "OPEN" and pr.get("rejection")]
    if rejected:
        return "inspect checker rejection on existing PR", rejected
    active = [pr["url"] for pr in existing if pr["state"] in {"OPEN", "MERGED"}]
    if active:
        return "proof already submitted", active
    if existing:
        return "inspect previously closed proof PR", [pr["url"] for pr in existing]
    if problem not in tracked:
        return "review new catalogue entry", []
    parent = files[parent_path]
    if not parent:
        return "waiting for registered parent", []
    matches = [c for c in certificates if c["parentBlob"] == parent and
               all(files[path] == sha for path, sha in c.get("dependencies", {}).items())]
    if matches:
        return "checked proof matches registry", [c["proof"] for c in matches]
    if certificates:
        return "recheck proof against changed parent", []
    return "compare publication with registered target", []


def staged_status(item, files, submissions):
    path = item["path"]
    if files[path]:
        return ("file on main" if files[path] == item["blob"] else "different file on main"), []
    existing = submissions.get(path, [])
    if existing:
        return "inspect existing submission", [pr["url"] for pr in existing]
    parents = item["dependencies"]
    if any(files[parent] and files[parent] != blob for parent, blob in parents.items()):
        return "recheck changed prerequisite", [item["source"]]
    if any(not files[parent] for parent in parents):
        return "waiting for registered prerequisite", []
    return "checked staged file matches registry", [item["source"], item["check"]]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--all", action="store_true", help="also print files already on main or submitted")
    parser.add_argument("--json", action="store_true", help="print machine-readable results")
    parser.add_argument("--replacements", action="store_true",
                        help="also check all open proof PRs against the shortest-proof rule")
    args = parser.parse_args()
    ids = catalogue_ids((HERE.parents[1] / "README.md").read_text())
    publications = published_solution_ids(HERE.parents[1] / "solutions")
    supplementary = {entry["id"] for entry in json.loads((HERE / "supplementary.json").read_text())}
    audit = (HERE / "recognition.txt").read_text()
    tracked = set(re.findall(r"^((?:oeis-a|mo-)\d+)   ", audit, re.M))
    queue = json.loads((HERE / "certificates.json").read_text())
    by_problem = defaultdict(list)
    for cert in queue:
        by_problem[cert["id"]].append(cert)
    targets = list(dict.fromkeys([*ids, *sorted(publications | supplementary), *by_problem]))
    paths = set()
    for cert in queue:
        paths.update(cert.get("dependencies", {}))
    for target in targets:
        paths.add("proofs/" + target + ".lean")
        paths.add((("reductions/" + target.rsplit(".", 1)[0]) if "." in target
                   else ("statements/" + target)) + ".lean")
    staged = json.loads((HERE / "staged-submissions.json").read_text())
    staged_paths = {item["path"] for item in staged}
    paths.update(staged_paths)
    for item in staged:
        paths.update(item["dependencies"])
    own = own_proofs(staged_paths)
    if args.replacements:
        paths.add("tools/prooflen.py")
        paths.update(path for path, prs in own.items() if any(pr["state"] == "OPEN" for pr in prs))
    sha, files = registry_files(sorted(paths))
    rows = []
    for target in targets:
        status, links = classify(target, tracked | supplementary | set(by_problem),
                                 by_problem.get(target, []), files, own)
        if status == "review new catalogue entry" and target not in ids:
            status = "review newly published supplementary result"
        if args.all or status not in {"proof on main", "proof already submitted"}:
            rows.append({"id": target, "status": status, "links": links})
    for item in staged:
        status, links = staged_status(item, files, own)
        if args.all or status not in {"file on main", "waiting for registered prerequisite"}:
            rows.append({"id": item["path"], "status": status, "links": links})
    additional = len((publications | supplementary) - set(ids))
    results = {"registry": sha, "catalogue": len(ids), "supplementary": additional, "targets": rows}
    if args.replacements:
        from shorter_proofs import comparisons
        results["replacements"] = comparisons(github, sha, files, own)
    if args.json:
        print(json.dumps(results, indent=2))
    else:
        print(f"{len(ids)} numbered entries and {additional} supplementary problems, registry main {sha}")
        for row in rows:
            print("  ".join([row["id"], row["status"], *row["links"]]))
        for replacement in results.get("replacements", []):
            print(f"#{replacement['pr']}  {replacement['path']}  {replacement['status']}  "
                  f"{replacement['registryLength']} → {replacement['submittedLength']}")


if __name__ == "__main__":
    main()
