# Approval round 4a: roles (brief)

The Board, 15 December 2026 (method for round 4): roles first (4a), journeys after (4b); the same steps as rounds 2 and 3, one pull request each.

- **What is approved:** each role's (`Actor` node's) name and description, the domains it works in, the capabilities it is accountable for (`owned_by`) and those it contributes to (`relates_to`). A role is a named set of responsibilities, never a person or a position; who holds it is not recorded, and no personal data goes in.
- **Which:** all 139 candidate roles, each reviewed by the domain agent of the domain where most of the capabilities it is accountable for sit.
- **Steps:** each domain agent reviews its own roles and flags problems; each team consents; the Management agents agree for Governance; The Board confirms everything at once.

## What the owning domain agent does

Read your list (per role: id, name, basis, description, domains, the capabilities it is accountable for and contributes to). Flag a role only for one of these, with the source that shows it:

1. **Duplicate:** it is the same set of responsibilities as another role (in any team). Each team's own parallel roles (for example a consensus steward in each team) are not duplicates.
2. **Wrong accountability:** it is accountable for a capability that a recorded decision puts with another role or another team, or a capability's accountable role should be one of its contributors. Name the capability and the right role.
3. **Contradiction:** its name or description contradicts a recorded decision ("Decisions from review" row or `decisions-steward-survey.md`; cite it).
4. **Not a role:** it is a person, a position, a team, a subdomain or an outside party's whole organization rather than a set of responsibilities.
5. **Wording:** the name or description is unclear, names a person or a technology, or does not say what the role is responsible for. Keep wording fixes few and small.

Everything you do not flag, you consent to. Do not touch capabilities, journeys, entries, specifications, contracts or tool designs.

For each flagged role, give a **Proposal**: a new name or description (Old and New, exact), a change of accountable role for a named capability (from, to), a new domain link, a merge into another role, or removal. Prefer the smallest change.

## Output

Write `findings/<your-agent-name>.md` in this folder (the only file you write):

```
# <agent>: <n> roles, <k> flagged
| Id | Kind (1-5) | Source | Proposal |
```

Then "No other findings: I consent to the rest." Keep it under 500 words. Edit no other file.
