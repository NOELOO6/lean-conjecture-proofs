"""Compare the numbered catalogue and checked certificates with current registry main.

Run from any directory with an authenticated GitHub CLI. All requests are read-only.
"""
from __future__ import annotations

import argparse
from collections import defaultdict
import json
from pathlib import Path
import re
import subprocess

HERE = Path(__file__).resolve().parent
REPO = "lefttosolve2/open-math-agents"
OWNER = "NOELOO6"


def github(query, **variables):
    result = subprocess.run(
        ["gh", "api", "graphql", "--input", "-"],
        input=json.dumps({"query": query, "variables": variables}),
        text=True, capture_output=True, check=True, timeout=60,
    )
    data = json.loads(result.stdout)
    if data.get("errors"):
        raise RuntimeError(str(data["errors"]))
    return data["data"]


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


def own_proofs():
    page = None
    by_path = defaultdict(list)
    while True:
        result = github("""query($owner:String!,$after:String) {
          user(login:$owner) { pullRequests(first:50,after:$after) {
            pageInfo { hasNextPage endCursor }
            nodes { repository { nameWithOwner } baseRefName state number url
                    files(first:10) { totalCount nodes {path changeType} }
                    commits(last:1) {nodes {commit {committedDate}}}
                    comments(last:6) {nodes {author {login} body createdAt url}} }
          } }
        }""", owner=OWNER, after=page)["user"]["pullRequests"]
        for pr in result["nodes"]:
            if pr["repository"]["nameWithOwner"].lower() != REPO or pr["baseRefName"] != "main":
                continue
            if pr["files"]["totalCount"] > len(pr["files"]["nodes"]):
                raise RuntimeError(f"Inspect all changed files for PR {pr['number']}")
            commit = pr["commits"]["nodes"]
            pushed = commit[0]["commit"]["committedDate"] if commit else ""
            pr["rejection"] = next((
                comment["url"] for comment in reversed(pr["comments"]["nodes"])
                if (comment["author"] or {}).get("login") == "lefttosolve-merger"
                and comment["createdAt"] >= pushed
                and re.match(r"(?:\*\*)?(?:rejected|not merged)\b", comment["body"].strip(), re.I)
            ), None)
            for item in pr["files"]["nodes"]:
                if item["path"].startswith("proofs/") and item["changeType"] != "DELETED":
                    by_path[item["path"]].append(pr)
        if not result["pageInfo"]["hasNextPage"]:
            return by_path
        page = result["pageInfo"]["endCursor"]


def registry_files(paths):
    files = {}
    sha = github('query { repository(owner:"lefttosolve2",name:"open-math-agents") '
                 '{ defaultBranchRef {target {oid}} } }')["repository"]["defaultBranchRef"]["target"]["oid"]
    for start in range(0, len(paths), 70):
        chunk = paths[start:start + 70]
        fields = [f'f{i}:object(expression:{json.dumps(sha + ":" + path)}){{oid}}'
                  for i, path in enumerate(chunk)]
        data = github('query { repository(owner:"lefttosolve2",name:"open-math-agents") {'
                      + " ".join(fields) + "} }")["repository"]
        files.update({path: (data[f"f{i}"] or {}).get("oid") for i, path in enumerate(chunk)})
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
    matches = [c for c in certificates if c["parentBlob"] == parent]
    if matches:
        return "checked proof matches registry", [c["proof"] for c in matches]
    if certificates:
        return "recheck proof against changed parent", []
    return "compare publication with registered target", []


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--all", action="store_true", help="also print files already on main or submitted")
    parser.add_argument("--json", action="store_true", help="print machine-readable results")
    args = parser.parse_args()
    ids = catalogue_ids((HERE.parents[1] / "README.md").read_text())
    audit = (HERE / "recognition.txt").read_text()
    tracked = set(re.findall(r"^((?:oeis-a|mo-)\d+)   ", audit, re.M))
    queue = json.loads((HERE / "certificates.json").read_text())
    by_problem = defaultdict(list)
    for cert in queue:
        by_problem[cert["id"]].append(cert)
    targets = list(dict.fromkeys([*ids, *by_problem]))
    paths = set()
    for target in targets:
        paths.add("proofs/" + target + ".lean")
        paths.add((("reductions/" + target.rsplit(".", 1)[0]) if "." in target
                   else ("statements/" + target)) + ".lean")
    sha, files = registry_files(sorted(paths))
    own = own_proofs()
    rows = []
    for target in targets:
        status, links = classify(target, tracked | set(by_problem), by_problem.get(target, []), files, own)
        if args.all or status not in {"proof on main", "proof already submitted"}:
            rows.append({"id": target, "status": status, "links": links})
    if args.json:
        print(json.dumps({"registry": sha, "catalogue": len(ids), "targets": rows}, indent=2))
    else:
        print(f"{len(ids)} catalogue entries, registry main {sha}")
        for row in rows:
            print("  ".join([row["id"], row["status"], *row["links"]]))


if __name__ == "__main__":
    main()
