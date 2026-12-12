"""Shared loading for generate_tools.py and validate_tools.py. Needs PyYAML and Pydantic.

Operations files are read through the models in tool_models.py (wave 4 of the semantic-tooling
migration), so both scripts read the same model.
"""
import glob, pathlib
import yaml
from pydantic import ValidationError

import tool_models as tm

ROOT = pathlib.Path(__file__).resolve().parent.parent
ONT = ROOT / "ontologies"


def load_graphs():
    """Return (prefix by team folder, node by id, edge list) over every graph."""
    prefixes, nodes, edges = {}, {}, []
    for g in sorted(glob.glob(str(ONT / "*/knowledge-graph/graph.yaml"))):
        data = yaml.safe_load(open(g))
        prefixes[pathlib.Path(g).parts[-3]] = data["prefix"]
        for n in data["nodes"]:
            nodes[n["id"]] = n
        edges += data["edges"]
    return prefixes, nodes, edges


def load_operations(team, ont=ONT):
    """Return [(path, data or None, error or None, refusals)] for a team's operations files, sorted.
    `ont` is the ontologies folder (another one for the seeded faults of compare_tool_checks.py).

    data is the file read through tool_models.OperationsFile. Where the model refuses it, refusals
    lists the reasons and data is the file as YAML reads it, so the other checks still run."""
    out = []
    for p in sorted(glob.glob(str(ont / team / "tools/operations/*.yaml"))):
        try:
            raw = yaml.safe_load(open(p))
        except yaml.YAMLError as e:
            out.append((pathlib.Path(p), None, str(e).replace("\n", " "), []))
            continue
        try:
            out.append((pathlib.Path(p), tm.dump(tm.OperationsFile.model_validate(raw)), None, []))
        except ValidationError as e:
            out.append((pathlib.Path(p), raw, None, tm.messages(e)))
    return out


def load_assembled(path):
    """An assembled file (permissions, access capabilities or lexicon) read through its model;
    {} when the file does not exist."""
    if not path.exists():
        return {}
    return tm.dump(tm.ASSEMBLED[path.name].model_validate(yaml.safe_load(open(path)) or {}))


def assembled(name, data):
    """The data of an assembled file, checked by its model before it is written. Raises ValidationError."""
    return tm.dump(tm.ASSEMBLED[name].model_validate(data))


def dump(header, data):
    body = yaml.safe_dump(data, sort_keys=False, allow_unicode=True, width=10000, default_flow_style=False)
    return header + body
