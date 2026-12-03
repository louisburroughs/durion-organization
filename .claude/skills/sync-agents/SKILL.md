---
name: sync-agents
description: 'Regenerate the domain agents and the .claude/README.md index after a domain map or research-sources.yaml changes, and add or adjust research sites. Use after any domain or subdomain change, or when the allow-list changes.'
---

# Sync the agents

Skills grant no invention. If a step needs a design choice that the repository, a cited source or the user has not already settled, stop and ask the user, or put it to the domain agent that owns the subdomain (see `.claude/README.md`).

- **Regenerate:** `python3 scripts/generate_agents.py`. It writes one agent per domain (`.claude/agents/<prefix>-<domain>.md`) from each `domain-map.md`, and rewrites `.claude/README.md`.
- **Check only:** `python3 scripts/generate_agents.py --check` exits 1 if anything is stale.
- **New or renamed domain:** the script fails until `.claude/research-sources.yaml` has an entry for the new agent name. Ask the user which sites the domain needs, or have `research-librarian` suggest candidates, then add them.
- **Shared topics:** `.claude/topics.yaml` lists the agents in different teams that cover the same topic, and what each one holds. Keep each `holds` line a restatement of that agent's domain map. When a responsibility moves, update the topic in the same PR. The script fails if a topic names an agent that no longer exists.
- **New site:** add it under `hosts:` with a name and a kind, list it for the agents that need it, and tell the user it must also be added to the network allow-list.
- Never edit a generated agent file by hand. Change the domain map, the registry or the generator instead. Support agents (`research-librarian`, `context-map-cartographer`, `ontology-consistency-reviewer`, `knowledge-steward`) are written by hand.
