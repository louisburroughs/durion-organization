---
name: save-tokens
description: 'Choose the cheapest model that can do each agent run, and keep agents from reading or returning more than they need. Use before spawning agents, above all in the large runs (run-journey, settle-open-items, team-consensus, answer-survey), and whenever a task would read a graph.yaml or a long review file.'
---

# Save tokens

The point: most of the cost in this repository is agents reading large files and returning long answers, and a few runs spawn dozens of agents at once. Pick the right model for each run and keep what goes in and out small. Saving tokens never changes a rule: the invention rule, the consensus process and the checks stay as they are.

## Which model each agent uses

Each agent file sets a default in its front matter (`model:`). The Agent tool's `model` setting overrides it for one run.

| Agents | Default | Why |
| --- | --- | --- |
| The 29 domain agents (`mgmt-*`, `bss-*`, `tech-*`, `pt-*`) | `inherit` (the main session's model) | They draft designs, weigh law and tax, and reach consensus. Mistakes here become decisions. |
| `durion-ceo`, `durion-cto` | `inherit` | They speak for the founders. Their answers go to The Board. |
| `knowledge-steward` | `sonnet` | Carries recorded decisions into the catalog and graph by rule. No design. |
| `context-map-cartographer` | `sonnet` | Edits tables, runs the diagram script, looks at renders. No design. |
| `ontology-consistency-reviewer` | `sonnet` | Runs the checks and compares files against a fixed list. |
| `research-librarian` | `sonnet` | Searches allow-listed sites and cites what they say. |

The domain agents' default is set in `scripts/generate_agents.py`; never edit a generated agent to change it.

## When to override for one run

**Use `sonnet` for a domain agent** when the run applies settled content and makes no design choice:
- carrying rows already decided into its own entries, specifications, contracts and tool designs (the apply step of `settle-open-items`, knock-on passes);
- writing a short binding entry for a capability that fills a slot (`run-journey`, journeys with a common shape);
- answering competency questions from the repository, or marking register items as already settled.

**Use `haiku`** for work with no judgment at all, through `general-purpose` or a support agent:
- running the eight checks and reporting only failures;
- counting, listing or collating files (gathering notes files, merging registers by id, finding duplicates by id);
- checking that every expected notes file exists and parses.

**Keep the default** when a run proposes something new, resolves a conflict, writes a first specification or contract, facilitates (`bss-coaching-advice`), or escalates. If you are not sure, keep the default.

If a cheaper run returns work that fails a check twice, run it again at the default model rather than a third time.

## Keep what goes in small

- **Never read a whole `graph.yaml`.** Each is over 1 MB. Use `grep -n` for an id, or a short Python query with PyYAML for a list of nodes or edges.
- Don't read generated files to learn what is in them (`capability-map.md`, `role-map.md`, `journey-map.md`, `index.md`, `lexicon.yaml`, the generated diagrams). Read the source they are made from, or ask the script.
- Read a domain map's own section and its "Decisions from review", not the whole map, when the question is about one domain. Use `grep` on `decisions-steward-survey.md` instead of reading it.
- Give agents paths, not pasted content. A standing brief file (like `run-journey/brief.md`) is read once per agent; don't repeat it in the prompt.
- Give each agent only its own block of a plan or register, not the whole thing.
- Run checks with output trimmed: `python3 scripts/<check>.py 2>&1 | tail -20`, or grep for the failures.

## Keep what comes back small

- Ask agents to write their work to a notes file and return one line: the path and a count. The main session reads the notes only where it must.
- Ask the reviewer and the checks for failures only, not a list of what passed.
- Ask for no summary of what the agent read.

## Spawn fewer agents

- Batch: one agent run takes up to four capabilities (as `journey.py plan` already does), and one steward per team, not per item.
- Don't spawn an agent for a lookup you can do with one `grep`.
- Don't run the same question past an agent twice in one cycle; reuse its notes.
- Run independent agents in one message, so they work in parallel and nothing waits.
