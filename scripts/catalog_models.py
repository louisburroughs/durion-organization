#!/usr/bin/env python3
"""Pydantic models of the knowledge-catalog files (wave 3 of the semantic-tooling migration).

One model per kind of front matter (capability, contract, policy, invariant, glossary, error
vocabulary), one for a specification's header (the `# key: value` comment lines above `Feature:`),
and one each for an error-code row and a glossary row. The models describe the files as they are:
they only read, and never rewrite an entry. A log (`log.md`) has no front matter, so it has no model.

validate_catalog.py and generate_catalog_index.py read the front matter and the specification
headers through these models. The rows are read here only: no check reads their cells yet.

Usage:
  python3 scripts/catalog_models.py    load every catalog file through the models; prove each front
                                       matter loads to the same data as read directly, and list what
                                       does not load (front matter, headers and rows)
Needs PyYAML and Pydantic v2.
"""
from __future__ import annotations

import glob, os, pathlib, re, sys
from typing import Annotated, Literal, Union

import yaml
from pydantic import Field, StrictStr, ValidationError

from models import NodeId, Record

ROOT = pathlib.Path(__file__).resolve().parent.parent
ONT = ROOT / "ontologies"

Status = Literal["draft", "proposed", "accepted", "retired"]
RuleKind = Literal["external-constraint", "invariant", "application-policy", "configurable-policy"]
CatalogId = Annotated[StrictStr, Field(pattern=r"^[a-z]+:catalog/[a-z0-9/-]+$")]
Version = Annotated[StrictStr, Field(pattern=r"^\d+\.\d+\.\d+$")]
# A source is text. 58 sources hold ": " unquoted, so YAML reads each as a one-key mapping; the
# models accept that as it is (the data is not changed here) and `source_text()` gives it back as text.
Source = Union[StrictStr, dict[StrictStr, StrictStr]]
FOLDERS = {"capabilities": "capability", "policies": "policy", "invariants": "invariant",
           "state-models": "state-model", "contracts": "contract", "specifications": "specification"}


def source_text(s) -> str:
    """A source as the text its author wrote, whether YAML read it as text or as a mapping."""
    if isinstance(s, dict):
        return "; ".join(f"{k}: {v}" for k, v in s.items())
    return str(s)


# Front matter ----------------------------------------------------------------------------------

class Entry(Record):
    id: CatalogId
    status: Status
    steward: StrictStr
    version: Version


class Glossary(Entry):
    kind: Literal["glossary"] = Field("glossary", exclude=True)


class ErrorVocabulary(Entry):
    kind: Literal["errors"] = Field("errors", exclude=True)
    sources: list[Source]


class CapabilityEntry(Entry):
    kind: Literal["capability"] = Field("capability", exclude=True)
    graph_nodes: list[NodeId]
    sources: list[Source]


class RuleEntry(Entry):
    """A policy or an invariant."""
    kind: Literal["policy", "invariant"] = Field("policy", exclude=True)
    supersedes: StrictStr | None
    rule_kind: RuleKind
    graph_nodes: list[NodeId]
    sources: list[Source]


class ContextMapLink(Record):
    from_: StrictStr = Field(alias="from")
    to: StrictStr
    carries: StrictStr
    maps: list[StrictStr]


class Contract(Entry):
    kind: Literal["contract"] = Field("contract", exclude=True)
    supersedes: StrictStr | None
    contract_kind: Literal["capability", "cross-domain"]
    capability: NodeId = None            # a capability contract only
    context_map_link: ContextMapLink = None  # a cross-domain contract only
    graph_nodes: list[NodeId]
    sources: list[Source]


MODELS = {"glossary": Glossary, "errors": ErrorVocabulary, "capability": CapabilityEntry,
          "policy": RuleEntry, "invariant": RuleEntry, "contract": Contract}


# Specification header --------------------------------------------------------------------------

HEADER_KEYS = ("id", "status", "steward", "capability", "sources", "rules", "decisions")


class SpecificationHeader(Record):
    """The `# key: value` lines above `Feature:`. A value may run on over lines that start `#` and
    two or more spaces. Other comment lines in the header are notes for people and are not modelled."""
    id: CatalogId
    status: Status
    steward: StrictStr
    capability: NodeId
    sources: StrictStr = None
    rules: StrictStr = None
    decisions: StrictStr = None


def header_fields(text: str) -> dict:
    head = text.split("\nFeature:", 1)[0]
    out, key = {}, None
    for line in head.splitlines():
        m = re.match(rf"^# ({'|'.join(HEADER_KEYS)}): (.*)$", line)
        if m and m.group(1) not in out:
            key = m.group(1)
            out[key] = m.group(2).strip()
        elif key and re.match(r"^#\s{2,}\S", line):
            out[key] += " " + line[1:].strip()
        else:
            key = None
    return out


# Rows ------------------------------------------------------------------------------------------

def cells(line: str) -> list[str]:
    return [c.strip() for c in re.split(r"(?<!\\)\|", line.strip())[1:-1]]


class ErrorCodeRow(Record):
    """One row of an error vocabulary: Code | Meaning | Raised by | What the caller does next |
    Retry | Rule or decision behind it | Status."""
    code: Annotated[StrictStr, Field(pattern=r"^[a-z]+\.[a-z-]+\.[a-z0-9-]+$")]
    meaning: StrictStr
    raised_by: StrictStr
    next_step: StrictStr
    retry: StrictStr
    basis: StrictStr
    status: Literal["draft", "retired"]

    @classmethod
    def from_line(cls, line: str) -> "ErrorCodeRow":
        c = cells(line)
        if len(c) != 7:
            raise ValueError(f"{len(c)} cells, expected 7")
        return cls(code=c[0].strip("`"), meaning=c[1], raised_by=c[2], next_step=c[3],
                   retry=c[4], basis=c[5], status=c[6])


class GlossaryRow(Record):
    """One row of a glossary: Term | Definition | Related."""
    term: StrictStr
    definition: StrictStr
    related: StrictStr

    @classmethod
    def from_line(cls, line: str) -> "GlossaryRow":
        c = cells(line)
        if len(c) != 3:
            raise ValueError(f"{len(c)} cells, expected 3")
        return cls(term=c[0], definition=c[1], related=c[2])


def error_rows(text: str):
    return [l for l in text.splitlines() if l.startswith("| `")]


def glossary_rows(text: str):
    """The table rows of a glossary: every row but the header (`| Term | ...`) and its divider.
    A term that itself begins with "Term" (Term sheet, Termination case) is a row."""
    return [l for l in text.splitlines()
            if l.startswith("| ") and not l.startswith("| ---") and (cells(l) or [""])[0] != "Term"]


# Loading ---------------------------------------------------------------------------------------

def raw_front_matter(text: str):
    """The front matter as YAML reads it, or None when there is none. Raises yaml.YAMLError."""
    m = re.match(r"---\n(.*?)\n---\n", text, re.S)
    return None if not m else (yaml.safe_load(m.group(1)) or {})


def kind_of(path) -> str | None:
    """The kind of catalog file at path, as validate_catalog.py names it, or None for a file that
    holds no entry (README, index, log) or sits in no known folder."""
    name, folder = os.path.basename(path), pathlib.Path(path).parent.name
    if name in ("README.md", "index.md", "log.md"):
        return None
    if name.endswith(".feature"):
        return "specification"
    if not name.endswith(".md"):
        return None
    if folder == "knowledge-catalog":
        return "glossary"
    if name == "errors.md":
        return "errors"
    return FOLDERS.get(folder)


def load(kind: str, text: str):
    """The model of a file's front matter (or a specification's header). Raises ValidationError."""
    if kind == "specification":
        return SpecificationHeader.model_validate(header_fields(text))
    data = raw_front_matter(text)
    model = MODELS[kind]
    return model.model_validate(dict(data, kind=kind) if model is RuleEntry else data)


def dump(model) -> dict:
    return model.model_dump(by_alias=True, exclude_unset=True, exclude={"kind"})


def messages(e: ValidationError) -> list[str]:
    return [f"{'.'.join(str(p) for p in x['loc']) or '(file)'}: {x['msg']}" for x in e.errors()]


def files():
    return sorted(p for p in glob.glob(str(ONT / "*/knowledge-catalog/**/*"), recursive=True)
                  if not os.path.isdir(p))


def main() -> int:
    loaded, unequal, failed, row_faults, mapped = {}, [], [], [], 0
    codes = terms = 0
    for path in files():
        kind = kind_of(path)
        if kind is None or kind == "state-model":
            continue
        rel = pathlib.Path(path).relative_to(ROOT)
        text = open(path).read()
        try:
            m = load(kind, text)
        except ValidationError as e:
            failed += [f"{rel}: {x}" for x in messages(e)]
            continue
        loaded[kind] = loaded.get(kind, 0) + 1
        if kind != "specification" and dump(m) != raw_front_matter(text):
            unequal.append(str(rel))
        mapped += sum(isinstance(s, dict) for s in getattr(m, "sources", None) or [] if kind != "specification")
        rows = (ErrorCodeRow, error_rows(text)) if kind == "errors" else (GlossaryRow, glossary_rows(text)) if kind == "glossary" else None
        if rows:
            for line in rows[1]:
                try:
                    rows[0].from_line(line)
                    codes += kind == "errors"
                    terms += kind == "glossary"
                except (ValueError, ValidationError) as e:
                    row_faults.append(f"{rel}: row {line[:60]!r}...: {e if isinstance(e, ValueError) else messages(e)[0]}")
    print(f"{sum(loaded.values())} catalog file(s) loaded through the models: "
          + ", ".join(f"{v} {k}" for k, v in sorted(loaded.items())))
    print(f"{codes} error-code row(s) and {terms} glossary row(s) loaded")
    print(f"front matter equal to the data read directly: {'yes' if not unequal else 'NO, ' + str(len(unequal)) + ' file(s)'}")
    for u in unequal:
        print("  unequal:", u)
    print(f"{mapped} source(s) read by YAML as a mapping (\": \" unquoted)")
    for f in failed:
        print("does not load:", f)
    for f in row_faults:
        print("row does not load:", f)
    return 1 if unequal or failed else 0


if __name__ == "__main__":
    sys.exit(main())
