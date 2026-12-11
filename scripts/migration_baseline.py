#!/usr/bin/env python3
"""Wave 0 of the semantic-tooling migration plan: count the content and save every check's output.

The plan is in ontologies/technical/domain-models/reviews/semantic-tooling.md ("Migration plan").
This script changes no content. It writes, into build/migration-baseline/ (not committed):

  counts.json         every count below, read with a YAML parser where the content is YAML
  checks/<name>.txt   the output and exit code of each of the eight repository checks
  summary.md          the counts beside the plan's table, with every difference listed

Later waves compare against this baseline: the same counts, and the same check output line for line.
Usage: python3 scripts/migration_baseline.py [--out DIR] [--no-checks]
Needs PyYAML (and jsonschema, as validate_graphs.py does, for its full output).
"""
import argparse, collections, glob, json, pathlib, re, subprocess, sys
import yaml

ROOT = pathlib.Path(__file__).resolve().parent.parent
ONT = ROOT / "ontologies"
TEAMS = ["management", "business-support", "technical", "product-team"]

# The checks CI runs (.github/workflows/checks.yml), in the same order.
CHECKS = [
    ("validate_graphs", ["scripts/validate_graphs.py"]),
    ("generate_agents_check", ["scripts/generate_agents.py", "--check"]),
    ("generate_capability_maps_check", ["scripts/generate_capability_maps.py", "--check"]),
    ("validate_catalog", ["scripts/validate_catalog.py"]),
    ("generate_catalog_index_check", ["scripts/generate_catalog_index.py", "--check"]),
    ("validate_tools", ["scripts/validate_tools.py"]),
    ("generate_tools_check", ["scripts/generate_tools.py", "--check"]),
    ("generate_diagrams_check", ["scripts/generate_diagrams.py", "--check"]),
]

# The plan's table ("What all current content is"), counted with line searches on 11 December 2026.
PLAN = {
    "graph.nodes": 5096, "graph.edges": 16543, "graph.edges_with_props": 11435,
    "graph.uses_with_stage": 5489, "graph.edges_with_role": 3294, "graph.abstract_nodes": 7,
    "graph.journeys_with_deviations": 4, "graph.journeys_with_branches": 6,
    "graph.variants_lists": 7, "graph.branched_uses_edges": 11, "graph.comment_lines": 185,
    "graph.nodes_by_type.Concept": 1807, "graph.nodes_by_type.Document": 1640,
    "graph.nodes_by_type.Capability": 711, "graph.nodes_by_type.Journey": 545,
    "graph.nodes_by_type.Actor": 140, "graph.nodes_by_type.Rule": 106,
    "graph.edges_by_type.uses": 5491, "graph.edges_by_type.relates_to": 3843,
    "graph.edges_by_type.is_a": 28,
    "schema.node_types": 11, "schema.edge_types": 11,
    "catalog.capabilities": 711, "catalog.contracts": 953, "catalog.policies": 105,
    "catalog.invariants": 2, "catalog.error_vocabularies": 4, "catalog.glossaries": 4,
    "catalog.logs": 4, "catalog.specifications": 699,
    "catalog.error_codes": 5012, "catalog.glossary_rows": 1757, "catalog.scenarios": 5422,
    "tools.operation_files": 695, "tools.operations": 3006, "tools.permissions": 3006,
    "tools.permissions_described": 2973, "tools.access_capabilities": 1735,
    "tools.access_capabilities_described": 1719, "tools.lexicon_entries": 1807,
    "competency.questions": 1294, "competency.answered_yes": 155,
    "competency.answered_partly": 1006, "competency.answered_no": 133,
    "scripts.python_files": 11,
}


def front_matter(text):
    """YAML front matter between the first two '---' lines, or None."""
    if not text.startswith("---"):
        return None
    parts = text.split("\n---", 1)
    if len(parts) < 2:
        return None
    return yaml.safe_load(parts[0][3:]) or {}


def table_rows(text, first_header):
    """Rows of every Markdown table whose first header cell is first_header."""
    rows, inside = [], False
    for line in text.splitlines():
        if line.startswith("|"):
            cells = [c.strip() for c in line.strip().strip("|").split("|")]
            if not inside and cells and cells[0] == first_header:
                inside = True
                continue
            if inside and set(cells[0]) <= set("-: "):
                continue
            if inside:
                rows.append(cells)
        else:
            inside = False
    return rows


def count_graphs(c):
    nodes_by_type, edges_by_type = collections.Counter(), collections.Counter()
    for team in TEAMS:
        for path in sorted(glob.glob(str(ONT / team / "knowledge-graph/*.yaml"))):
            raw = pathlib.Path(path).read_text()
            c[f"graph.comment_lines.{team}"] = sum(1 for l in raw.splitlines() if l.lstrip().startswith("#"))
            data = yaml.safe_load(raw) or {}
            nodes, edges = data.get("nodes") or [], data.get("edges") or []
            c[f"graph.nodes.{team}"], c[f"graph.edges.{team}"] = len(nodes), len(edges)
            for n in nodes:
                p = n.get("props") or {}
                nodes_by_type[n.get("type")] += 1
                c["graph.abstract_nodes"] += bool(p.get("abstract"))
                if n.get("type") == "Journey":
                    c["graph.journeys_with_deviations"] += bool(p.get("deviations"))
                    c["graph.journeys_with_branches"] += bool(p.get("branches"))
                    c["graph.journey_stages"] += len(p.get("stages") or [])
                    c["graph.variants_lists"] += sum(1 for s in p.get("stages") or [] if isinstance(s, dict) and s.get("variants"))
                for k in p:
                    c[f"graph.node_prop_keys.{n.get('type')}.{k}"] += 1
            for e in edges:
                p = e.get("props") or {}
                edges_by_type[e.get("type")] += 1
                c["graph.edges_with_props"] += bool(p)
                c["graph.edges_with_role"] += "role" in p
                if e.get("type") == "uses":
                    c["graph.uses_with_stage"] += "stage" in p
                    c["graph.branched_uses_edges"] += bool({"branch", "replaces"} & set(p))
                for k in p:
                    c[f"graph.edge_prop_keys.{e.get('type')}.{k}"] += 1
    c["graph.nodes"] = sum(nodes_by_type.values())
    c["graph.edges"] = sum(edges_by_type.values())
    c["graph.comment_lines"] = sum(c[f"graph.comment_lines.{t}"] for t in TEAMS)
    for t, n in nodes_by_type.items():
        c[f"graph.nodes_by_type.{t}"] = n
    for t, n in edges_by_type.items():
        c[f"graph.edges_by_type.{t}"] = n


def count_schema(c):
    s = json.loads((ONT / "_schemas/knowledge-graph.schema.json").read_text())
    enums = []

    def walk(o):
        if isinstance(o, dict):
            if "enum" in o:
                enums.append(o["enum"])
            for v in o.values():
                walk(v)
        elif isinstance(o, list):
            for v in o:
                walk(v)
    walk(s)
    # A generated schema (wave 2) names each type in a discriminator mapping instead of an enum.
    def mappings(o):
        if isinstance(o, dict):
            if isinstance(o.get("discriminator"), dict):
                enums.append(list(o["discriminator"].get("mapping", {})))
            for v in o.values():
                mappings(v)
        elif isinstance(o, list):
            for v in o:
                mappings(v)
    mappings(s)
    # The node-type enum contains "Capability"; the edge-type enum contains "part_of".
    c["schema.node_types"] = max((len(e) for e in enums if "Capability" in e), default=0)
    c["schema.edge_types"] = max((len(e) for e in enums if "part_of" in e), default=0)


def count_catalog(c):
    for team in TEAMS:
        cat = ONT / team / "knowledge-catalog"
        for folder, key in [("capabilities", "capabilities"), ("policies", "policies"),
                            ("invariants", "invariants"), ("state-models", "state_models")]:
            files = [f for f in cat.glob(f"{folder}/*.md") if f.name not in ("index.md", "README.md")]
            c[f"catalog.{key}"] += len(files)
            c["catalog.front_matter_files"] += sum(front_matter(f.read_text()) is not None for f in files)
        contracts = [f for f in cat.glob("contracts/*.md") if f.name not in ("index.md", "README.md", "errors.md")]
        c["catalog.contracts"] += len(contracts)
        c["catalog.front_matter_files"] += sum(front_matter(f.read_text()) is not None for f in contracts)
        for name, key in [("contracts/errors.md", "error_vocabularies"), ("glossary.md", "glossaries"), ("log.md", "logs")]:
            f = cat / name
            if f.exists():
                c[f"catalog.{key}"] += 1
                c["catalog.front_matter_files"] += front_matter(f.read_text()) is not None
        errors = cat / "contracts/errors.md"
        if errors.exists():
            text = errors.read_text()
            # Codes are read as validate_catalog.py reads them: every line that starts with "| `code` |".
            code_lines = re.findall(r"^\| `[^`]+` \|.*$", text, re.M)
            c["catalog.error_codes"] += len(code_lines)
            c["catalog.error_codes_retired"] += sum(
                1 for l in code_lines if l.rstrip().rstrip("|").rsplit("|", 1)[-1].strip("` ").lower() == "retired")
            # Rows cut off from their table's header (by a blank line) do not render as a table.
            c["catalog.error_codes_outside_a_table"] += len(code_lines) - len(table_rows(text, "Code"))
        glossary = cat / "glossary.md"
        if glossary.exists():
            c["catalog.glossary_rows"] += len(table_rows(glossary.read_text(), "Term"))
        for f in cat.glob("specifications/*.feature"):
            text = f.read_text()
            c["catalog.specifications"] += 1
            c["catalog.specification_headers"] += text.startswith("# id:")
            c["catalog.scenarios"] += len(re.findall(r"^\s*Scenario( Outline)?:", text, re.M))


def count_tools(c):
    for team in TEAMS:
        tools = ONT / team / "tools"
        for f in sorted(tools.glob("operations/*.yaml")):
            data = yaml.safe_load(f.read_text()) or {}
            c["tools.operation_files"] += 1
            c["tools.operations"] += len(data.get("operations") or [])
        for name, list_key, key in [("permissions.yaml", "permissions", "permissions"),
                                    ("access-capabilities.yaml", "access_capabilities", "access_capabilities"),
                                    ("lexicon.yaml", None, "lexicon_entries")]:
            f = tools / name
            if not f.exists():
                continue
            data = yaml.safe_load(f.read_text()) or {}
            items = data.get(list_key) if list_key else next((v for v in data.values() if isinstance(v, list)), [])
            items = items or []
            c[f"tools.{key}"] += len(items)
            if list_key:
                c[f"tools.{key}_described"] += sum(1 for i in items if isinstance(i, dict) and i.get("described"))
            c["tools.assembled_files"] += 1


def count_competency(c):
    for team in TEAMS:
        f = ONT / team / "domain-models/competency-questions.md"
        if not f.exists():
            continue
        text = f.read_text()
        c["competency.questions"] += len(re.findall(r"^## `", text, re.M))
        for m in re.findall(r"^- \*\*Answered today:\*\* *([A-Za-z-]+)", text, re.M):
            c[f"competency.answered_{m.lower()}"] += 1
        for m in re.findall(r"^- \*\*Kind:\*\* *(.+)$", text, re.M):
            first = re.split(r"[ ,;(/]", m.strip().lower())[0]
            c[f"competency.kind.{first}"] += 1


def run_checks(out):
    (out / "checks").mkdir(parents=True, exist_ok=True)
    results = {}
    for name, args in CHECKS:
        p = subprocess.run([sys.executable, *args], cwd=ROOT, capture_output=True, text=True)
        (out / "checks" / f"{name}.txt").write_text(
            f"$ python3 {' '.join(args)}\nexit code: {p.returncode}\n--- stdout ---\n{p.stdout}--- stderr ---\n{p.stderr}")
        results[name] = {"exit_code": p.returncode, "stdout_lines": len(p.stdout.splitlines()),
                         "stderr_lines": len(p.stderr.splitlines())}
    return results


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--out", default=str(ROOT / "build/migration-baseline"))
    ap.add_argument("--no-checks", action="store_true", help="count only; do not run the checks")
    a = ap.parse_args()
    out = pathlib.Path(a.out)
    out.mkdir(parents=True, exist_ok=True)

    c = collections.Counter()
    count_graphs(c)
    count_schema(c)
    count_catalog(c)
    count_tools(c)
    count_competency(c)
    c["scripts.python_files"] = len(list((ROOT / "scripts").glob("*.py"))) - 1  # this script is not counted
    commit = subprocess.run(["git", "rev-parse", "HEAD"], cwd=ROOT, capture_output=True, text=True).stdout.strip()
    checks = {} if a.no_checks else run_checks(out)

    (out / "counts.json").write_text(json.dumps(
        {"commit": commit, "counts": dict(sorted(c.items())), "checks": checks}, indent=2) + "\n")

    lines = [f"# Migration baseline (wave 0)\n", f"Commit `{commit}`. Counts read with a parser; the plan's figures were line searches.\n",
             "| Count | Plan | Baseline | Difference |", "| --- | ---: | ---: | ---: |"]
    diffs = 0
    for k, v in PLAN.items():
        got = c.get(k, 0)
        d = got - v
        diffs += d != 0
        lines.append(f"| `{k}` | {v:,} | {got:,} | {'' if d == 0 else f'{d:+,}'} |")
    if checks:
        lines += ["", "| Check | Exit code | Output lines |", "| --- | ---: | ---: |"]
        lines += [f"| `{n}` | {r['exit_code']} | {r['stdout_lines'] + r['stderr_lines']} |" for n, r in checks.items()]
    (out / "summary.md").write_text("\n".join(lines) + "\n")
    print(f"baseline written to {out.relative_to(ROOT) if out.is_relative_to(ROOT) else out}: "
          f"{len(c)} counts, {len(checks)} checks, {diffs} of {len(PLAN)} plan figures differ")


if __name__ == "__main__":
    main()
