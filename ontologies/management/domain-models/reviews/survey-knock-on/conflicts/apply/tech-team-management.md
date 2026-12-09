---
status: draft
---

# tech-team-management: carrying conflicts 7, 9 and 20 through

## Changed

| # | File | Change |
|---|---|---|
| 7 | `ontologies/technical/knowledge-catalog/capabilities/member-selection.md` | Open question 5 settled: role holder decides the placement; admission by consensus is "admission to the team", no comparison, not a further selection; source added |
| 7 | `ontologies/technical/knowledge-catalog/capabilities/commitment-matching.md` | Placed-person exception words admission as without comparison; source added |
| 9 | `ontologies/technical/knowledge-catalog/capabilities/commitment-matching.md` | New exception: match stands on member's agreement; role recording optional; Finance 7 only where a match changes spending (pointer); source added |
| 9 | `ontologies/technical/knowledge-catalog/contracts/commitment-matching.md` | Guarantee 1 adds optional recording, disagreement to the team, Finance 7 pointer; source added |
| 20 | `ontologies/technical/knowledge-catalog/capabilities/tmlu-record-keeping.md` | "Affected" defined; without agreement nothing recorded, then facilitation, then escalation; source added |
| 20 | `ontologies/technical/knowledge-catalog/contracts/tmlu-record-keeping.md` | Error-table remedy for `tech.not-ready.tmlu-not-agreed-by-team` carries the route; source added |

## Graph changes needed

| # | Change |
|---|---|
| 7 | Retire nothing in the graph; if the team names an admission capability, add one `part_of` `tech:subdomain/membership-hiring` (not decided) |
| 7 | `tech:journey/graduate-and-developing-employee-placement` and `tech:journey/new-hire-onboarding-and-assessment`: reword the admission stage as "admission to the team"; stop using `tech:capability/member-selection` at the admission stage |
| 20 | `tech:journey/first-tmlu-agreement`: its separate "Team agreement of the TMLU" stage becomes agreement of those affected |

## Error codes needed

| # | Change |
|---|---|
| 7 | Retire `tech.undecided.placement-or-own-selection` in `ontologies/technical/knowledge-catalog/contracts/errors.md` |
| 20 | `bss.undecided.tmlu-negotiation-without-agreement` (Business Support) to read "agreed by those affected" |

## Context-map links implied

None.

## Domain map

| # | Change |
|---|---|
| 7 | Technical domain-map placement row to read "placement proposed, then admission by consensus; no selection" |

## Other domains' files

| # | File or agent | Change |
|---|---|---|
| 7 | `mgmt-human-resources` | HR 8 unchanged; how a declined placement returns is open |
| 9 | `pt-management` (commitment-and-capacity-matching, guarantee 8) | Role approval becomes optional recording; needs agreement from `pt-management` |
| 20 | `bss-coaching-advice` | Undecided code wording above; needs agreement from `bss-coaching-advice` |
| 7 | `tech-talent-development` | Admission wording in `graduate-intake` and `new-hire-onboarding` entries |

## Open points

| # | Point |
|---|---|
| 7 | How a declined placement returns |
| 7 | Whether to name an admission capability for `tech-team-management` |
| 9 | Which role records a match (Management open question 7) |
