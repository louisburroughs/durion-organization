# Approval round 5c: specifications (brief)

The Board's choices (15 December 2026):

- **What approval covers:** only the scenarios whose outcome rests on a recorded decision. The other scenarios stay in the specification, marked **proposed**.
- **Steward:** the same as the capability's approved entry: its accountable role, or for a slot the role that owns the Management Team's own filler. A script sets it.
- **Review:** as in round 5b. The home domain's agent reviews every specification of its own. Then the teams consent, the Management agents agree for Governance, and The Board confirms.
- **Header:** `# status: accepted`, `# version: 1.0.0` and `# decision: <row>`, as for entries and rules. A script sets them.

**Scope:** 699 specifications (693 capabilities' and the 6 slots'), 5,447 scenarios. Your list is `lists/<your-agent-name>.md`.

## Decided or proposed

A scenario is **decided** when its outcome (its `Then` lines) follows from one of these:

- a recorded decision: a domain map's Decisions from review, a `decisions-steward-survey.md`, or the open registers' confirmations and Board answers;
- an accepted policy or invariant (round 5a);
- the text of the capability's accepted entry (round 5b): its description, where it sits, its roles, when it starts and ends, its exceptions and its rules. "How it is done" and the open questions do not count.

A scenario is **proposed** when its outcome rests on anything else: the mode or provider ("How it is done", for example an approval step that exists only because of the mode), an open question, a figure still to be set, or nothing in the record.

This reading of The Board's choice goes back to The Board for confirmation with the round.

## What to flag

1. **Proposed:** a scenario that is not decided. Give the scenario's name and why (what its outcome rests on).
2. **Contradiction:** a scenario contradicts a recorded decision or the accepted entry. Give the fix (exact old -> new lines), citing the source.
3. **Header:** `capability`, `rules`, `sources` or the "Not covered" notes are wrong or out of date (for example a note about a point a decision has since settled).
4. **Wording:** a subdomain or domain acts, a person is named, a vendor or technology is named, or one country's law is stated as universal.

Leave status, version, steward and decision to the script. Every scenario you do not list is taken as decided, so list every proposed one. Cite the file and the row for every finding. Invent nothing. Where a fix is not plain from the record, say "open" and give no text.

## Findings file

Write `findings/<your-agent-name>.md` in this format:

```
# Round 5c findings: <agent>

Specifications reviewed: N. Scenarios: S. Proposed: P. Other findings: F.

## Findings
| Specification id | Scenario | Kind (1-4) | Source (file, row) | Proposal (why proposed, or exact old -> new text) |
```
