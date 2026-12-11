"""`journey.py apply`: carry the agents' notes into the shared files. Safe to run again.

Order: error codes, glossary terms, graph (rules, specifications, contracts, terms, edges),
permission descriptions and access capabilities, proposed realizations, generated files,
checks, review notes. Graph text is edited by insertion, never by dumping YAML.
"""
import glob, json, os, pathlib, re, subprocess, sys
import yaml
from tools_common import assembled, dump, load_assembled

ROOT = pathlib.Path(__file__).resolve().parent.parent
ONT = ROOT / "ontologies"
TEAMS = {"mgmt": "management", "bss": "business-support", "tech": "technical", "pt": "product-team"}
NAMES = {"mgmt": "Management Team", "bss": "Business Support Team", "tech": "Technical Team", "pt": "Product Team"}
ORDER = ("requires", "triggers", "parallel_with", "precedes")
report = []


def q(s):
    return json.dumps(s, ensure_ascii=False)


def cell(x):
    if isinstance(x, dict):
        x = "; ".join(f"{k}: {v}" for k, v in x.items())
    return str(x).replace("|", "/").replace("\n", " ").strip()


def slugify(s):
    return re.sub(r"-+", "-", re.sub(r"[^a-z0-9]+", "-", s.lower())).strip("-")


def front(path):
    t = open(path).read()
    m = re.match(r"---\n(.*?)\n---\n", t, re.S)
    return (yaml.safe_load(m.group(1)) or {}), t[m.end():]


def h1(body):
    return re.search(r"^# (.+)$", body, re.M).group(1).strip()


def load_notes(folder):
    notes = {}
    for f in sorted(glob.glob(str(folder / "*.yaml"))):
        try:
            notes[pathlib.Path(f).stem] = yaml.safe_load(open(f)) or {}
        except yaml.YAMLError as e:
            sys.exit(f"{f} does not parse; send it back to its agent:\n{e}")
    return notes


def each(notes, key):
    for run, n in notes.items():
        items = n.get(key) or []
        if isinstance(items, dict):  # an agent nested the list under a key of its own
            items = next((v for v in items.values() if isinstance(v, list)), [])
        for x in items:
            yield run, x


def add_errors(notes, journey_label):
    for p, team in TEAMS.items():
        path = ONT / team / "knowledge-catalog/contracts/errors.md"
        rows = [e for _, e in each(notes, "errors") if isinstance(e, dict) and str(e.get("code", "")).startswith(p + ".")]
        if not rows:
            continue
        if not path.exists():
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(f"---\nid: {p}:catalog/errors\nstatus: draft\nsteward: TBD\nversion: 0.1.0\n"
                            f"sources: [ontologies/_templates/errors.md]\n---\n\n# {NAMES[p]} error vocabulary\n\n"
                            "Draft. The error conditions this team's contracts raise, in the scheme proposed in the "
                            "[errors template](../../../_templates/errors.md). The team that raises a code defines it here; "
                            "callers in other teams cite the full code. Every code was proposed by a domain agent while "
                            "writing contracts; none is agreed.\n\n"
                            "| Code | Meaning | Raised by | What the caller does next | Retry | Rule or decision behind it | Status |\n"
                            "| --- | --- | --- | --- | --- | --- | --- |\n")
        text = path.read_text().rstrip("\n")
        added = 0
        for e in sorted(rows, key=lambda e: e["code"]):
            if f"| `{e['code']}` |" in text:
                # a code that exists: add any contract that now raises it too
                lines = text.split("\n")
                for i, line in enumerate(lines):
                    if line.startswith(f"| `{e['code']}` |"):
                        c = line.split(" | ")
                        more = [x for x in (e.get("raised_by") or []) if f"`{x}`" not in c[2]]
                        if more and len(c) >= 7:
                            c[2] += ", " + ", ".join(f"`{x}`" for x in more)
                            lines[i] = " | ".join(c)
                text = "\n".join(lines)
                continue
            by = e.get("raised_by") or []
            by = ", ".join(f"`{b}`" for b in (by if isinstance(by, list) else [by]))
            text += (f"\n| `{e['code']}` | {cell(e.get('meaning', ''))} | {by} | {cell(e.get('caller_next', ''))} | "
                     f"{cell(e.get('retry', ''))} | {cell(e.get('basis', ''))} | draft |")
            added += 1
        path.write_text(text + "\n")
        if added:
            print(f"errors: {added} code(s) added for {p}")


def add_glossary(notes):
    for p, team in TEAMS.items():
        path = ONT / team / "knowledge-catalog/glossary.md"
        text = path.read_text().rstrip("\n")
        have = {m.lower() for m in re.findall(r"^\| ([^|]+?) \|", text, re.M)}
        added = 0
        for _, g in each(notes, "glossary_terms"):
            if not isinstance(g, dict) or g.get("team") != p or str(g.get("term", "")).lower() in have:
                continue
            if "| Term |" not in text:
                text += "\n\n| Term | Definition | Related |\n| --- | --- | --- |"
            text += f"\n| {cell(g['term'])} | {cell(g.get('definition', ''))} | {cell(g.get('related', ''))} |"
            have.add(g["term"].lower())
            added += 1
        if added:
            path.write_text(text + "\n")
            print(f"glossary: {added} term(s) added for {p}")


def add_graph(notes):
    graphs = {p: yaml.safe_load(open(ONT / t / "knowledge-graph/graph.yaml")) for p, t in TEAMS.items()}
    ids = {n["id"] for g in graphs.values() for n in g["nodes"]}
    have = {p: {(e["from"], e["type"], e["to"]) for e in g["edges"]} for p, g in graphs.items()}
    typed = {(e["from"], e["to"]): e["type"] for g in graphs.values() for e in g["edges"] if e["type"] in ORDER}
    new_nodes, new_edges, cap_sources = ({p: [] for p in TEAMS} for _ in range(3))
    cap_sources = {p: {} for p in TEAMS}

    def node(p, nid, typ, label, props, sources):
        if nid in ids:
            return
        ids.add(nid)
        s = f"  - id: {nid}\n    type: {typ}\n    label: {q(label)}\n    props:\n"
        s += "".join(f"      {k}: {v}\n" for k, v in props.items())
        new_nodes[p].append(s + f"    sources: [{', '.join(q(x) for x in sources)}]\n")

    def edge(f, t, typ, props=None):
        p = f.split(":")[0]
        if f not in ids or t not in ids:
            report.append(f"edge not added, a node is missing: {f} {typ} {t}")
            return
        if (f, typ, t) in have[p]:
            return
        have[p].add((f, typ, t))
        s = f"  - from: {f}\n    to: {t}\n    type: {typ}\n"
        if props:
            s += "    props:\n" + "".join(f"      {k}: {q(v)}\n" for k, v in props.items())
        new_edges[p].append(s)

    rule_of = {}
    for p, t in TEAMS.items():
        cat = ONT / t / "knowledge-catalog"
        for kind, folder in (("policy", "policies"), ("invariant", "invariants")):
            for f in sorted(glob.glob(str(cat / folder / "*.md"))):
                if os.path.basename(f) == "index.md":
                    continue
                m, b = front(f)
                nid = f"{p}:{kind}/{os.path.basename(f)[:-3]}"
                node(p, nid, "Rule", h1(b), {"status": "draft", "kind": kind, "rule_kind": m.get("rule_kind")}, [m["id"]])
                rule_of[os.path.realpath(f)] = nid
                for g in m.get("graph_nodes") or []:
                    if g != nid:
                        edge(g, nid, "governed_by")
    for p, t in TEAMS.items():
        cat = ONT / t / "knowledge-catalog"
        for f in sorted(glob.glob(str(cat / "capabilities/*.md"))):
            if os.path.basename(f) == "index.md":
                continue
            m, b = front(f)
            sl = os.path.basename(f)[:-3]
            cap = f"{p}:capability/{sl}"
            cap_sources[p][cap] = [m["id"]]
            sec = re.search(r"## Rules it depends on\n(.*?)(?=\n## |\Z)", b, re.S)
            for link in re.findall(r"\]\(([^)]+\.md)\)", sec.group(1) if sec else ""):
                rp = os.path.realpath(os.path.join(os.path.dirname(f), link))
                if rp in rule_of:
                    edge(cap, rule_of[rp], "governed_by")
            sp = cat / "specifications" / f"{sl}.feature"
            if sp.exists():
                feat = re.search(r"^Feature: (.+)$", sp.read_text(), re.M).group(1).strip()
                node(p, f"{p}:specification/{sl}", "Document", feat + " (specification)",
                     {"status": "draft", "kind": "specification"}, [f"{p}:catalog/specification/{sl}"])
                edge(cap, f"{p}:specification/{sl}", "documented_by")
        for f in sorted(glob.glob(str(cat / "contracts/*.md"))):
            if os.path.basename(f) in ("errors.md", "index.md"):
                continue
            m, b = front(f)
            nid = f"{p}:contract/{os.path.basename(f)[:-3]}"
            kind = m.get("contract_kind")
            node(p, nid, "Document", h1(b), {"status": "draft", "kind": "contract", "contract_kind": kind}, [m["id"]])
            if kind == "capability":
                cap = m["capability"]
                edge(cap, nid, "documented_by")
                cap_sources[cap.split(":")[0]].setdefault(cap, []).append(m["id"])
                sec = re.search(r"## Rules enforced\n(.*?)(?=\n## |\Z)", b, re.S)
                for rp, rk, rs in re.findall(r"`([a-z]+):catalog/(policy|invariant)/([a-z0-9-]+)`", sec.group(1) if sec else ""):
                    edge(cap, f"{rp}:{rk}/{rs}", "governed_by")
            else:
                for g in m.get("graph_nodes") or []:
                    if ":subdomain/" in g or ":domain/" in g:
                        edge(g, nid, "documented_by")
    term_of = {}
    for p, t in TEAMS.items():
        for line in open(ONT / t / "knowledge-catalog/glossary.md"):
            c = [x.strip() for x in line.strip().strip("|").split("|")]
            if not line.startswith("|") or len(c) < 2 or c[0] in ("Term", "---") or set(c[0]) <= {"-"}:
                continue
            nid = f"{p}:term/{slugify(c[0])}"
            term_of[(p, c[0].lower())] = nid
            node(p, nid, "Concept", c[0], {"status": "draft", "glossary": f"{p}:catalog/glossary"}, [f"{p}:catalog/glossary"])
            rel = "|".join(c[2:])
            for g in re.findall(r"`([a-z]+:[a-z]+/[a-z0-9-]+)`", rel):
                if g in ids:
                    edge(nid, g, "relates_to", {"role": "named in the glossary entry"})
    # typed capability edges: one type per ordered pair; the first reported wins and a clash is reported
    for run, e in each(notes, "edges"):
        if not isinstance(e, dict) or e.get("type") not in ORDER:
            continue
        pair = (e["from"], e["to"])
        back = (e["to"], e["from"])

        def first(a, b, typ):  # which capability the edge says comes first; None for parallel
            return None if typ == "parallel_with" else (b if typ == "requires" else a)

        mine = first(e["from"], e["to"], e["type"])
        clash = None
        if pair in typed and typed[pair] != e["type"]:
            clash = f"the graph holds {typed[pair]} for the same pair"
        elif back in typed and first(e["to"], e["from"], typed[back]) != mine:
            clash = f"the graph holds the reverse as {typed[back]}, which gives the other order"
        if clash:
            report.append(f"edge clash ({run}): {e['from']} {e['type']} {e['to']}, but {clash}; not added")
            continue
        if back in typed and e["type"] != "parallel_with":
            continue  # the graph already says the same order from the other side
        typed[pair] = e["type"]
        edge(e["from"], e["to"], e["type"], {"basis": str(e.get("basis", "")), "note": str(e.get("why", ""))})
    for run, s in each(notes, "shared_terms"):
        if not isinstance(s, dict):
            continue
        k = (s.get("glossary"), str(s.get("term", "")).lower())
        c = str(s.get("contract", "")).replace("catalog/contract/", "contract/")
        if k in term_of:
            edge(c, term_of[k], "relates_to", {"role": "shared-meaning"})
        else:
            report.append(f"shared term not in a glossary ({run}): {s.get('term')} ({s.get('glossary')})")
    for p, t in TEAMS.items():
        path = ONT / t / "knowledge-graph/graph.yaml"
        x = path.read_text()
        for cap, src in cap_sources[p].items():
            i = x.find(f"  - id: {cap}\n")
            if i < 0:
                report.append(f"catalog entry for {cap}, which is not in the graph")
                continue
            ends = [a for a in (x.find("\n  - id:", i + 5), x.find("\nedges:", i)) if a > 0]
            j = min(ends)
            block = x[i:j]
            line = f"    sources: [{', '.join(q(s) for s in src)}]"
            if "\n    sources:" in block:
                block = re.sub(r"\n    sources:.*", lambda _: "\n" + line, block)
            else:
                block = block.rstrip("\n") + "\n" + line
            x = x[:i] + block + x[j:]
        k = x.index("\nedges:\n")
        x = x[:k].rstrip("\n") + "\n" + "".join(new_nodes[p]) + x[k:]
        x = x.rstrip("\n") + "\n" + "".join(new_edges[p])
        if x != path.read_text():
            path.write_text(x)
            print(f"graph {p}: {len(new_nodes[p])} node(s), {len(new_edges[p])} edge(s) added")


def add_tools(notes):
    run(["python3", "scripts/generate_tools.py"])
    desc = {}
    for n in notes.values():
        desc.update(n.get("permission_descriptions") or {})
    for p, t in TEAMS.items():
        tools = ONT / t / "tools"
        pf, af = tools / "permissions.yaml", tools / "access-capabilities.yaml"
        if not pf.exists():
            continue
        head = lambda f: "".join(l for l in open(f) if l.startswith("#"))
        # both files are read and written through the models in tool_models.py (wave 4)
        d = load_assembled(pf)
        for x in d["permissions"]:
            if x["id"] in desc:
                x["description"], x["described"] = desc[x["id"]], True
        pf.write_text(dump(head(pf), assembled(pf.name, d)))
        d = load_assembled(af)
        kept = {b["id"]: b for b in d["access_capabilities"] if b.get("described")}
        for _, a in each(notes, "access_capabilities"):
            if isinstance(a, dict) and str(a.get("id", "")).startswith(p + ":"):
                kept[a["id"]] = {"id": a["id"], "label": a.get("label"), "description": a.get("description"), "described": True,
                                 "permissions": a.get("permissions") or [], "basis": a.get("basis"), "roles": a.get("roles") or []}
        d["access_capabilities"] = [kept[k] for k in sorted(kept)]
        af.write_text(dump(head(af), assembled(af.name, d)))
    sourcing = notes.get("sourcing") or {}
    for c in sourcing.get("capabilities") or []:
        p, sl = c["id"].split(":")[0], c["id"].split("/")[-1]
        f = ONT / TEAMS[p] / "tools/operations" / f"{sl}.yaml"
        if not f.exists() or c.get("realization") in (None, "not_decided"):
            continue
        t = f.read_text()
        if not re.search(r"^realization: not_decided", t, re.M):
            continue
        note = "Proposed by the Technical Team (Component sourcing), not decided" + (f": {c['category']}." if c.get("category") else ".")
        t = re.sub(r"^realization: not_decided.*$", "realization: " + c["realization"], t, count=1, flags=re.M)
        t = re.sub(r"^realization_note:.*$", lambda _: "realization_note: " + q(note), t, count=1, flags=re.M)
        f.write_text(t)
    run(["python3", "scripts/generate_tools.py"])


def run(cmd):
    r = subprocess.run(cmd, cwd=ROOT, capture_output=True, text=True)
    return r.returncode, (r.stdout + r.stderr).strip()


def review(journey, label, notes, checks):
    p, sl = journey.split(":")[0], journey.split("/")[-1]
    path = ONT / TEAMS[p] / "domain-models/reviews" / f"{sl}.md"
    path.parent.mkdir(exist_ok=True)
    o = [f"---\nid: {p}:domain-model/review/{sl}\nstatus: draft\nowner: Management Team (Governance)\nversion: 0.1.0\n---\n",
         f"# Review notes: {label}\n",
         f"Written by `scripts/journey.py apply` from the notes of the agents that took the journey `{journey}` through phases 5 to 8 "
         "of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or "
         "Proposal, not a decision. Runs: " + ", ".join(f"`{r}`" for r in notes) + ".\n",
         "## For the steward\n\nOnly points whose answer would change a journey's stages, a capability's owner or a specification's outcome.\n"]

    def table(key, cols, empty):
        rows = [(r, x) for r, x in each(notes, key)]
        if not rows:
            o.append(empty + "\n")
            return
        o.append("| From | " + " | ".join(c.replace("_", " ").capitalize() for c in cols) + " |\n| --- |" + " --- |" * len(cols))
        for r, x in rows:
            vals = [cell(x.get(c, "")) for c in cols] if isinstance(x, dict) else [cell(x)] + [""] * (len(cols) - 1)
            o.append(f"| `{r}` | " + " | ".join(vals) + " |")
        o.append("")

    table("for_steward", ["question", "would_change"], "None reported.")
    if any(True for _ in each(notes, "decided")):
        o.append("### Decided since the run\n")
        table("decided", ["question", "decision"], "")
    s = notes.get("sourcing") or {}
    if s.get("capabilities"):
        o.append("## Proposal: how the capabilities would be delivered\n\nFrom the Technical Team's Component sourcing agent. "
                 "Categories only; no vendor or product. Not a decision.\n")
        if s.get("groups"):
            o.append("| Application or service | Proposed | Capabilities | Reason |\n| --- | --- | --- | --- |")
            o += [f"| {cell(g.get('label'))} | {g.get('realization')} | {', '.join('`' + c + '`' for c in g.get('capabilities') or [])} | {cell(g.get('reason'))} |"
                  for g in s["groups"]]
            o.append("")
        o.append("| Capability | Proposed | Category | Reason | Must honour |\n| --- | --- | --- | --- | --- |")
        o += [f"| `{c['id']}` | {c.get('realization')} | {cell(c.get('category') or '')} | {cell(c.get('reason'))} | "
              f"{'<br>'.join(cell(m) for m in c.get('must_honour') or [])} |" for c in s["capabilities"]]
        o.append("")
    o.append("## Hand-overs with no context-map row\n")
    table("handovers_without_row", ["from", "to", "what"], "None reported.")
    o.append("## Evidence still needed\n")
    table("evidence_needed", ["point", "jurisdiction", "kind_of_source"], "None reported.")
    o.append("## Access review of earlier tool designs (Proposals)\n")
    table("access_review", ["permission_or_bundle", "finding", "proposal"], "None reported.")
    o.append("## Cross-team conflicts\n")
    table("conflicts", ["conflict"], "None reported.")
    o.append("## Found while applying the notes\n")
    o += [f"- {r}" for r in report] or ["Nothing."]
    o.append("\n## Parked\n")
    table("parked", ["point", "park_in"], "Nothing parked.")
    o.append("## Checks at the last apply\n")
    o += [f"- `{name}`: {'passed' if code == 0 else 'FAILED'}" for name, code, _ in checks]
    path.write_text("\n".join(o) + "\n")
    print(f"review notes: {path.relative_to(ROOT)}")


def apply(journey, folder):
    notes = load_notes(folder)
    label = None
    for t in TEAMS.values():
        for n in yaml.safe_load(open(ONT / t / "knowledge-graph/graph.yaml"))["nodes"]:
            if n["id"] == journey:
                label = n["label"]
    if not label:
        sys.exit(f"{journey} is not a journey in a graph")
    add_errors(notes, label)
    add_glossary(notes)
    add_graph(notes)
    add_tools(notes)
    for g in ("generate_agents.py", "generate_capability_maps.py", "generate_catalog_index.py"):
        run(["python3", f"scripts/{g}"])
    checks = []
    for name, cmd in (("validate_graphs", ["scripts/validate_graphs.py"]), ("generate_agents --check", ["scripts/generate_agents.py", "--check"]),
                      ("generate_capability_maps --check", ["scripts/generate_capability_maps.py", "--check"]),
                      ("validate_catalog", ["scripts/validate_catalog.py"]), ("generate_catalog_index --check", ["scripts/generate_catalog_index.py", "--check"]),
                      ("validate_tools", ["scripts/validate_tools.py"]), ("generate_tools --check", ["scripts/generate_tools.py", "--check"])):
        code, out = run(["python3"] + cmd)
        checks.append((name, code, out))
        print(("ok   " if code == 0 else "FAIL ") + name)
        if code:
            print("     " + "\n     ".join(l for l in out.splitlines() if not l.startswith("warning:")))
    subprocess.run(["rm", "-rf", str(ROOT / "scripts/__pycache__")])
    review(journey, label, notes, checks)
    for r in report:
        print("note:", r)
