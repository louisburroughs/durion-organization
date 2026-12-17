#!/usr/bin/env python3
"""Assemble each team's tools/permissions.yaml, access-capabilities.yaml and lexicon.yaml.

Sources: the team's tools/operations/*.yaml (hand-written), the knowledge graphs and the
files' own hand-written descriptions. In permissions.yaml and access-capabilities.yaml an
entry marked `described: true` keeps its hand-written text (and, for an access capability,
its permissions, roles and basis) across runs; everything else is regenerated and a missing
description is written as "TODO". lexicon.yaml is generated whole.

Every file is read and written through the models in tool_models.py (wave 4 of the semantic-tooling
migration): a file the models refuse is not written.

Usage: python3 scripts/generate_tools.py [--check]   (needs PyYAML and Pydantic)
"""
import sys
from tools_common import ONT, ROOT, assembled, load_assembled, load_graphs, load_operations, dump

NOTE = ("# {what} Assembled by scripts/generate_tools.py from operations/*.yaml and the graphs.\n"
        "# {edit}\n"
        "# {state}: nothing here is implemented, and a permission listed here grants nothing.\n")
DRAFT = "Draft"
ACCEPTED = ("Accepted with the team's tool designs (approval round 7), for the decided operations only; "
            "a proposed operation's permission stays a proposal")
prefixes, nodes, edges = load_graphs()
owner = {e["from"]: e["to"] for e in edges if e["type"] == "owned_by" and ":capability/" in e["from"]}
check = "--check" in sys.argv
stale = []


def existing(path, key):
    if not path.exists():
        return {}
    data = load_assembled(path)
    return {x["id"]: x for x in data.get(key) or [] if x.get("described")}


def write(path, text):
    old = path.read_text() if path.exists() else None
    if old == text:
        return
    if check:
        stale.append(str(path.relative_to(ROOT)))
    else:
        path.write_text(text)
        print(f"wrote {path.relative_to(ROOT)}")


for team, prefix in sorted(prefixes.items()):
    files = [d for _, d, _, _ in load_operations(team) if isinstance(d, dict)]
    # the assembled files follow the operations files: accepted once every one of them is
    status = "accepted" if files and all(f.get("status") == "accepted" for f in files) else "draft"
    state = ACCEPTED if status == "accepted" else DRAFT
    if not files:
        continue
    tools = ONT / team / "tools"

    # permissions.yaml: one permission per operation
    kept = existing(tools / "permissions.yaml", "permissions")
    perms = []
    for f in files:
        for op in f.get("operations") or []:
            pid = op.get("permission")
            if not pid:
                continue
            old = kept.get(pid, {})
            perms.append({
                "id": pid, "capability": f.get("capability"), "kind": op.get("kind"),
                "operations": [op.get("id")],
                "personal_data": any(x.get("personal_data") for x in (op.get("inputs") or []) + (op.get("outputs") or [])),
                "approval": bool((op.get("approval") or {}).get("required")),
                "ai_agent": (op.get("callers") or {}).get("ai_agent"),
                "description": old.get("description", "TODO"), "described": bool(old),
            })
    write(tools / "permissions.yaml", dump(
        NOTE.format(state=state, what="Every permission this team's tool design defines.",
                    edit="Edit only `description`, and set `described: true` to keep it."),
        assembled("permissions.yaml", {"id": f"{prefix}:tools/permissions", "status": status, "generated_from": ["operations/*.yaml"],
         "permissions": perms})))

    # access-capabilities.yaml: hand-described bundles are kept; the rest are drafted per capability
    perm_ids = {p["id"] for p in perms}
    kept = existing(tools / "access-capabilities.yaml", "access_capabilities")
    bundles, covered = [], set()
    for b in kept.values():
        b = dict(b)
        b["permissions"] = [p for p in b.get("permissions") or [] if p in perm_ids]
        if b["permissions"]:
            bundles.append(b)
            covered |= set(b["permissions"])
    for f in files:
        cap = f.get("capability") or ""
        left = [op["permission"] for op in f.get("operations") or [] if op.get("permission") and op["permission"] not in covered]
        bid = f"{prefix}:access/{cap.split('/')[-1]}"
        same = next((b for b in bundles if b["id"] == bid and b.get("described")), None)
        if left and same is None and bid in kept:
            # described bundle whose old permissions are all gone: keep its text for the new ones
            same = dict(kept[bid], permissions=[])
            bundles.append(same)
        if left and same:
            # a described bundle already has this capability's id: add the permissions to it and
            # keep its text (open register 5, mgmt5-039); list each one so the change is seen
            same["permissions"] = same["permissions"] + left
            covered |= set(left)
            for p in left:
                print(f"added {p} to described bundle {bid}")
        elif left:
            bundles.append({"id": bid, "label": "TODO", "description": "TODO",
                            "described": False, "permissions": left,
                            **({"basis": "owned_by", "roles": [owner[cap]]} if cap in owner else
                               # no accountable role yet (a parked role question): the operations' calling roles
                               {"basis": "callers", "roles": sorted({r for op in f.get("operations") or []
                                                                     for r in (op.get("callers") or {}).get("roles") or []})})})
    bundles.sort(key=lambda b: b["id"])
    write(tools / "access-capabilities.yaml", dump(
        NOTE.format(state=state, what="Job-shaped bundles of permissions, each described as work a role does.",
                    edit="A bundle marked `described: true` is kept as written; the others are drafts."),
        assembled("access-capabilities.yaml", {"id": f"{prefix}:tools/access-capabilities", "status": status, "access_capabilities": bundles})))

    # lexicon.yaml: each glossary term and what it leads to
    ops_by_cap = {}
    for f in files:
        ops_by_cap.setdefault(f.get("capability"), []).extend(op.get("id") for op in f.get("operations") or [])
    entries = []
    for nid, n in sorted(nodes.items()):
        if not nid.startswith(f"{prefix}:term/"):
            continue
        linked = sorted({e["to"] for e in edges if e["from"] == nid and e["type"] == "relates_to"}
                        | {e["from"] for e in edges if e["to"] == nid and e["type"] == "relates_to"})
        kind = lambda k: [x for x in linked if f":{k}/" in x]
        capabilities = kind("capability")
        entry = {"key": nid, "terms": {"en": [n["label"]]}, "capabilities": capabilities,
                 "rules": kind("policy") + kind("invariant"),
                 "operations": [o for c in capabilities for o in ops_by_cap.get(c, [])],
                 "documents": kind("contract") + kind("specification"),
                 "related": kind("term") + kind("journey")}
        entries.append(entry)
    write(tools / "lexicon.yaml", dump(
        NOTE.format(state=state, what="For each glossary term: the capabilities, rules, operations and documents it leads to.",
                    edit="Generated whole. Never edit by hand: change the glossary, the graph or operations/."),
        assembled("lexicon.yaml", {"id": f"{prefix}:tools/lexicon", "status": status, "language_default": "en", "entries": entries})))

if stale:
    print("Out of date (run python3 scripts/generate_tools.py):\n  " + "\n  ".join(stale))
    sys.exit(1)
print("tools files are up to date" if check else "done")
