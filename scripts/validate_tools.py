#!/usr/bin/env python3
"""Check every team's tool design (tools/operations/*.yaml and the assembled files).

Errors: a file that does not parse or whose id does not match its path; a contract or cross-domain
contract that does not exist; a precondition or guarantee number the contract does not have; an
error code no errors.md defines; an action whose verb is not on the list for its kind; a permission
that is not the operation's own; a duplicate operation id; approving or declining unattended; a
provider hand-over without a hand-over and a hand-back; `open: true` without a note; more than eight
sentences of when-to-use; an id that does not follow its pattern; an unknown status, realization,
kind, basis or value.
Warnings (printed, do not fail): a third-party capability realized as build or manual; a description
still "TODO".
Operations files are read through the models in tool_models.py; what a model refuses is an error.

The checks that test the graph (F1 to F22: the capability, mode and provider against the graph; inputs,
outputs, callers, approvers and event counterparts that are not graph nodes or roles; the approval rules
for each mode; an event's operation; the assembled permissions and access capabilities; and, as a
warning, an event the other side does not mirror) are SHACL shapes, in
ontologies/_schemas/shapes/tool-checks.ttl. They were Python here until wave 9 of the semantic-tooling
migration retired them (The Board, for Governance, 12 December 2026, on AI & Agent Engineering's
conditions). This script runs them over the RDF export of the graphs and the tool designs' private facts
(scripts/tool_facts.py), both built in memory and never written; a file the models refuse is left out of
those facts, and its refusal is reported here as an error. scripts/seeded_tool_checks.py checks that the
shapes still catch every seeded fault.
Prints coverage. Usage: python3 scripts/validate_tools.py
(needs PyYAML, Pydantic v2, rdflib and pySHACL)
"""
import glob, pathlib, re, sys
import yaml
from rdflib import Graph

import export_rdf as ex
import models
import tool_facts as tf
import validate_shapes as vs
import check_result

check_result.install()   # a crash exits 2 (could not run), never 1 (findings)
from tools_common import ONT, ROOT, load_graphs, load_operations

CHECKS = ONT / "_schemas" / "shapes" / "tool-checks.ttl"

VERBS = {"query": {"read", "list", "check"},
         "command": {"request", "record", "propose", "approve", "decline", "issue", "publish",
                     "hand-over", "withdraw", "dispose"},
         "event": {"notify"}}
MODES = {"deterministic", "ai-autonomous", "ai-led-human-approved", "ai-assisted", "human-only"}
REALIZATIONS = {"not_decided", "build", "buy", "open_source", "buy_and_extend", "provider_handover", "manual"}
STATUSES = {"draft", "proposed", "accepted", "deprecated", "retired"}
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
            continue    # F1, a shape, reports it; nothing further is checked here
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
                if x.get("required") not in ("always", "conditional", "open"):
                    err(path, f"{oid}: input `required` must be always, conditional or open")
            callers = op.get("callers") or {}
            agent = callers.get("ai_agent")
            if agent not in ("none", "with_person", "unattended"):
                err(path, f"{oid}: callers.ai_agent must be none, with_person or unattended")
            if action.startswith(("approve-", "decline-")) and agent == "unattended":
                err(path, f"{oid}: approving or declining is never unattended")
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
            if ev.get("direction") not in ("emits", "consumes"):
                err(path, f"event {ev.get('id')}: direction must be emits or consumes")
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
    for b in (yaml.safe_load(open(af)) or {}).get("access_capabilities") or []:
        if not re.fullmatch(rf"{prefix}:access/[a-z0-9-]+", str(b.get("id"))):
            err(af, f"access capability id {b.get('id')} is not {prefix}:access/<slug>")
        if b.get("basis") not in ("owned_by", "callers", "contributes", "cross-team-caller", "manual"):
            err(af, f"{b.get('id')}: unknown basis {b.get('basis')}")
        if "TODO" in (b.get("label"), b.get("description")):
            warn(af, f"{b.get('id')}: label or description still TODO")
    for p in sorted(perms_used):
        if p in listed and listed[p].get("description") == "TODO":
            warn(pf, f"{p}: description still TODO")


def graph_checks():
    """The checks that test the graph (F1 to F22), as shapes over the export and the tool designs' private
    facts. A graph file the models refuse is reported by validate_graphs.py; then the shapes cannot run, and
    that is said."""
    graphs = []
    for g in models.graph_paths():
        try:
            graphs.append((models.read_yaml(g)["prefix"], models.load(models.read_yaml(g))))
        except Exception as e:      # noqa: BLE001 - any refusal: validate_graphs.py names it
            errors.append(f"{g.relative_to(ROOT)}: does not load ({type(e).__name__}), so the graph checks "
                          f"of the tool designs did not run; see validate_graphs.py")
            return
    e = ex.Exporter()
    e.run(graphs)
    for t in tf.build(prefixes, ONT):
        e.g.add(t)
    for name, severity, focus, message in vs.findings(e.g, Graph().parse(CHECKS, format="turtle")):
        (errors if severity == "Violation" else warnings).append(f"{focus}: {message} ({name})")


graph_checks()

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
