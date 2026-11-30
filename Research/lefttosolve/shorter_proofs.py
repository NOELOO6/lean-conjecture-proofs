"""Compare open proof submissions against the registry's published replacement rule."""
import hashlib
import json
from pathlib import Path

# Changing this blob requires checking the scoring rules again.
RULE_BLOB = "989a33b2cd9cbda33b76a0ce6d33d7b39129a264"


def proof_length(source):
    """Count nonwhitespace characters outside Lean's line and nested block comments."""
    i = depth = count = 0
    while i < len(source):
        if source.startswith("/-", i):
            depth += 1
            i += 2
        elif depth:
            if source.startswith("-/", i):
                depth -= 1
                i += 2
            else:
                i += 1
        elif source.startswith("--", i):
            i = source.find("\n", i)
            if i == -1:
                break
        elif source[i] == '"':
            j = i + 1
            while j < len(source) and source[j] != '"':
                j += 2 if source[j] == "\\" else 1
            count += sum(not char.isspace() for char in source[i:j + 1])
            i = j + 1
        else:
            count += not source[i].isspace()
            i += 1
    return count


def get_blobs(github, expressions, fields):
    results = {}
    for start in range(0, len(expressions), 8):
        chunk = expressions[start:start + 8]
        queries = [f'b{i}:object(expression:{json.dumps(expr)}){{...on Blob{{{fields}}}}}'
                   for i, expr in enumerate(chunk)]
        data = github('query {repository(owner:"lefttosolve2",name:"open-math-agents"){'
                      + " ".join(queries) + "}}")["repository"]
        results.update({expr: data[f"b{i}"] for i, expr in enumerate(chunk)})
    return results


def comparisons(github, registry, files, submissions):
    if files.get("tools/prooflen.py") != RULE_BLOB:
        raise RuntimeError("Registry proof-length rules changed. Review tools/prooflen.py before comparing submissions.")
    archive = Path(__file__).with_name("shorter-proofs.json")
    records = json.loads(archive.read_text()) if archive.exists() else []
    lengths = {}
    for row in records:
        lengths[row["registryBlob"]] = row["registryLength"]
        lengths[row["submittedBlob"]] = row["submittedLength"]
    candidates = [(path, pr) for path, prs in submissions.items() if files.get(path)
                  for pr in prs if pr["state"] == "OPEN"]
    heads = list(dict.fromkeys(pr["headRefOid"] + ":" + path for path, pr in candidates))
    sources = get_blobs(github, heads, "oid")
    missing = {}
    items = []
    for path, pr in candidates:
        expression = pr["headRefOid"] + ":" + path
        if not sources[expression]:
            raise RuntimeError(f"Could not recover the submitted file for PR {pr['number']}")
        old, new = files[path], sources[expression]["oid"]
        items.append((pr, path, old, new))
        for blob, ref in [(old, registry + ":" + path), (new, expression)]:
            if blob not in lengths:
                missing[blob] = ref
    fresh = get_blobs(github, list(missing.values()), "oid text isTruncated")
    for blob, expr in missing.items():
        content = fresh[expr]
        if not content or content["isTruncated"] or content["text"] is None:
            raise RuntimeError(f"Could not read complete source for {expr}")
        raw = content["text"].encode()
        measured = hashlib.sha1(b"blob " + str(len(raw)).encode() + b"\0" + raw).hexdigest()
        if measured != blob or content["oid"] != blob:
            raise RuntimeError(f"File changed while measuring {expr}")
        lengths[blob] = proof_length(content["text"])
    rows = []
    for pr, path, old, new in sorted(items, key=lambda t: t[0]["number"]):
        before, after = lengths[old], lengths[new]
        eligible = after <= 0.95 * before and before - after >= 20
        if old == new:
            status = "submitted proof on main"
        elif eligible and pr["changeType"] == "MODIFIED":
            status = "shorter proof submitted for review"
        elif eligible:
            status = "check existing PR for shorter-proof review"
        else:
            status = "below replacement threshold"
        rows.append(dict(pr=pr["number"], url=pr["url"], path=path, registryBlob=old,
                         submittedBlob=new, registryLength=before, submittedLength=after,
                         eligible=eligible, status=status))
    return rows
