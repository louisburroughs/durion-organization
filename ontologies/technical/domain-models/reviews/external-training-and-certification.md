---
id: tech:domain-model/review/external-training-and-certification
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Arranging external training or certification for a member

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/external-training-and-certification` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-talent-development-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-talent-development-1` | Who commits the Technical Team's budget to a member's course or certification: the Mentor's approval (the graph's accountable role), the Team budget steward, or the team by consensus; and does a Technical Team training purchase go through the Management Team's Procurement or does the team buy for itself within a limit? | The specification's outcome for approval (what an approved arrangement commits) and possibly stage 4 of tech:journey/external-training-and-certification, which uses Budget tracking, a capability that approves no spending. |
| `tech-talent-development-1` | Where is a member's completed course or certification recorded: a team record in Mentoring & skill growth, or the Management Team's employee record in Employment & separation? | The specification's outcome for stage 5 (what 'recorded' means) and whether a hand-over to the Management Team is added to the journey. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-talent-development-1` | tech:subdomain/mentoring-skill-growth | tech:subdomain/team-budget-profit-share-allocation | The approved training arrangement, for the team's budget (stage 4); two domains of the Technical Team, so only an agreed message may cross. |
| `tech-talent-development-1` | tech:subdomain/mentoring-skill-growth | mgmt:subdomain/payables | A training purchase for payment (stage 4). |
| `tech-talent-development-1` | bss:subdomain/people-practice-training-materials | tech:subdomain/mentoring-skill-growth | Which programmes Business Support already offers (stage 2); already reported by bss-people-enablement-1. |
| `tech-talent-development-1` | bss:subdomain/vendor-management | tech:subdomain/mentoring-skill-growth | Vendor selection guidance for choosing a training provider (stage 3). |
| `tech-talent-development-1` | tech:subdomain/mentoring-skill-growth | open | A member's completion or certification, if it is to be recorded in the Management Team's employee record (stage 5 gap). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-talent-development-1` | Whether time a non-exempt employee spends in employer-arranged training or certification counts as hours worked and must be paid | US federal (wage-and-hour law) and the states involved, not listed; then Canada, federal and provincial employment standards | US Department of Labor regulations and guidance; state labour departments; Canadian federal and provincial employment-standards legislation |
| `tech-talent-development-1` | Whether what Durion pays for a course or certification for an employee is taxable to the employee or must be reported | US federal (IRS) and the states involved; then Canada (CRA) | IRS publications on employer-provided education and fringe benefits; CRA guidance on employer-paid training |
| `tech-talent-development-1` | Whether Durion may require repayment of training costs when an employee leaves, and on what terms | US states involved, not listed (state law varies); then Canadian provinces | State statutes and labour-department guidance; provincial employment-standards legislation |
| `tech-talent-development-1` | Accessibility of outside courses for members with disabilities, and accommodation in training | US federal (ADA) and the states involved; then Canada (federal and provincial human rights and accessibility law) | EEOC guidance; Canadian Human Rights Commission and provincial guidance |
| `tech-talent-development-1` | How long training and certification records about an employee must or may be kept | US federal and the states involved; then Canada (PIPEDA and provincial law) | Federal recordkeeping regulations; Office of the Privacy Commissioner of Canada |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-talent-development-1` | mgmt:catalog/capability/team-purchase-payment (open question 1; mgmt.undecided.team-purchase-from-a-team-other-than-a-product-team) pays purchases of Product Teams only, yet tech:journey/external-training-and-certification stage 4 uses it for the Technical Team's training purchase. Would change stage 4 of the journey; already open in the Management catalog. |
| `tech-talent-development-1` | mgmt:catalog/policy/corporate-buying-sits-in-procurement names only Product Teams as buying for themselves within limits and leaves the Technical Team's own buying unstated; the journey's stage 3 gap asks the same. Would change the specification's outcome for approval; raised to the steward above. |
| `tech-talent-development-1` | bss:catalog/capability/external-training-programme-sourcing is scoped to people-practice training with no context-map row to the Technical Team, yet the Technical journey uses it at stage 2 for technical skills (bss.undecided.programmes-offered-to-technical-team). Already reported by bss-people-enablement-1; changes no stage, owner or outcome of this capability. |
| `tech-talent-development-1` | bss:catalog/capability/vendor-selection-guidance is scoped to Product Teams (its open question 6); the Technical journey uses it at stage 3. Changes no stage, owner or outcome here; park in the Business Support domain map. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-talent-development-1` | Whether evidence from external training reaches Learning effectiveness review and Readiness review. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | What follows when a member does not complete a course or obtain a certification, or when a training provider cannot deliver. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | The member leaving or transferring while a training arrangement is open (tech:journey/departure-during-development). | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Role question: no role exists for the member being trained, so the member's agreement to an arrangement cannot be tied to a role. | ontologies/management/domain-models/domain-map.md |
| `tech-talent-development-1` | What, if anything, about the member passes to a training provider, and under which privacy policy; needs agreement from bss-data-management-security. | ontologies/business-support/domain-models/domain-map.md |
| `tech-talent-development-1` | Who besides the Mentor and the Capability assessor may read a training arrangement (for example the Team budget steward at stage 4), and for how long it is kept. | ontologies/technical/domain-models/domain-map.md |
| `tech-talent-development-1` | Glossary homonym: the Management glossary's 'Certification' means Durion's certification by a certification body; a member's certification here is a different thing and is named 'Completion of the training'. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
