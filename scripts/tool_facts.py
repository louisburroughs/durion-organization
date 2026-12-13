"""The tool designs' facts as a private RDF graph, for the group F shapes only (wave 8 of the
semantic-tooling migration).

The group F shapes (ontologies/_schemas/shapes/tool-checks.ttl) are validate_tools.py's checks that
test the graph, written as SHACL. They need some facts of the tool designs next to the graph. This
module builds those facts as a graph of their own, named <BASE>/tools, under the four conditions
The Board confirmed on 12 December 2026 (Technical domain map, Decisions from review; the migration
plan's "Group F"):

1. Only facts the checks read. This module carries fewer than the agreed list allows: only what a
   group F shape reads. Per tool design: its id (from its path), its team, capability, mode and
   provider. Per operation: id, kind, own mode, permission, the ids its inputs come from and its
   outputs go to, calling roles, AI-agent caller, whether it has an approval, whether approval is
   required, the approval's moment, the approver's role, and whether the approver is named only in
   words (yes or no; the words stay out). Per event: id, direction, counterpart, operation. From the
   assembled files: the permission ids listed, and each access capability's id, roles and
   permissions. No prose, and no contract, error code, status or `open`: the checks on those stay in
   validate_tools.py.
2. No vocabulary that looks like an interface: the terms are the repository's own (design,
   operation, event entry, access capability), in their own namespace, <BASE>/vocab/design#.
3. Private to the checks: built in memory, never written to a file, never part of
   build/rdf/knowledge-graph.ttl, the competency queries or the graph tool's loader
   (scripts/graph_store.py). Only validate_tools.py (which runs the group F shapes as its checks
   since wave 9, 12 December 2026), validate_shapes.py and seeded_tool_checks.py call it.
   The list of facts in 1 is fixed: a new fact needs a decision of its own (AI & Agent
   Engineering's conditions for wave 9, the first of which keeps P1).
4. No operation becomes a node in any graph.yaml. Here operations are resources, because a shape needs
   something to check.

A file the models in tool_models.py refuse is left out: validate_tools.py reports the refusal as an
error, as a graph file that does not load stays out of the graph export and validate_graphs.py reports it.

Needs PyYAML, Pydantic v2 and rdflib.
"""
from __future__ import annotations

import pathlib

import yaml
from rdflib import RDF, Graph, Literal, Namespace, URIRef, XSD

import export_rdf as ex
from tools_common import ONT, load_operations

DVD = Namespace(f"{ex.BASE}/vocab/design#")
NAME = URIRef(f"{ex.BASE}/tools")    # the private graph's name


def ref(x):
    """An id-shaped value as the IRI of that id; anything else ("open", "external party: ...") as text."""
    return ex.iri(x) if isinstance(x, str) and ex.ID.match(x) else Literal(str(x))


def flag(v: bool) -> Literal:
    return Literal(bool(v), datatype=XSD.boolean)


def build(prefixes: dict[str, str], ont: pathlib.Path = ONT) -> Graph:
    """The private graph of tool-design facts. `prefixes` maps a team folder to its graph prefix."""
    g = Graph(identifier=NAME)
    g.bind("dvd", DVD)
    for team, prefix in sorted(prefixes.items()):
        t = ex.iri(f"{prefix}:team")
        for path, d, problem, refusals in load_operations(team, ont):
            if problem or refusals or not isinstance(d, dict):
                continue    # stays in Python
            # The id as the path gives it, as validate_tools.py reads the slug from the path; a
            # different `id` in the file is a format error that stays in Python.
            f = ex.iri(f"{prefix}:tools/operations/{path.stem}")
            g.add((f, RDF.type, DVD.Design))
            g.add((f, DVD.team, t))
            g.add((f, DVD.capability, ref(d["capability"])))
            g.add((f, DVD.mode, Literal(d["mode"])))
            g.add((f, DVD.provider, Literal(d["provider"])))
            for op in d.get("operations") or []:
                o = ex.iri(op["id"])
                g.add((f, DVD.operation, o))
                g.add((o, RDF.type, DVD.Operation))
                g.add((o, DVD.kind, Literal(op["kind"])))
                if op.get("mode"):
                    g.add((o, DVD.mode, Literal(op["mode"])))
                g.add((o, DVD.permission, ref(op["permission"])))
                for x in op.get("inputs") or []:
                    g.add((o, DVD.inputFrom, ref(x["from"])))
                for x in op.get("outputs") or []:
                    g.add((o, DVD.outputTo, ref(x["to"])))
                callers = op.get("callers") or {}
                for r in callers.get("roles") or []:
                    g.add((o, DVD.callerRole, ref(r)))
                g.add((o, DVD.aiAgent, Literal(callers["ai_agent"])))
                approval = op.get("approval") or {}
                g.add((o, DVD.hasApproval, flag(approval)))
                if approval:
                    g.add((o, DVD.approvalRequired, flag(approval.get("required"))))
                    g.add((o, DVD.approvalMoment, Literal(approval["moment"])))
                    if approval.get("approver_role"):
                        g.add((o, DVD.approverRole, ref(approval["approver_role"])))
                    g.add((o, DVD.approverInWords,
                           flag("approver_role" not in approval and approval.get("approver"))))
            for i, ev in enumerate(d.get("events") or [], 1):
                e = URIRef(f"{f}#event-{i}")
                g.add((f, DVD.event, e))
                g.add((e, RDF.type, DVD.EventEntry))
                g.add((e, DVD.eventId, Literal(ev["id"])))
                g.add((e, DVD.direction, Literal(ev["direction"])))
                g.add((e, DVD.counterpart, ref(ev["counterpart"])))
                if ev.get("operation"):
                    g.add((e, DVD.eventOperation, ref(ev["operation"])))
        tools = ont / team / "tools"
        pf, af = tools / "permissions.yaml", tools / "access-capabilities.yaml"
        if not pf.exists() or not af.exists():
            continue    # validate_tools.py reports it and checks nothing else of the team's assembled files
        p_iri, a_iri = ex.iri(f"{prefix}:tools/permissions"), ex.iri(f"{prefix}:tools/access-capabilities")
        g.add((p_iri, RDF.type, DVD.PermissionList))
        g.add((a_iri, RDF.type, DVD.AccessList))
        g.add((p_iri, DVD.team, t))
        g.add((a_iri, DVD.team, t))
        for p in (yaml.load(pf.read_text(), Loader=_LOADER) or {}).get("permissions") or []:
            g.add((p_iri, DVD.lists, ref(p["id"])))
        for i, b in enumerate((yaml.load(af.read_text(), Loader=_LOADER) or {}).get("access_capabilities") or [], 1):
            a = URIRef(f"{a_iri}#access-{i}")
            g.add((a_iri, DVD.accessCapability, a))
            g.add((a, RDF.type, DVD.AccessCapability))
            g.add((a, DVD.accessId, Literal(str(b.get("id")))))
            for r in b.get("roles") or []:
                g.add((a, DVD.role, ref(r)))
            for p in b.get("permissions") or []:
                g.add((a, DVD.grants, ref(p)))
    return g


_LOADER = getattr(yaml, "CSafeLoader", yaml.SafeLoader)


def subject(data: Graph, focus) -> str:
    """The id a finding is about: a node's id; for an event or access-capability entry, its file's id and the
    entry's own id (`<file id>#<event or access id>`), as validate_tools.py names them."""
    base, _, frag = str(focus).partition("#")
    owner = ex.to_id(URIRef(base))
    if frag.startswith("event-"):
        return f"{owner}#{data.value(focus, DVD.eventId)}"
    if frag.startswith("access-"):
        return f"{owner}#{data.value(focus, DVD.accessId)}"
    return ex.to_id(focus)

