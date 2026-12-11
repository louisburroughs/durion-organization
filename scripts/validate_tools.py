#!/usr/bin/env python3
"""Check every team's tool design (tools/operations/*.yaml and the assembled files).

Errors: a file that does not parse or whose id does not match its path; a capability, contract,
role, subdomain or cross-domain contract that does not exist; mode or provider that differs
from the graph; a precondition or guarantee number the contract does not have; an error code
no errors.md defines; an action whose verb is not on the list for its kind; a permission that
is not the operation's own; a duplicate operation id; an approval that breaks the rule for the
capability's mode (or for the secondary mode an operation names in `mode`, open register mgmt-082;
an approver may be stated in words as `approver` with no role id, open register pt-039); a provider hand-over without a hand-over and a hand-back; `open: true`
without a note; more than eight sentences of when-to-use; a permission in no access capability;
an access capability with no role.
Warnings (printed, do not fail): a third-party capability realized as build or manual; an
event another file should mirror and does not; a description still "TODO".
Operations files are read through the models in tool_models.py; what a model refuses is an error.
Prints coverage. Usage: python3 scripts/validate_tools.py   (needs PyYAML and Pydantic)
"""
import glob, pathlib, re, sys
import yaml
from tools_common import ONT, ROOT, load_graphs, load_operations

VERBS = {"query": {"read", "list", "check"},
         "command": {"request", "record", "propose", "approve", "decline", "issue", "publish",
                     "hand-over", "withdraw", "dispose"},
         "event": {"notify"}}
MODES = {"deterministic", "ai-autonomous", "ai-led-human-approved", "ai-assisted", "human-only"}
REALIZATIONS = {"not_decided", "build", "buy", "provider_handover", "manual"}
STATUSES = {"draft", "proposed", "accepted", "retired"}
errors, warnings = [], []
prefixes, nodes, edges = load_graphs()


def err(path, msg):
    errors.append(f"{pathlib.Path(path).relative_to(ROOT)}: {msg}")


def warn(path, msg):
    warnings.append(f"{pathlib.Path(path).relative_to(ROOT)}: {msg}")


# contracts: numbered preconditions and guarantees; error codes
contracts, codes = {}, set()
for p in glob.glob(str(ONT / "*/knowledge-catalog/contracts/*.md")):
    text = open(p).read()
    if p.endswith("errors.md"):
        codes |= set(re.findall(r"^\| `([a-z]+\.[a-z-]+\.[a-z0-9-]+)`", text, re.M))
        continue
    m = re.search(r"^id: *(\S+)", text, re.M)
    if not m:
        continue
    numbered = {}
    for section in ("Preconditions", "Guarantees"):
        body = re.search(rf"^## {section}\n(.*?)(?=^## |\Z)", text, re.S | re.M)
        numbered[section] = {int(n) for n in re.findall(r"^(\d+)\. ", body.group(1) if body else "", re.M)}
    contracts[m.group(1).strip("\"'")] = numbered


def party(x):
    return x == "open" or x in nodes or str(x).startswith("external party:")


def role(x):
    return x in nodes and nodes[x]["type"] == "Actor"


op_ids, events, n_ops, n_files, n_open = {}, [], 0, 0, 0
realized = {}
for team, prefix in sorted(prefixes.items()):
    perms_used = set()
    for path, d, problem, refusals in load_operations(team):
        n_files += 1
        if problem or not isinstance(d, dict):
            err(path, f"does not parse: {problem}")
            continue
        for r in refusals:
            err(path, f"model: {r}")
        slug = path.stem
        if d.get("id") != f"{prefix}:tools/operations/{slug}":
            err(path, f"id {d.get('id')} does not match the path")
        if d.get("status") not in STATUSES:
            err(path, f"unknown status {d.get('status')}")
        cap = d.get("capability")
        if cap != f"{prefix}:capability/{slug}" or cap not in nodes:
            err(path, f"capability {cap} is not this team's graph node for {slug}")
            continue
        props = nodes[cap].get("props") or {}
        mode = d.get("mode")
        if mode != props.get("mode"):
            err(path, f"mode {mode} differs from the graph ({props.get('mode')})")
        if d.get("provider") != props.get("provider"):
            err(path, f"provider {d.get('provider')} differs from the graph ({props.get('provider')})")
        contract = d.get("contract")
        if contract not in contracts:
            err(path, f"contract {contract} does not exist")
        numbered = contracts.get(contract, {"Preconditions": set(), "Guarantees": set()})
        real = d.get("realization")
        realized[real] = realized.get(real, 0) + 1
        if real not in REALIZATIONS:
            err(path, f"unknown realization {real}")
        if d.get("provider") == "third-party" and real in ("build", "manual"):
            warn(path, f"a third-party capability realized as {real}")
        ops = d.get("operations") or []
        if not ops:
            err(path, "no operations")
        actions = []
        for op in ops:
            n_ops += 1
            oid = op.get("id", "")
            m = re.fullmatch(rf"{prefix}:operation/{re.escape(slug)}/([a-z0-9-]+)", oid)
            if not m:
                err(path, f"operation id {oid} is not {prefix}:operation/{slug}/<action>")
                continue
            action, kind = m.group(1), op.get("kind")
            actions.append(action)
            if oid in op_ids:
                err(path, f"duplicate operation id {oid}")
            op_ids[oid] = path
            verbs = VERBS.get(kind)
            if verbs is None:
                err(path, f"{oid}: unknown kind {kind}")
                continue
            if not any(action == v or action.startswith(v + "-") for v in verbs):
                err(path, f"{oid}: the verb of a {kind} must be one of {', '.join(sorted(verbs))}")
            if op.get("permission") != f"{prefix}:permission/{slug}/{action}":
                err(path, f"{oid}: permission must be {prefix}:permission/{slug}/{action}")
            perms_used.add(op.get("permission"))
            for key, section in (("preconditions", "Preconditions"), ("guarantees", "Guarantees")):
                for n in op.get(key) or []:
                    if n not in numbered[section]:
                        err(path, f"{oid}: the contract has no {section.lower()[:-1]} {n}")
            for code in op.get("errors") or []:
                if code not in codes:
                    err(path, f"{oid}: error code {code} is not defined in any errors.md")
            for x in op.get("inputs") or []:
                if not party(x.get("from")):
                    err(path, f"{oid}: input from {x.get('from')!r} is not a graph node, an external party or open")
                if x.get("required") not in ("always", "conditional", "open"):
                    err(path, f"{oid}: input `required` must be always, conditional or open")
            for x in op.get("outputs") or []:
                if not party(x.get("to")):
                    err(path, f"{oid}: output to {x.get('to')!r} is not a graph node, an external party or open")
            callers = op.get("callers") or {}
            agent = callers.get("ai_agent")
            if agent not in ("none", "with_person", "unattended"):
                err(path, f"{oid}: callers.ai_agent must be none, with_person or unattended")
            for r in callers.get("roles") or []:
                if not role(r):
                    err(path, f"{oid}: caller {r} is not a role in a graph")
            if not callers.get("roles"):
                err(path, f"{oid}: no calling role")
            approval = op.get("approval") or {}
            needed = bool(approval.get("required"))
            if approval and "approver_role" not in approval and approval.get("approver"):
                pass  # an approver stated in words, with no role id (open register pt-039)
            elif approval and not role(approval.get("approver_role")):
                err(path, f"{oid}: approver {approval.get('approver_role')} is not a role in a graph")
            # An operation may name one of the capability's secondary modes (open register mgmt-082):
            # the rules below then follow that mode instead of the primary one.
            op_mode = op.get("mode") or mode
            if op.get("mode") and op_mode != mode and op_mode not in (props.get("mode_secondary") or []):
                err(path, f"{oid}: mode {op_mode} is neither the capability's mode nor one of its secondary modes")
            if kind == "query" and approval:
                err(path, f"{oid}: a query has no approval")
            if action.startswith(("approve-", "decline-")) and agent == "unattended":
                err(path, f"{oid}: approving or declining is never unattended")
            if kind == "command":
                if op_mode == "ai-led-human-approved" and not (needed and approval.get("moment") == "before_effect"):
                    err(path, f"{oid}: an AI-led, human-approved command needs approval before effect")
                if op_mode == "ai-autonomous" and not (agent == "unattended" and approval.get("moment") == "after_effect"):
                    err(path, f"{oid}: an AI-autonomous command is unattended with review after effect")
                if op_mode == "ai-assisted" and agent == "unattended":
                    err(path, f"{oid}: an AI-assisted command is never unattended")
            if op_mode == "human-only" and agent != "none":
                err(path, f"{oid}: a human-only capability allows no AI agent")
            if op.get("open"):
                n_open += 1
                if not op.get("open_note"):
                    err(path, f"{oid}: open without a note")
            text = f"{op.get('when_to_use') or ''} {op.get('when_not_to_use') or ''}"
            if not text.strip():
                err(path, f"{oid}: no when_to_use")
            elif len(re.findall(r"[.!?](?:\s|$)", text)) > 8:
                err(path, f"{oid}: more than eight sentences of when_to_use and when_not_to_use")
        if real == "provider_handover" and not (any(a.startswith("hand-over-") for a in actions)
                                                and any(a.startswith("record-") for a in actions)):
            err(path, "a provider hand-over needs a hand-over operation and one that records what comes back")
        for ev in d.get("events") or []:
            if ev.get("cross_domain_contract") not in contracts:
                err(path, f"event {ev.get('id')}: cross-domain contract {ev.get('cross_domain_contract')} does not exist")
            if ev.get("counterpart") not in nodes:
                err(path, f"event {ev.get('id')}: counterpart {ev.get('counterpart')} is not a graph node")
            if ev.get("direction") not in ("emits", "consumes"):
                err(path, f"event {ev.get('id')}: direction must be emits or consumes")
            # who emits an event is read from the file that lists it, never from the id's prefix
            # (mgmt3-050), so another team's prefix is not an error; an emitting entry names an
            # operation of this same file (open register 5, tech5-015)
            file_ops = {op.get("id") for op in d.get("operations") or []}
            if ev.get("operation") and (not str(ev["operation"]).startswith(f"{prefix}:operation/{slug}/")
                                        or (ev.get("direction") == "emits" and ev["operation"] not in file_ops)):
                err(path, f"event {ev.get('id')}: operation is not one of this file's")
            if not re.fullmatch(r"[a-z]+:event/[a-z0-9-]+/[a-z0-9-]+", str(ev.get("id"))):
                err(path, f"event id {ev.get('id')} is not <prefix>:event/<capability-slug>/<fact-slug>")
            events.append((path, ev))

    # assembled files
    tools = ONT / team / "tools"
    if not perms_used:
        continue
    pf, af = tools / "permissions.yaml", tools / "access-capabilities.yaml"
    if not pf.exists() or not af.exists():
        err(tools, "permissions.yaml or access-capabilities.yaml is missing (run scripts/generate_tools.py)")
        continue
    listed = {p["id"]: p for p in (yaml.safe_load(open(pf)) or {}).get("permissions") or []}
    bundled = set()
    for b in (yaml.safe_load(open(af)) or {}).get("access_capabilities") or []:
        bundled |= set(b.get("permissions") or [])
        if not re.fullmatch(rf"{prefix}:access/[a-z0-9-]+", str(b.get("id"))):
            err(af, f"access capability id {b.get('id')} is not {prefix}:access/<slug>")
        for p in b.get("permissions") or []:
            if p not in listed:
                err(af, f"{b.get('id')}: permission {p} is not in permissions.yaml")
        if not b.get("roles"):
            err(af, f"{b.get('id')}: no role holds it")
        for r in b.get("roles") or []:
            if not role(r):
                err(af, f"{b.get('id')}: {r} is not a role in a graph")
        if b.get("basis") not in ("owned_by", "callers", "contributes", "cross-team-caller", "manual"):
            err(af, f"{b.get('id')}: unknown basis {b.get('basis')}")
        if "TODO" in (b.get("label"), b.get("description")):
            warn(af, f"{b.get('id')}: label or description still TODO")
    for p in sorted(perms_used):
        if p not in listed:
            err(pf, f"permission {p} is missing (run scripts/generate_tools.py)")
        elif listed[p].get("description") == "TODO":
            warn(pf, f"{p}: description still TODO")
        if p not in bundled:
            err(af, f"permission {p} is in no access capability")

# an event one file emits or consumes should be mirrored by the file on the other side
sides = {}
for path, ev in events:
    sides.setdefault(ev.get("id"), set()).add(ev.get("direction"))
for path, ev in events:
    if len(sides[ev.get("id")]) < 2:
        other = "consumes" if ev.get("direction") == "emits" else "emits"
        warn(path, f"event {ev.get('id')}: no tool design {other} it")

caps = sum(n["type"] == "Capability" and not (n.get("props") or {}).get("abstract") for n in nodes.values())
for w in warnings:
    print("warning:", w)
if errors:
    print("\n".join(errors))
    print(f"\n{len(errors)} error(s)")
    sys.exit(1)
print(f"OK: {n_files} tool designs, {n_ops} operations ({n_open} open), {len(events)} event references, "
      f"{len(warnings)} warning(s)")
print(f"Coverage: {n_files} of {caps} capabilities have a tool design. Realization: "
      + ", ".join(f"{v} {k}" for k, v in sorted(realized.items(), key=lambda kv: str(kv[0]))))
