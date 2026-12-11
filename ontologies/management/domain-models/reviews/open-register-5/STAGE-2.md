---
id: mgmt:review/open-register-5-apply-stage-2
status: draft
owner: mgmt:subdomain/governance
---

# Apply, stage 2 for domain agents (fifth open register)

The stewards and the cartographer have done their part (`apply/steward-*.md`, `apply/context-maps.md`). What is left is the rows that one domain's notes address to **another domain's files**, which only the owning domain agent may change.

**Domain agent.** Read [`APPLY.md`](APPLY.md) (the rules still hold: nobody invents; label a new name "Proposal"; no figures; the allowed command verbs), then search every file in `apply/` for your agent name and your capabilities' slugs. Apply each row addressed to your own files that names the change exactly. Also fix any error that `python3 scripts/validate_tools.py` or `python3 scripts/validate_catalog.py` reports in your own files, if you have a shell (for example the verb `reassign` is not allowed: use one of approve, decline, dispose, hand-over, issue, propose, publish, record, request, withdraw).

Edit in place with targeted edits; never rewrite a whole file. Don't edit graph, errors.md, context-map or generated files: list what they need. Don't commit, push or switch branches.

Append a section "## Stage 2" to your own `apply/<agent>.md`: rows applied; rows not applied, with the reason; anything still needed from a steward. If no row is addressed to you, write one line saying so.
