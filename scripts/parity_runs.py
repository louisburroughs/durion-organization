#!/usr/bin/env python3
"""Count the clean parity runs on main for each group of wave 8 (the semantic-tooling migration).

Wave 8 runs each Python check beside its SHACL shape. A group leaves wave 8 after five clean runs in a row
on `main` (The Board's M3 answer, 11 December 2026: at most five runs; Governance, 11 December 2026: a shape
group becomes an error after five clean runs in a row on main). The parity jobs never fail CI, so a green job
says nothing: this script reads their logs.

A run is clean for a group when every job of the group in that run finished, its comparison on the real
content found no difference, every seeded fault was caught by both with the same findings, and no step of the
job ended with an error:
- groups A to D: the job `graph-parity` (or the real-graph line in a `seeded-faults` job, where an older run
  had no `graph-parity`) and every `seeded-faults` job;
- group F: every `tool-parity` job;
- group E: every `catalog-parity` job.
A run that has none of a group's jobs comes from before the group's parallel run started, and ends the count.
A run still in progress is skipped.

Usage:
  python3 scripts/parity_runs.py                 the latest 30 runs on main
  python3 scripts/parity_runs.py --runs 60
Reads the GitHub API with the gh command (`gh api`); prints, per group, each run's result and the count of
clean runs in a row, newest first.
"""
from __future__ import annotations

import json, re, subprocess, sys

WORKFLOW = "checks.yml"
NEEDED = 5
GROUPS = {
    "A-D": {"real": ("graph-parity",), "seeded": ("seeded-faults",),
            "real_line": re.compile(r"real graphs: .* (\d+) Python only, (\d+) SHACL only")},
    "E": {"real": ("catalog-parity",), "seeded": ("catalog-parity",),
          "real_line": re.compile(r"real catalogs: .* (\d+) Python only, (\d+) SHACL only")},
    "F": {"real": ("tool-parity",), "seeded": ("tool-parity",),
          "real_line": re.compile(r"real tool designs: .* (\d+) Python only, (\d+) SHACL only")},
}


def repo() -> str:
    url = subprocess.run(["git", "remote", "get-url", "origin"], capture_output=True, text=True).stdout.strip()
    m = re.search(r"([^/:]+)/([^/]+?)(?:\.git)?$", url)
    if not m:
        sys.exit("cannot read the repository from the git remote 'origin'")
    return f"{m.group(1)}/{m.group(2)}"


def api(path: str, raw=False):
    out = subprocess.run(["gh", "api", path], capture_output=True, text=True)
    if out.returncode:
        raise RuntimeError(f"gh api {path}: {out.stderr.strip()}")
    return out.stdout if raw else json.loads(out.stdout)


def named(job, prefixes):
    return any(job["name"] == p or job["name"].startswith(p + " (") for p in prefixes)


def verdict(r: str, run, jobs, group) -> str | None:
    """'clean', a reason it is not, or None when the run has none of the group's jobs."""
    g = GROUPS[group]
    mine = [j for j in jobs if named(j, g["real"] + g["seeded"])]
    if not mine:
        return None
    if any(j["status"] != "completed" for j in mine):
        return "in progress"
    real_seen, seeded_seen = False, 0
    for j in mine:
        log = api(f"repos/{r}/actions/jobs/{j['id']}/logs", raw=True)
        if "Process completed with exit code" in log or "Traceback" in log:
            return f"{j['name']}: a step failed"
        if "DIFFERENT" in log:
            return f"{j['name']}: a seeded fault differs"
        m = g["real_line"].search(log)
        if m:
            real_seen = True
            if m.group(1) != "0" or m.group(2) != "0":
                return f"{j['name']}: the real content differs"
        if named(j, g["seeded"]):
            if "per check (faults caught by both" not in log:
                return f"{j['name']}: no seeded-fault result"
            seeded_seen += 1
    if not real_seen:
        return "no comparison on the real content"
    if not seeded_seen:
        return "no seeded faults"
    return "clean"


def main() -> int:
    n = int(sys.argv[sys.argv.index("--runs") + 1]) if "--runs" in sys.argv else 30
    r = repo()
    runs = api(f"repos/{r}/actions/workflows/{WORKFLOW}/runs?branch=main&event=push&per_page={n}")["workflow_runs"]
    jobs = {run["id"]: api(f"repos/{r}/actions/runs/{run['id']}/jobs?per_page=100")["jobs"] for run in runs}
    for group in GROUPS:
        print(f"group {group}:")
        streak, counting = 0, True
        for run in runs:
            v = verdict(r, run, jobs[run["id"]], group)
            if v is None:
                break
            print(f"  {run['created_at']} {run['head_sha'][:8]}: {v}")
            if v == "in progress":
                continue
            if counting and v == "clean":
                streak += 1
            else:
                counting = False
        print(f"  clean runs in a row: {streak} of {NEEDED}" + (" (wave 8 exit met)" if streak >= NEEDED else ""))
    return 0


if __name__ == "__main__":
    sys.exit(main())
