"""Shared loading for generate_tools.py and validate_tools.py. Needs PyYAML."""
import glob, pathlib
import yaml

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


def load_operations(team):
    """Return [(path, data or None, error or None)] for a team's operations files, sorted."""
    out = []
    for p in sorted(glob.glob(str(ONT / team / "tools/operations/*.yaml"))):
        try:
            out.append((pathlib.Path(p), yaml.safe_load(open(p)), None))
        except yaml.YAMLError as e:
            out.append((pathlib.Path(p), None, str(e).replace("\n", " ")))
    return out


def dump(header, data):
    body = yaml.safe_dump(data, sort_keys=False, allow_unicode=True, width=10000, default_flow_style=False)
    return header + body
