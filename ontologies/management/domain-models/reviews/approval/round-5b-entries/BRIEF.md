# Approval round 5b: capability entries (brief)

The Board's choices (15 December 2026):

- **What approval covers:** the entry text as written. That is the description, where the capability sits, its roles, when it starts and ends, its exceptions and the rules it depends on. The **"How it is done"** section (mode and provider) **stays a proposal** until the tool designs are approved. Open questions, figures still to be set and evidence still needed stay open.
- **Steward:** the capability's accountable role in the graph (`owned_by`, accepted in round 4a), set by a script. The six slot entries have no accountable role, so the Team Management agent proposes one for each.
- **Review:** as in round 5a. The home domain's agent reviews every entry of its own. Then the teams consent, the Management agents agree for Governance, and The Board confirms.
- **Binding entries:** the 12 short entries of the team capabilities that fill a slot of the common hiring shape are approved with their slot, in the Management Team Management batch.

**Scope:** 711 entries: 693 entries, 12 binding entries and 6 slots. Your list is `lists/<your-agent-name>.md`.

## What to flag

Flag only real problems. Leave anything a script handles: status, version, steward, the "candidate" and "not agreed until its steward approves it" sentences, and "none is agreed" for roles. The kinds are:

1. **Contradiction:** the entry contradicts a recorded decision (a domain map's Decisions from review, a `decisions-steward-survey.md`, the open registers' confirmations) or an accepted node (its subdomain, its roles, its journeys' stages as accepted in round 4b).
2. **Graph nodes:** `graph_nodes` is wrong (a missing or wrong node).
3. **Roles section:** the roles section does not match the graph's `owned_by` and contributing `relates_to` roles.
4. **Wording:** a subdomain or domain is said to act, a person is named, a vendor or technology is named, or one country's law is stated as universal.
5. **Settled open point:** an open question that a recorded decision already settles. Remove it or narrow it, citing the decision.
6. **Law source:** a statement of law with a wrong source or none.

Cite the file and the row for every finding. Invent nothing. Where a fix is not plain from the record, say "open" and give no text.

## Findings file

Write `findings/<your-agent-name>.md` in this format:

```
# Round 5b findings: <agent>

Entries reviewed: N. Entries with findings: M.

## Findings
| Entry id | Kind (1-6) | Source (file, row) | Proposal (exact old -> new text, or node change) |
```

The slot entries also get a `## Slot stewards` table: `| Entry id | Steward role id | Why |`.
