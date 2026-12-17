#!/usr/bin/env python3
"""Pydantic models of the tool-design files (wave 4 of the semantic-tooling migration).

One model for an operations file (`tools/operations/<capability-slug>.yaml`, hand-written) with its
operations, inputs, outputs, callers, approval and events, and one each for the three assembled
files (`permissions.yaml`, `access-capabilities.yaml`, `lexicon.yaml`). The models describe the
files as they are and stop at the design stage: they define no OpenAPI, no MCP input schema and
nothing that runs (the condition of AI & Agent Engineering, MCP tool generation).

tools_common.py loads every operations file through them, so validate_tools.py and
generate_tools.py read the same model; generate_tools.py and journey_apply.py build the assembled
files through them before writing.

Usage:
  python3 scripts/tool_models.py   load every operations file and assembled file through the models;
                                   prove each loads to the same data as read directly
Needs PyYAML and Pydantic v2.
"""
from __future__ import annotations

import glob, pathlib, sys
from typing import Annotated, Literal

import yaml
from pydantic import Field, StrictBool, StrictInt, StrictStr, ValidationError

from catalog_models import CatalogId, Version
from models import Mode, NodeId, Record

ROOT = pathlib.Path(__file__).resolve().parent.parent
ONT = ROOT / "ontologies"

Status = Literal["draft", "proposed", "accepted", "deprecated", "retired"]
AiAgent = Literal["none", "with_person", "unattended"]
ToolsId = Annotated[StrictStr, Field(pattern=r"^[a-z]+:tools/[a-z0-9/-]+$")]
OperationId = Annotated[StrictStr, Field(pattern=r"^[a-z]+:operation/[a-z0-9-]+/[a-z0-9-]+$")]
PermissionId = Annotated[StrictStr, Field(pattern=r"^[a-z]+:permission/[a-z0-9-]+/[a-z0-9-]+$")]


# Operations files ------------------------------------------------------------------------------

class Input(Record):
    fact: StrictStr
    from_: StrictStr = Field(alias="from")   # a graph node, "external party: ..." or "open"
    required: Literal["always", "conditional", "open"]
    personal_data: StrictBool
    note: StrictStr = None


class Output(Record):
    fact: StrictStr
    to: StrictStr                            # a graph node, "external party: ..." or "open"
    personal_data: StrictBool
    note: StrictStr = None


class Callers(Record):
    roles: list[NodeId]
    ai_agent: AiAgent
    on_behalf_of: Literal["required", "not_applicable"]


class Approval(Record):
    required: StrictBool
    moment: Literal["before_effect", "after_effect"]
    approver_role: NodeId = None
    approver: StrictStr = None               # an approver stated in words, with no role id (pt-039)
    what_is_approved: StrictStr


class Operation(Record):
    id: OperationId
    purpose: StrictStr
    kind: Literal["query", "command", "event"]
    mode: Mode = None                        # one of the capability's secondary modes (mgmt-082)
    when_to_use: StrictStr
    when_not_to_use: StrictStr
    inputs: list[Input]
    outputs: list[Output]
    preconditions: list[StrictInt]           # numbers in the contract's Preconditions
    guarantees: list[StrictInt]              # numbers in the contract's Guarantees
    errors: list[StrictStr]
    permission: PermissionId
    callers: Callers
    approval: Approval = None
    open: StrictBool = None
    open_note: StrictStr = None
    proposed: StrictBool = None              # true: no decision settles the operation (approval round 7)
    proposed_note: StrictStr = None          # the term, code, row or open point it rests on
    note: StrictStr = None


class Event(Record):
    id: Annotated[StrictStr, Field(pattern=r"^[a-z]+:event/[a-z0-9-]+/[a-z0-9-]+$")]
    fact: StrictStr
    direction: Literal["emits", "consumes"]
    operation: OperationId = None
    counterpart: NodeId
    cross_domain_contract: CatalogId
    personal_data: StrictBool
    proposed: StrictBool = None              # true: its contract row does not settle the event
    proposed_note: StrictStr = None


class OperationsFile(Record):
    id: ToolsId
    status: Status
    steward: StrictStr
    version: Version
    decision: StrictStr = None               # the Decisions from review row that accepted the file
    capability: NodeId
    contract: CatalogId
    mode: Mode
    mode_secondary: list[Mode] = None        # as in the graph
    provider: Literal["in-house", "third-party"]
    realization: Literal["not_decided", "build", "buy", "open_source", "buy_and_extend", "provider_handover", "manual"]
    realization_note: StrictStr
    operations: list[Operation]
    events: list[Event] = None
    open_questions: list[StrictStr]


# Assembled files -------------------------------------------------------------------------------

class Permission(Record):
    id: PermissionId
    capability: NodeId
    kind: Literal["query", "command", "event"]
    operations: list[OperationId]
    personal_data: StrictBool
    approval: StrictBool
    ai_agent: AiAgent
    description: StrictStr                   # "TODO" until written; kept when described is true
    described: StrictBool


class PermissionsFile(Record):
    id: ToolsId
    status: Status
    generated_from: list[StrictStr]
    permissions: list[Permission]


class AccessCapability(Record):
    id: Annotated[StrictStr, Field(pattern=r"^[a-z]+:access/[a-z0-9-]+$")]
    label: StrictStr | None
    description: StrictStr | None
    described: StrictBool
    permissions: list[PermissionId]
    basis: Literal["owned_by", "callers", "contributes", "cross-team-caller", "manual"] | None
    roles: list[NodeId]


class AccessCapabilitiesFile(Record):
    id: ToolsId
    status: Status
    access_capabilities: list[AccessCapability]


class LexiconEntry(Record):
    key: NodeId
    terms: dict[StrictStr, list[StrictStr]]  # language code to terms
    capabilities: list[NodeId]
    rules: list[NodeId]
    operations: list[OperationId]
    documents: list[NodeId]
    related: list[NodeId]


class LexiconFile(Record):
    id: ToolsId
    status: Status
    language_default: StrictStr
    entries: list[LexiconEntry]


ASSEMBLED = {"permissions.yaml": PermissionsFile, "access-capabilities.yaml": AccessCapabilitiesFile,
             "lexicon.yaml": LexiconFile}


def dump(model) -> dict:
    return model.model_dump(by_alias=True, exclude_unset=True)


def messages(e: ValidationError) -> list[str]:
    return [f"{'.'.join(str(p) for p in x['loc']) or '(file)'}: {x['msg']}" for x in e.errors()]


def main() -> int:
    loaded, unequal, failed = {}, [], []
    paths = [(p, OperationsFile) for p in sorted(glob.glob(str(ONT / "*/tools/operations/*.yaml")))]
    paths += [(p, ASSEMBLED[pathlib.Path(p).name]) for name in ASSEMBLED
              for p in sorted(glob.glob(str(ONT / f"*/tools/{name}")))]
    ops = 0
    for p, model in paths:
        rel = pathlib.Path(p).relative_to(ROOT)
        raw = yaml.safe_load(open(p))
        try:
            m = model.model_validate(raw)
        except ValidationError as e:
            failed += [f"{rel}: {x}" for x in messages(e)]
            continue
        loaded[model.__name__] = loaded.get(model.__name__, 0) + 1
        ops += len(m.operations) if model is OperationsFile else 0
        if dump(m) != raw:
            unequal.append(str(rel))
    print(f"{sum(loaded.values())} tool file(s) loaded through the models: "
          + ", ".join(f"{v} {k}" for k, v in sorted(loaded.items())) + f"; {ops} operation(s)")
    print(f"data equal to the data read directly: {'yes' if not unequal else 'NO, ' + str(len(unequal)) + ' file(s)'}")
    for u in unequal:
        print("  unequal:", u)
    for f in failed:
        print("does not load:", f)
    return 1 if unequal or failed else 0


if __name__ == "__main__":
    sys.exit(main())
