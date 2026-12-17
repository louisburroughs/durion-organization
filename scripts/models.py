#!/usr/bin/env python3
"""Pydantic models of the knowledge-graph files (wave 1 of the semantic-tooling migration).

One model for a graph file, one per node type with typed props, and one per edge type. The models
describe every property key in use as it is (The Board, M2, 11 December 2026); a key no model names
still loads, and `unlisted_keys()` reports it. See "Property keys in use" in ontologies/_schemas/README.md
and the migration plan in ontologies/technical/domain-models/reviews/semantic-tooling.md.

The models only read. They never write a graph.yaml: the files hold comments and layout that a model
cannot keep, and journey_apply.py edits them as text.

Usage:
  python3 scripts/models.py             load every graph through the models; prove the data is unchanged
                                        (round trip) and list any property key no model names
Needs PyYAML and Pydantic v2.
"""
from __future__ import annotations

import glob, pathlib, sys
from typing import Annotated, Any, Literal, Union

import yaml
from pydantic import BaseModel, ConfigDict, Field, StrictBool, StrictInt, StrictStr, ValidationError

ROOT = pathlib.Path(__file__).resolve().parent.parent
GRAPHS = ROOT / "ontologies"

# deprecated: still served, being replaced (Proposed; The Board, 17 December 2026, Technical domain map)
Status = Literal["candidate", "draft", "proposed", "accepted", "deprecated", "retired"]
Basis = Literal["map", "proposal"]
Mode = Literal["deterministic", "ai-autonomous", "ai-led-human-approved", "ai-assisted", "human-only"]
NodeId = Annotated[StrictStr, Field(pattern=r"^[a-z][a-z0-9-]*:[a-z0-9][a-z0-9/_-]*$")]


# An optional key is written `name: T = None`, not `Optional[T]`: a key may be left out, but if it is
# present its value must be a T. null is never accepted, as in the hand-kept JSON Schema before wave 2.


class Record(BaseModel):
    """A fixed record: an unknown key is an error, as in the JSON Schema."""
    model_config = ConfigDict(extra="forbid", strict=True, populate_by_name=True)


class Props(BaseModel):
    """Open props: an unknown key loads and is reported by unlisted_keys()."""
    model_config = ConfigDict(extra="allow", strict=True, populate_by_name=True)


# Node props --------------------------------------------------------------------------------------

class TeamProps(Props):
    subtitle: StrictStr = None
    status: Status = None
    decision: StrictStr = None  # the Decisions from review row that approved it


class StructureProps(Props):
    """A domain's or subdomain's approval state (The Board, 15 December 2026)."""
    status: Status = None
    decision: StrictStr = None  # the Decisions from review row that approved it


class CapabilityProps(Props):
    status: Status = None
    basis: Basis = None
    mode: Mode = None
    mode_secondary: list[Mode] = None
    mode_reason: StrictStr = None
    provider: Literal["in-house", "third-party"] = None
    abstract: StrictBool = None  # a slot of an abstract journey
    decision: StrictStr = None  # the Decisions from review row that approved it


class ActorProps(Props):
    status: Status = None
    basis: StrictStr = None     # map or proposal; one role names the decision that added it
    decision: StrictStr = None  # the Decisions from review row that approved it


class StageVariant(Props):
    branch: StrictStr
    roles: list[NodeId]


class Stage(Props):
    name: StrictStr
    roles: list[NodeId] = None
    gap: StrictStr = None
    key: StrictStr = None       # an abstract journey's stable stage key
    of: StrictStr = None        # the abstract stage key a concrete stage follows
    note: StrictStr = None
    variants: list[StageVariant] = None


class Branch(Props):
    key: StrictStr
    when: StrictStr
    from_stage: StrictInt
    to_stage: StrictInt = None  # defaults to the last stage
    rejoins: Union[Literal[False], StrictInt]
    omits: list[NodeId] = None
    decision: StrictStr


class Deviation(Props):
    kind: Literal["add-capability", "omit-capability", "add-stage", "omit-stage", "move-stage", "slot-unfilled"]
    stage: StrictStr
    name: StrictStr = None      # the added stage's name, for add-stage
    capability: NodeId = None
    reason: StrictStr
    decision: StrictStr


class JourneyProps(Props):
    status: Status = None
    basis: Basis = None
    decision: StrictStr = None  # the Decisions from review row that approved it
    kind: Literal["lifecycle", "cycle", "event", "request"] = None
    trigger: StrictStr = None
    outcome: StrictStr = None
    stages: list[Stage] = None
    hands_to: list[StrictStr] = None     # journeys or other work handed on, in words or by id
    hands_from: list[StrictStr] = None
    abstract: StrictBool = None
    branches: list[Branch] = None
    deviations: list[Deviation] = None


class RuleProps(Props):
    status: Status = None
    kind: Literal["policy", "invariant"] = None
    rule_kind: Literal["application-policy", "configurable-policy", "external-constraint", "domain-invariant", "invariant"] = None
    decision: StrictStr = None  # the Decisions from review row that approved it


class DocumentProps(Props):
    status: Status = None
    kind: Literal["specification", "contract", "threat-model"] = None
    contract_kind: Literal["capability", "cross-domain"] = None


class ConceptProps(Props):
    status: Status = None
    glossary: StrictStr = None


# The data and UI layers (Proposed; The Board, 17 December 2026, Technical domain map; no graph in this
# repository uses them yet). Attributes, routes, tokens and component contracts are rows in catalog
# records, never nodes; operations and permissions are generated, never in a graph.yaml.

class LayerProps(Props):
    status: Status = None
    decision: StrictStr = None  # the Decisions from review row that approved it


class EntityProps(LayerProps):
    kind: Literal["entity", "aggregate"] = None


class StateProps(LayerProps):
    initial: StrictBool = None
    terminal: StrictBool = None


# Nodes -------------------------------------------------------------------------------------------

class NodeBase(Record):
    id: NodeId
    label: StrictStr
    description: StrictStr = None
    sources: list[StrictStr] = None


def node(type_name: str, props_model: type[Props]) -> type[NodeBase]:
    return type(f"{type_name}Node", (NodeBase,), {
        "__annotations__": {"type": Literal[type_name], "props": props_model},
        "props": None,
    })


TeamNode = node("Team", TeamProps)
DomainNode = node("Domain", StructureProps)
SubdomainNode = node("Subdomain", StructureProps)
CapabilityNode = node("Capability", CapabilityProps)
JourneyNode = node("Journey", JourneyProps)
ConceptNode = node("Concept", ConceptProps)
ActorNode = node("Actor", ActorProps)
EntityNode = node("Entity", EntityProps)
RuleNode = node("Rule", RuleProps)
ActivityNode = node("Activity", Props)
DocumentNode = node("Document", DocumentProps)
ValueTypeNode = node("ValueType", LayerProps)
StateNode = node("State", StateProps)
EventNode = node("Event", LayerProps)
AuditRequirementNode = node("AuditRequirement", LayerProps)
PersonaNode = node("Persona", LayerProps)
UserGoalNode = node("UserGoal", LayerProps)
ViewNode = node("View", LayerProps)
UIActionNode = node("UIAction", LayerProps)
ArchetypeNode = node("Archetype", LayerProps)
NODE_MODELS = [TeamNode, DomainNode, SubdomainNode, CapabilityNode, JourneyNode, ConceptNode,
               ActorNode, EntityNode, RuleNode, ActivityNode, DocumentNode,
               ValueTypeNode, StateNode, EventNode, AuditRequirementNode,
               PersonaNode, UserGoalNode, ViewNode, UIActionNode, ArchetypeNode]
Node = Annotated[Union[tuple(NODE_MODELS)], Field(discriminator="type")]


# Edge props --------------------------------------------------------------------------------------

class EdgeProps(Props):
    basis: StrictStr = None     # on edges, where the edge came from, in words
    note: StrictStr = None


class RelatesToProps(EdgeProps):
    role: StrictStr = None
    home: StrictBool = None
    subdomains: list[StrictStr] = None


class UsesProps(EdgeProps):
    stage: StrictInt = None
    optional: StrictBool = None
    branch: StrictStr = None
    replaces: NodeId = None
    adds: StrictBool = None


class SequenceProps(EdgeProps):
    """requires, precedes, triggers and parallel_with, the typed edges between capabilities."""
    condition: StrictStr = None
    branch: StrictStr = None


class TransitionProps(EdgeProps):
    """transitions_to, between the states of a closed state model (Proposed, 17 December 2026)."""
    trigger: NodeId = None          # the operation that triggers the transition
    guards: list[NodeId] = None     # the rules that guard it


class RefersToProps(EdgeProps):
    """refers_to, a reference across aggregates (Proposed, 17 December 2026)."""
    cardinality: StrictStr = None
    on_delete: Literal["restrict", "transfer"] = None   # never cascade


class EdgeBase(Record):
    from_: NodeId = Field(alias="from")
    to: NodeId


def edge(type_name: str, props_model: type[Props]) -> type[EdgeBase]:
    return type(f"{type_name.title().replace('_', '')}Edge", (EdgeBase,), {
        "__annotations__": {"type": Literal[type_name], "props": props_model},
        "props": None,
    })


EDGE_MODELS = [
    edge("owned_by", EdgeProps), edge("part_of", EdgeProps), edge("is_a", EdgeProps),
    edge("relates_to", RelatesToProps), edge("requires", SequenceProps), edge("triggers", SequenceProps),
    edge("precedes", SequenceProps), edge("parallel_with", SequenceProps), edge("governed_by", EdgeProps),
    edge("uses", UsesProps), edge("documented_by", EdgeProps),
    # the data and UI layers (Proposed, 17 December 2026)
    edge("transitions_to", TransitionProps), edge("refers_to", RefersToProps), edge("serves", EdgeProps),
    edge("follows_archetype", EdgeProps), edge("supersedes", EdgeProps),
]
Edge = Annotated[Union[tuple(EDGE_MODELS)], Field(discriminator="type")]


# The graph file ----------------------------------------------------------------------------------

class GraphFile(Record):
    graph: StrictStr
    prefix: Annotated[StrictStr, Field(pattern=r"^[a-z][a-z0-9-]*$")]
    version: StrictStr
    nodes: list[Node]
    edges: list[Edge]


def graph_paths() -> list[pathlib.Path]:
    return [pathlib.Path(p) for p in sorted(glob.glob(str(GRAPHS / "*/knowledge-graph/*.yaml")))]


def load(data: dict) -> GraphFile:
    return GraphFile.model_validate(data)


def dump(graph: GraphFile) -> dict:
    """The data as it was read: only the keys the file had."""
    return graph.model_dump(by_alias=True, exclude_unset=True)


def unlisted_keys(graph: GraphFile) -> list[str]:
    """Every property key that loaded but that no model names, with where it was found."""
    found = []

    def walk(where: str, m: Any) -> None:
        if isinstance(m, BaseModel):
            for k in (m.model_extra or {}):
                found.append(f"{where}: props key '{k}' is not listed")
            for name in m.model_fields_set:
                walk(f"{where}.{name}", getattr(m, name))
        elif isinstance(m, list):
            for i, x in enumerate(m):
                walk(f"{where}[{i}]", x)

    for n in graph.nodes:
        walk(n.id, n.props)
    for e in graph.edges:
        walk(f"{e.from_} -[{e.type}]-> {e.to}", e.props)
    return found


# PyYAML's C parser (libyaml) reads the graph files about six times faster than its
# pure-Python one and gives the same data; fall back where libyaml is not built in.
_LOADER = getattr(yaml, "CSafeLoader", yaml.SafeLoader)
_DUMPER = getattr(yaml, "CSafeDumper", yaml.SafeDumper)


def read_yaml(path):
    """The data of a YAML file, read with the fastest safe loader available."""
    return yaml.load(pathlib.Path(path).read_text(), Loader=_LOADER)


def write_yaml(data) -> str:
    """YAML text for data, as yaml.safe_dump(sort_keys=False, allow_unicode=True) writes it."""
    return yaml.dump(data, Dumper=_DUMPER, sort_keys=False, allow_unicode=True)


def validation_messages(err: ValidationError) -> list[str]:
    return [f"{'/'.join(map(str, e['loc']))}: {e['msg']}" for e in err.errors()]


def main() -> int:
    failures, total_nodes, total_edges = 0, 0, 0
    for path in graph_paths():
        rel = path.relative_to(ROOT)
        raw = read_yaml(path) or {}
        try:
            g = load(raw)
        except ValidationError as err:
            failures += 1
            for msg in validation_messages(err):
                print(f"error: {rel}: {msg}")
            continue
        total_nodes, total_edges = total_nodes + len(g.nodes), total_edges + len(g.edges)
        if dump(g) != raw:
            failures += 1
            print(f"error: {rel}: the data loaded through the models differs from the file's data")
        for msg in unlisted_keys(g):
            print(f"warning: {rel}: {msg}")
    print(f"{len(graph_paths())} graph file(s) loaded through the models: {total_nodes} node(s), "
          f"{total_edges} edge(s); round trip {'failed' if failures else 'equal'} ")
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main())
