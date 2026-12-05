---
id: mgmt:domain-model/review/profit-share-bonus-payout
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Paying the bonuses a team allocates

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/profit-share-bonus-payout` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-team-management-1`, `mgmt-team-management-1`, `pt-finance-1`, `tech-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-team-management-1` | May the Business Support Team use its profit share for anything other than payments to its members (as a Product Team may for marketing or R&D, and the Management Team for whatever it decides), or is it allocated among members only? | The specification's outcome (what an allocation may contain) and stage 2 of mgmt:journey/profit-share-bonus-payout for this team (only the part allocated as bonuses would go to payroll). |
| `bss-team-management-1` | Does the Business Support Team's agreed allocation go to Payroll & benefits by the same route as a Product Team's bonus allocations (a new context-map row and the Bonus payout contract widened to every team)? | Stage 3 of the journey for the non-Product teams, and whether Bonus payout requires this capability. |
| `bss-team-management-1` | When the Business Support Team does not reach consensus on its allocation, does the hiring route (consensus facilitation, then escalation, the outcome only returning the matter to the team) apply, and is anything paid meanwhile? | The specification's outcome for a failed consensus and the stages of bss:journey/profit-share-allocation. |
| `mgmt-team-management-1` | How does the Management Team's allocation reach the board and the board's approval reach payroll: through Governance's board reporting, or directly on the row between the board and Team budget & profit-share allocation (which today names capital spending only)? And does bonus payout pay the Management Team's allocations as it does a Product Team's? | Stage 2 of mgmt:journey/profit-share-bonus-payout (it would need board reporting, or a stage of its own for the board's approval) and the scope of bonus payout's contract. |
| `mgmt-team-management-1` | Every member has a personal stake in an allocation that may pay members. Is the board's approval the whole handling of that conflict, or does the conflict-of-interest rule require something of the team's own decision? | The specification's first scenario (who may take part in the consensus) and whether decision conflict handling is used in the stage. |
| `pt-finance-1` | Is the split of a Product Team's profit share a collective decision made by consensus? The graph edge, the mode reason and the candidate journey say so; no domain-map sentence states it. | The specification's outcome (scenarios 1 and 2, precondition 2, guarantee 2) and point 3 of the new policy. |
| `pt-finance-1` | Stage 2 of mgmt:journey/profit-share-bonus-payout is 'Allocation of bonuses by the team', but Profit share allocation only agrees the bonus portion; the allocations to members come from Bonus structure design. Should the stage be split or renamed? | The journey's stages. |
| `tech-team-management-1` | What may the Technical Team's profit share be used for: payments to its members only (graph and journeys: 'among its members'), or also or instead experimentation and shared capability (operating model)? A decision exists for the Management Team and for Product Teams, none for the Technical Team (nor, in the same wording, for Business Support). | The specification's outcome (scenario 'The team's share is allocated among its members by consensus' would become an allocation among uses, with a bonus portion as in a Product Team) and stage 2 of mgmt:journey/profit-share-bonus-payout, where only the bonus portion would pass to payout. |
| `tech-team-management-1` | When the Technical Team cannot reach consensus on its allocation, does the hiring route (Business Support's consensus facilitation, then Governance, with the outcome only returning the matter to the team) apply, and is the period's share held unpaid meanwhile? | The specification's outcome (a scenario for a failed consensus could be written) and whether the journey has a stage for it. |
| `tech-team-management-1` | Does the bonus payout (mgmt:capability/bonus-payout) take the Technical, Business Support and Management Teams' allocations on the same terms as a Product Team's? Its contract and the context-map row cover Product Teams only. | The journey's stages 2 to 3 (the hand-over) and whether tech:capability/profit-share-allocation precedes or is required by bonus payout; a context-map row and a cross-domain contract would follow. |
| `tech-team-management-1` | Is the basis for allocating among members the team's free choice by consensus each period, a standing structure the team agrees once (as a Product Team's bonus structure), or bound by corporate rules? | The specification's outcome, and whether the Technical Team needs a capability like pt:capability/bonus-structure-design (a new capability and owner). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-team-management-1` | bss:subdomain/team-budget-profit-share-allocation | mgmt:subdomain/payroll-benefits | The Business Support Team's agreed allocation of its profit share, for payout. The only context-map row is 'Bonus allocations from the team's profit participation' from Product Teams. |
| `bss-team-management-1` | bss:subdomain/product-economics-profit-participation | bss:subdomain/team-budget-profit-share-allocation | The Business Support Team's own calculated profit participation for a period (Financial Advisory to Team Management, two domains of one team). |
| `mgmt-team-management-1` | mgmt:subdomain/team-budget | mgmt:subdomain/payroll-benefits | Bonus allocations from the Management Team's share of corporate profits (the only row is from Product Teams) |
| `mgmt-team-management-1` | bss:subdomain/product-economics-profit-participation | mgmt:subdomain/team-budget | The Management Team's calculated share of corporate profits (calculated allocations return to Accounting & financial reporting; nothing carries the share on) |
| `mgmt-team-management-1` | mgmt:subdomain/team-budget | external party: board of directors & advisors | The Management Team's profit-share allocation, for approval, and the board's decision back (the row between the two names larger capital items only; other approvals cross at Governance) |
| `mgmt-team-management-1` | mgmt:subdomain/team-budget | open | The part of an approved allocation that goes to uses other than payments to members |
| `pt-finance-1` | pt:subdomain/profit-participation-allocation | pt:subdomain/consensus-decisions-escalation | The proposed split, for the team's consensus decision; and the team's consensus on it back (graph edge only) |
| `pt-finance-1` | pt:subdomain/marketing | pt:subdomain/profit-participation-allocation | Proposals for the marketing share (graph role edge; the context-map row runs the other way, carrying the marketing fund) |
| `pt-finance-1` | pt:subdomain/product-roadmap-improvement | pt:subdomain/profit-participation-allocation | Proposals for the R&D share (the journey names the Roadmap steward at the proposal of the split; the row runs the other way) |
| `tech-team-management-1` | tech:subdomain/team-budget-profit-share-allocation | mgmt:subdomain/payroll-benefits | The Technical Team's agreed allocation among its members, for payout through payroll. The Management context map's row names Product Teams only; the Technical Team's map has no row. The graph has a relates_to edge ('payout of what the team allocates'). |
| `tech-team-management-1` | bss:subdomain/product-economics-profit-participation | tech:subdomain/team-budget-profit-share-allocation | The team's calculated share of total company profits. Business Support's context map has the row ('profit participation', out to the Technical Team); the Technical Team's context map does not mirror it, and it names no receiving subdomain. |
| `tech-team-management-1` | tech:subdomain/membership-hiring | tech:subdomain/team-budget-profit-share-allocation | Who the team's members are for the period. Same domain (may share a model); reported only because no internal link in the Technical Team's context map shows it. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-team-management-1` | Which rules bear on how a team divides profit share among its own members (for example equal-pay and pay-discrimination rules) and on a peer-decided payment | US federal; the US states where members work (not known); Canada federal and provincial | Regulator guidance (for the US, the Equal Employment Opportunity Commission and the Department of Labor; for Canada, the federal and provincial labour and human-rights bodies) |
| `bss-team-management-1` | Whether a profit-share payment allocated at a team's discretion is treated as a discretionary or a non-discretionary bonus for the regular rate of pay; the RAG note behind mgmt:catalog/policy/bonus-and-the-regular-rate-of-pay may already cover it and should be checked against this case | US federal; Canada differs | Regulator guidance already cited in the Management RAG research note on bonus pay and withholding |
| `mgmt-team-management-1` | Whether a profit share paid to Management Team members who are also directors or officers needs any approval, disclosure or interested-party handling beyond the board's approval | US, Delaware (the entity); Canada if a Canadian entity is formed | Delaware General Corporation Law and official guidance on interested-director and officer compensation |
| `mgmt-team-management-1` | Whether a discretionary or formula profit-share bonus to Management Team members is treated differently for wage payment, overtime exemption or timing-of-payment purposes by state or province | US states where members work (not listed); Canada by province | State labour department and provincial employment standards guidance |
| `tech-team-management-1` | Whether any pay-equity or non-discrimination requirement bears on how a team shares profit among its members (the basis a team may or may not use). | US federal and the states where members work (not listed); Canada federal and provinces | Regulator guidance (for the US, the Equal Employment Opportunity Commission; state labour agencies; for Canada, federal and provincial human rights and pay equity bodies) |
| `tech-team-management-1` | Whether a profit share that members agree among themselves is treated for wage-and-hour and tax purposes as the Management RAG's bonus notes describe for a bonus a Product Team allocates (the notes were written for a Product Team's bonus). | US federal; Canada federal; states and provinces not covered | Regulator guidance on wages, overtime and withholding; belongs to Payroll & benefits (mgmt-human-resources) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-team-management-1` | mgmt:catalog/contract/bonus-payout says it covers a Product Team's allocations only and its precondition 1 names a Product Team, while mgmt:journey/profit-share-bonus-payout stage 2 and the graph (bss:capability/profit-share-allocation relates_to mgmt:subdomain/payroll-benefits, 'payout of what the team allocates') have the Business Support Team's allocation paid by the same capability. The Management and Business Support context maps carry no row for it. Would change: a journey's stages (stage 3 for non-Product teams). Not resolved here. |
| `bss-team-management-1` | The journey's stage 2 is titled 'Allocation of bonuses by the team' and its trigger speaks of allocating 'part of' the profit share to bonuses, while the Business Support graph node allocates the whole share 'among members'. Whether the two mean the same for this team is the first question for the steward. |
| `mgmt-team-management-1` | mgmt:catalog/contract/bonus-payout covers a Product Team's allocations only and rests on the Product Teams row, while mgmt:journey/profit-share-bonus-payout has the Management, Business Support and Technical Teams' allocations paid by the same capability. Not resolved here. Answer would change the scope of bonus payout's specification; needs agreement from mgmt-human-resources. |
| `mgmt-team-management-1` | The Management context map's row between the board and Team budget & profit-share allocation carries only larger capital items, while the domain map and the graph (board member role) have the board approve the profit-share allocation. Answer would change a journey's stages (see for_steward); needs agreement from mgmt-strategy-governance. |
| `pt-finance-1` | None with the related agents' recorded positions. Note for consistency: mgmt.not-permitted.profit-share-not-a-pay-decision (Management Team) and the new pt.not-permitted.profit-share-allocated-outside-the-team state the same boundary from the two sides. |
| `tech-team-management-1` | What the Technical Team's profit share is for: ontologies/technical/knowledge-graph/graph.yaml (tech:capability/profit-share-allocation, 'among its members') and the journeys against ontologies/management/rag/sources/Durion_Organizational_Operating_Model_Rev8.md ('Technical Team: Agreed percentage of total profits; experimentation and shared capability'); ontologies/technical/domain-models/domain-map.md says only 'allocating its agreed percentage'. Would change a specification's outcome; raised under for_steward. |
| `tech-team-management-1` | ontologies/business-support/domain-models/context-map.md has the row 'Product economics & profit participation / profit participation / Out to the team' for the Technical Team; ontologies/technical/domain-models/context-map.md has no matching row. Changes no stage, owner or outcome; parked. |
| `tech-team-management-1` | ontologies/management/domain-models/context-map.md ('Product Teams / Payroll & benefits / Bonus allocations from the team's profit participation') and mgmt:catalog/contract/bonus-payout cover Product Teams only, while mgmt:journey/profit-share-bonus-payout and the Management domain map ('paying the bonuses teams allocate') include every team. Needs agreement from mgmt-human-resources; raised under for_steward. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-team-management-1` | A person who joined or left the team during the period: whether and how the allocation covers them. | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | Each member has a personal stake in an allocation among members; what the conflict-of-interest rule requires is not recorded. | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | The percentage of total company profits and the profit it applies to; no Decisions from review row states the Business Support Team's share. | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | Whether the allocation must add up to the calculated share and what happens to an unallocated part. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | What the Team decision log holds of the allocation (amounts or only the fact), and the retention period of the allocation record; needs agreement from bss-data-management-security. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Whether Product results explanation applies to Business Support's own share (journey map gap, bss:journey/profit-share-allocation, stage 2); needs agreement from bss-financial-advisory. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Whether an allocation is tested against corporate bonus rules; they are not defined. | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | The graph's secondary mode (deterministic arithmetic after the decision) has no operation; what the arithmetic is, is not described. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | The graph has no role id for a Business Support Team member as such, so reading one's own allocation cannot be expressed in callers.roles. | ontologies/management/domain-models/domain-map.md |
| `bss-team-management-1` | Role question: who holds the Business Support budget steward role. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | How the Management Team's share of corporate profits is set and who agrees it (tabled; the contract's first precondition assumes a share exists). | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | What the team may do after the board declines an allocation, and what happens to the share meanwhile. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | The path for uses of the share other than payments to members (the journey sends them through team spending decisions, whose description names the operating budget only). | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Whether the board's approval of the profit rules and its approval of the allocation are one approval or two; and whether a catalog policy should state the board's approval of the allocation (only the domain-map row does today). | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Whether a deadlock on the members' own profit share can go to the CEO or the CTO, who are themselves members with a stake. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | A member who joins or leaves during the period: whether and how the member takes part in the allocation. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Whether the board's decision is recorded in this capability or only in Governance's records. | ontologies/management/domain-models/domain-map.md |
| `pt-finance-1` | Nil share or loss; uses other than marketing, bonuses and R&D; unallocated or unspent funds carrying over. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Changing an agreed split after bonus allocations are sent or funds committed. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Where the agreed split is kept (Profit participation allocation, the team decision record, or both). Needs agreement from pt-management. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | No cross-domain contract exists for the row 'team P&L explained, profit participation'; it is bss-financial-advisory's to write. Whether a team can question a calculation before allocating. | ontologies/business-support/domain-models/domain-map.md |
| `pt-finance-1` | Cross-domain contracts for the rows 'marketing fund' and 'R&D fund' were not written: the hand-over sits in Marketing fund allocation and R&D fund allocation, which are not in this journey. | ontologies/product-team/domain-models/domain-map.md |
| `pt-finance-1` | Every member has a personal stake in the bonus portion; Governance's conflict-of-interest rule has no recorded content. | ontologies/management/domain-models/domain-map.md |
| `pt-finance-1` | New policy pt:catalog/policy/team-allocates-its-own-profit-participation overlaps bonus-structure-within-corporate-rules (same delegated-column sentence); whether they should be one entry. | ontologies/product-team/domain-models/domain-map.md |
| `tech-team-management-1` | Every member has a personal stake in the allocation; the common consensus contract stops on a personal stake and the conflict-of-interest rule's content is not recorded. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Whom the allocation covers when membership changed within the period (joiner, leaver, transfer, a new hire placed for onboarding). | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Whether the allocation must add up to the calculated share, and what happens to a part left unallocated; the rule for 'the arithmetic' the graph calls rule-based. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | The Technical Team's context map does not mirror Business Support's row 'Product economics & profit participation / profit participation / Out to the team'. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Who within the team may see each member's allocation, and the retention period for the record. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | The percentage, the period and how often the cycle runs are not recorded. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Role question: who holds the Team budget steward role, and whether its holder may prepare a proposal that includes the holder's own share. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Whether the team is told that its allocation has been paid (the bonus payout contract leaves the receiver open). | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | The graph gives the capability a deterministic secondary mode; no check operation was written because no arithmetic rule is recorded. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | tech:journey/profit-share-allocation-cycle places this capability at 'Preparation of the allocation proposal' (stage 2) and the agreement at stage 3 (Consensus decision-making); mgmt:journey/profit-share-bonus-payout puts the whole allocation in one stage. The contract covers proposal, record of agreement and hand-over, with the consensus itself left to Consensus decision-making. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
