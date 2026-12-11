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
from typing import Annotated, Any, Literal, Optional, Union

import yaml
from pydantic import BaseModel, ConfigDict, Field, StrictBool, StrictInt, StrictStr, ValidationError

ROOT = pathlib.Path(__file__).resolve().parent.parent
GRAPHS = ROOT / "ontologies"

Status = Literal["candidate", "draft", "proposed", "accepted", "retired"]
Basis = Literal["map", "proposal"]
Mode = Literal["deterministic", "ai-autonomous", "ai-led-human-approved", "ai-assisted", "human-only"]
NodeId = Annotated[StrictStr, Field(pattern=r"^[a-z][a-z0-9-]*:[a-z0-9][a-z0-9/_-]*$")]


class Record(BaseModel):
    """A fixed record: an unknown key is an error, as in the JSON Schema."""
    model_config = ConfigDict(extra="forbid", strict=True, populate_by_name=True)


class Props(BaseModel):
    """Open props: an unknown key loads and is reported by unlisted_keys()."""
    model_config = ConfigDict(extra="allow", strict=True, populate_by_name=True)


# Node props --------------------------------------------------------------------------------------

class TeamProps(Props):
    subtitle: Optional[StrictStr] = None


class CapabilityProps(Props):
    status: Optional[Status] = None
    basis: Optional[Basis] = None
    mode: Optional[Mode] = None
    mode_secondary: Optional[list[Mode]] = None
    mode_reason: Optional[StrictStr] = None
    provider: Optional[Literal["in-house", "third-party"]] = None
    abstract: Optional[StrictBool] = None  # a slot of an abstract journey


class ActorProps(Props):
    status: Optional[Status] = None
    basis: Optional[StrictStr] = None     # map or proposal; one role names the decision that added it


class StageVariant(Props):
    branch: StrictStr
    roles: list[NodeId]


class Stage(Props):
    name: StrictStr
    roles: Optional[list[NodeId]] = None
    gap: Optional[StrictStr] = None
    key: Optional[StrictStr] = None       # an abstract journey's stable stage key
    of: Optional[StrictStr] = None        # the abstract stage key a concrete stage follows
    note: Optional[StrictStr] = None
    variants: Optional[list[StageVariant]] = None


class Branch(Props):
    key: StrictStr
    when: StrictStr
    from_stage: StrictInt
    to_stage: Optional[StrictInt] = None  # defaults to the last stage
    rejoins: Union[Literal[False], StrictInt]
    omits: Optional[list[NodeId]] = None
    decision: StrictStr


class Deviation(Props):
    kind: Literal["add-capability", "omit-capability", "add-stage", "omit-stage", "move-stage", "slot-unfilled"]
    stage: StrictStr
    name: Optional[StrictStr] = None      # the added stage's name, for add-stage
    capability: Optional[NodeId] = None
    reason: StrictStr
    decision: StrictStr


class JourneyProps(Props):
    status: Optional[Status] = None
    basis: Optional[Basis] = None
    kind: Optional[Literal["lifecycle", "cycle", "event", "request"]] = None
    trigger: Optional[StrictStr] = None
    outcome: Optional[StrictStr] = None
    stages: Optional[list[Stage]] = None
    hands_to: Optional[list[StrictStr]] = None     # journeys or other work handed on, in words or by id
    hands_from: Optional[list[StrictStr]] = None
    abstract: Optional[StrictBool] = None
    branches: Optional[list[Branch]] = None
    deviations: Optional[list[Deviation]] = None


class RuleProps(Props):
    status: Optional[Status] = None
    kind: Optional[Literal["policy", "invariant"]] = None
    rule_kind: Optional[Literal["application-policy", "configurable-policy", "external-constraint", "domain-invariant", "invariant"]] = None


class DocumentProps(Props):
    status: Optional[Status] = None
    kind: Optional[Literal["specification", "contract"]] = None
    contract_kind: Optional[Literal["capability", "cross-domain"]] = None


class ConceptProps(Props):
    status: Optional[Status] = None
    glossary: Optional[StrictStr] = None


# Nodes -------------------------------------------------------------------------------------------

class NodeBase(Record):
    id: NodeId
    label: StrictStr
    description: Optional[StrictStr] = None
    sources: Optional[list[StrictStr]] = None


def node(type_name: str, props_model: type[Props]) -> type[NodeBase]:
    return type(f"{type_name}Node", (NodeBase,), {
        "__annotations__": {"type": Literal[type_name], "props": Optional[props_model]},
        "props": None,
    })


TeamNode = node("Team", TeamProps)
DomainNode = node("Domain", Props)
SubdomainNode = node("Subdomain", Props)
CapabilityNode = node("Capability", CapabilityProps)
JourneyNode = node("Journey", JourneyProps)
ConceptNode = node("Concept", ConceptProps)
ActorNode = node("Actor", ActorProps)
EntityNode = node("Entity", Props)
RuleNode = node("Rule", RuleProps)
ActivityNode = node("Activity", Props)
DocumentNode = node("Document", DocumentProps)
NODE_MODELS = [TeamNode, DomainNode, SubdomainNode, CapabilityNode, JourneyNode, ConceptNode,
               ActorNode, EntityNode, RuleNode, ActivityNode, DocumentNode]
Node = Annotated[Union[tuple(NODE_MODELS)], Field(discriminator="type")]


# Edge props --------------------------------------------------------------------------------------

class EdgeProps(Props):
    basis: Optional[StrictStr] = None     # on edges, where the edge came from, in words
    note: Optional[StrictStr] = None


class RelatesToProps(EdgeProps):
    role: Optional[StrictStr] = None
    home: Optional[StrictBool] = None
    subdomains: Optional[list[StrictStr]] = None


class UsesProps(EdgeProps):
    stage: Optional[StrictInt] = None
    optional: Optional[StrictBool] = None
    branch: Optional[StrictStr] = None
    replaces: Optional[NodeId] = None
    adds: Optional[StrictBool] = None


class SequenceProps(EdgeProps):
    """requires, precedes, triggers and parallel_with, the typed edges between capabilities."""
    condition: Optional[StrictStr] = None
    branch: Optional[StrictStr] = None


class EdgeBase(Record):
    from_: NodeId = Field(alias="from")
    to: NodeId


def edge(type_name: str, props_model: type[Props]) -> type[EdgeBase]:
    return type(f"{type_name.title().replace('_', '')}Edge", (EdgeBase,), {
        "__annotations__": {"type": Literal[type_name], "props": Optional[props_model]},
        "props": None,
    })


EDGE_MODELS = [
    edge("owned_by", EdgeProps), edge("part_of", EdgeProps), edge("is_a", EdgeProps),
    edge("relates_to", RelatesToProps), edge("requires", SequenceProps), edge("triggers", SequenceProps),
    edge("precedes", SequenceProps), edge("parallel_with", SequenceProps), edge("governed_by", EdgeProps),
    edge("uses", UsesProps), edge("documented_by", EdgeProps),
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


def validation_messages(err: ValidationError) -> list[str]:
    return [f"{'/'.join(map(str, e['loc']))}: {e['msg']}" for e in err.errors()]


def main() -> int:
    failures, total_nodes, total_edges = 0, 0, 0
    for path in graph_paths():
        rel = path.relative_to(ROOT)
        raw = yaml.safe_load(path.read_text()) or {}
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
