# Approval round 3: capabilities (brief)

The Board, 15 December 2026 (Management domain map, Decisions from review, approval round 2 and the method answers for round 3):

- **What is approved:** each `Capability` node's name, its description, the subdomain it is `part_of` and the nodes it `relates_to`. Its degree of automation (`mode`) and provider stay proposals until the tool designs are approved; the roles it is `owned_by` wait for the roles round.
- **Which:** all 705 candidate capabilities and the 6 slots of the common hiring shape (reviewed by the Management Team Management agent; every team consents to them, since each team fills them).
- **Same review for all:** a capability a domain agent added (`basis: proposal`) is reviewed like one taken from the domain map (`basis: map`).
- **Steps:** each domain agent reviews its own capabilities and flags problems; each team consents; the Management agents agree for Governance; The Board confirms everything at once, with the corrections listed. One pull request.

## What the owning domain agent does

Read your list (one line per capability: id, name, basis, subdomain, description, the nodes it spans). Flag a capability only for one of these, with the source that shows it:

1. **Duplicate:** it does the same as another capability (in any team). Parallel capabilities in each team's own Team Management domain are not duplicates.
2. **Wrong place:** it belongs in another subdomain (name it) by the domain map's scope text or a recorded decision.
3. **Contradiction:** its name or description contradicts a recorded decision (a "Decisions from review" row or `decisions-steward-survey.md`; cite it).
4. **Not a capability:** it is a role, a single step, a document or an event, not something the organization is able to do.
5. **Wording:** the name or description is unclear, uses a technology or vendor name, names a person, or says who acts instead of what is done. Keep wording fixes few and small.

Everything you do not flag, you consent to. Do not touch mode, provider, owner, journeys, entries, specifications, contracts or tool designs.

For each flagged capability, give a **Proposal**: a new name or description (Old and New), a new `part_of`, a merge into another id, or removal. Removal and merges are proposals for The Board; prefer the smallest change.

## Output

Write `findings/<your-agent-name>.md` in this folder (the only file you write):

```
# <agent>: <n> capabilities, <k> flagged
| Id | Kind (1-5) | Source | Proposal |
```

Then "No other findings: I consent to the rest." Keep it under 600 words. Edit no other file.
