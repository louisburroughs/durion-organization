#!/usr/bin/env python3
"""Run one journey through phases 5 to 8 of the how-to: plan the work, then apply the agents' notes.

  python3 scripts/journey.py next                         journeys not yet finished, those with most of
                                                         their capabilities already written first
  python3 scripts/journey.py plan <journey-id>            the worklist: stages, capabilities, what
                                                         each still lacks, and one packet per agent
  python3 scripts/journey.py apply <journey-id> <notes>   carry the agents' notes (a folder of YAML)
                                                         into errors.md, the glossaries, the graphs
                                                         and the assembled tools files; print what
                                                         is left for the review notes

The procedure is in .claude/skills/run-journey/SKILL.md. Needs PyYAML.
"""
import glob, json, os, pathlib, re, subprocess, sys
import yaml

ROOT = pathlib.Path(__file__).resolve().parent.parent
ONT = ROOT / "ontologies"
TEAMS = {"mgmt": "management", "bss": "business-support", "tech": "technical", "pt": "product-team"}
ARTIFACTS = {"entry": "knowledge-catalog/capabilities/{s}.md", "specification": "knowledge-catalog/specifications/{s}.feature",
             "contract": "knowledge-catalog/contracts/{s}.md", "tool design": "tools/operations/{s}.yaml"}
CHUNK = 4  # capabilities per agent run


def load():
    nodes, edges = {}, []
    for t in TEAMS.values():
        d = yaml.safe_load(open(ONT / t / "knowledge-graph/graph.yaml"))
        nodes.update({n["id"]: n for n in d["nodes"]})
        edges += d["edges"]
    FILLERS.update(e["from"] for e in edges if e["type"] == "is_a" and (nodes.get(e["to"], {}).get("props") or {}).get("abstract")
                   and nodes[e["to"]]["type"] == "Capability")
    return nodes, edges


def team_dir(node_id):
    return ONT / TEAMS[node_id.split(":")[0]]


SLOT_AGENT = "pt-management"  # a slot has no owner; the pattern team's Team Management agent drafts it (Proposal)
FILLERS = set()               # capabilities that fill a slot (is_a an abstract capability); set by load()


def missing(cap):
    """The artifacts a capability lacks. A capability that fills a slot needs only its own (binding) entry: the slot carries the rest."""
    s = cap.split("/")[-1]
    lack = [k for k, p in ARTIFACTS.items() if not (team_dir(cap) / p.format(s=s)).exists()]
    if cap.split("/")[-1].startswith("common-"):
        return [k for k in lack if k != "tool design"]  # a slot has no mode or provider; its tool design waits
    return [k for k in lack if k == "entry"] if cap in FILLERS else lack


def shape_of(journey, nodes, edges):
    return next((e["to"] for e in edges if e["from"] == journey and e["type"] == "is_a" and nodes[e["to"]]["type"] == "Journey"), None)


def plan(journey):
    nodes, edges = load()
    if journey not in nodes or nodes[journey]["type"] != "Journey":
        sys.exit(f"{journey} is not a journey in a graph")
    parent = {e["from"]: e["to"] for e in edges if e["type"] == "part_of"}
    owner = {e["from"]: e["to"] for e in edges if e["type"] == "owned_by"}
    stages = {}
    for e in edges:
        if e["from"] == journey and e["type"] == "uses":
            stages.setdefault((e.get("props") or {}).get("stage", 0), []).append(e["to"])
    packets = {}
    shape = shape_of(journey, nodes, edges)
    in_shape = {e["to"] for e in edges if e["from"] == shape and e["type"] == "uses"} if shape else set()
    print(f"# {nodes[journey]['label']} ({journey})\n")
    if shape:
        print(f"A kind of {shape}: run that journey first. Listed here: only what the shape does not cover\n"
              "(this team's own entries for the slots it fills, and the capabilities and stages it adds).\n")
    for st in sorted(stages):
        print(f"Stage {st}")
        for cap in sorted(stages[st]):
            sub = parent.get(cap, "")
            dom = parent.get(sub, "")
            agent = dom.replace(":domain/", "-") or SLOT_AGENT
            if cap in in_shape:
                print(f"  {cap}  in the shape")
                continue
            lack = missing(cap)
            p = nodes[cap].get("props") or {}
            print(f"  {cap}  [{p.get('mode')}, {p.get('provider')}]  {agent}  "
                  + ("complete" if not lack else "lacks: " + ", ".join(lack)))
            if lack:
                packets.setdefault(agent, {})[cap] = {"subdomain": sub, "owner_role": owner.get(cap), "lacks": lack, "stage": st}
    done = sum(len(v) for v in stages.values()) - sum(len(v) for v in packets.values())
    print(f"\n{sum(len(set(v)) for v in stages.values())} uses of capabilities; {done} complete; "
          f"{sum(len(v) for v in packets.values())} to write, by {len(packets)} agents\n")
    print("# Agent runs (launch all in parallel; each writes every artifact its capabilities lack)\n")
    out = []
    for agent in sorted(packets):
        caps = sorted(packets[agent])
        for i in range(0, len(caps), CHUNK):
            run = {"agent": agent, "run": f"{agent}-{i // CHUNK + 1}", "journey": journey,
                   "capabilities": {c: packets[agent][c] for c in caps[i:i + CHUNK]}}
            out.append(run)
    print(yaml.safe_dump(out, sort_keys=False, width=1000))


def next_journeys():
    nodes, edges = load()
    uses = {}
    for e in edges:
        if e["type"] == "uses" and ":journey/" in e["from"]:
            uses.setdefault(e["from"], set()).add(e["to"])
    rows = []
    abstract = lambda j: bool((nodes[j].get("props") or {}).get("abstract"))
    unfinished = {j for j, caps in uses.items() if abstract(j) and any(missing(c) for c in caps)}
    for j, caps in uses.items():
        shape = shape_of(j, nodes, edges)
        if shape in unfinished:
            continue  # its shape comes first
        left = [c for c in caps if missing(c) and c not in uses.get(shape, ())]
        if left:
            rows.append((len(caps) - len(left), len(left), j, nodes[j]["label"]))
    rows.sort(key=lambda r: (not abstract(r[2]), -r[0], r[1]))  # shapes first: one run serves several teams
    print("done  to write  journey")
    for done, left, j, label in rows[:25]:
        print(f"{done:4}  {left:8}  {j}  ({label})")
    print(f"\n{len(uses) - len(rows)} of {len(uses)} journeys have every capability written.")


if __name__ == "__main__":
    if len(sys.argv) == 2 and sys.argv[1] == "next":
        next_journeys()
    elif len(sys.argv) >= 3 and sys.argv[1] == "plan":
        plan(sys.argv[2])
    elif len(sys.argv) >= 4 and sys.argv[1] == "apply":
        from journey_apply import apply
        apply(sys.argv[2], pathlib.Path(sys.argv[3]))
    else:
        sys.exit(__doc__)
