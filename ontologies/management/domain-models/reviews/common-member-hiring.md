---
id: mgmt:domain-model/review/common-member-hiring
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Hiring a team member (common shape)

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/common-member-hiring` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `decisions`, `pt-management-1`, `pt-management-2`, `pt-management-pass2`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-management-1` | Is the need for a new member a consensus decision of its own before the budget check (Product Team's version: stage 1, then budget), or is the only consensus the one to open the vacancy after the budget check (the shape: budget at stage 2, consensus at stage 3; Business Support decides to open, then confirms budget)? The common specification follows the shape. | The shape's stages (where Consensus decision-making (common) is used: stage 1, stage 3 or both) and the outcome of the scenario 'The team agrees by consensus to open a vacancy'; also whether the fillers' edge 'budget capability requires consensus' can hold. |
| `pt-management-1` | Is the team's budget confirmation a condition of the hand-over for employment? Business Support, Technical and Management versions say yes (on candidates only); the Product Team's version, kept here, has no such condition. | The specification outcome of Hiring within corporate procedures (common): whether nobody is handed over without a budget confirmation. |
| `pt-management-1` | Does the accountable role approve a drafted membership need before it is put to the team (Business Support's version only), and should the Product Team have a filler for Need identification (common)? | The specification outcome of Need identification (common), and a capability's existence and owner in the Product Team. |
| `pt-management-1` | When consensus fails in a non-Product team's own decision: can it ask Business Support for coaching (open for Business Support's own decisions), and where does an unresolved matter of the Management Team itself go? The common specification keeps the Product Team's wording. | The outcome of the scenario 'An unresolved matter leaves the team undecided, not outvoted'. |
| `pt-management-2` | Does the budget check (stage 2) give only a result (fits / does not fit; Product Team version) or also a budget confirmation by the team's budget role that opening the vacancy (stage 3) and the hand-over (stage 7) depend on (Business Support version; the Management Team's hand-over contract also expects one)? | The outcome of both slots' specifications; the requires edges from vacancy definition and from the hand-over to the budget slot |
| `pt-management-2` | Is the need for a new member agreed by consensus at stage 1? Both fillers' budget contracts make a consensus decision their first precondition, and the shape lists the consensus slot at stages 3 and 6 only. Linked: Business Support runs the budget check after the consensus to open, at stage 3, not at stage 2. | The shape's stages 1 to 3 (which stage uses consensus decision-making, and the order of the budget check and the consensus to open) |
| `pt-management-2` | When a planned hire does not fit the budget, does the Product Team outcome (Business Support sets out alternatives, the team decides) hold for all four teams, including Business Support's own budget, where its filler leaves the case open? | The specification's fourth scenario and guarantee 3 |
| `pt-management-2` | Three teams (Product, Technical, Management) have no vacancy-definition capability. Does each get a filler, and does opening a vacancy need a Management Team step? | Stage 3 of the shape and a capability's owner in three teams |
| `pt-management-pass2` | Does a slot get one tool design (operations, permissions) that every team's filler binds, or does each filler keep its own? No operations file exists for any of the six slots. | No stage or owner; the outcome of phase 8 for the shape, and whether the teams' equivalent error codes and operations are merged. |
| `pt-management-pass2` | The graph holds 'Hiring within corporate procedures (common) requires Vacancy definition (common)' and 'Member selection (common) requires Vacancy definition (common)', but three teams have no filler for that slot. Is the requirement meant for every team (so each needs a filler), or only where a filler exists? | Stage 3 of the shape and a capability's existence and owner in the Product, Technical and Management Teams; linked to the question on fillers already in the review notes. |

### Decided since the run

| From | Question | Decision |
| --- | --- | --- |
| `decisions` | Is the need for a new member agreed by consensus before the budget check? | No (5 December 2026, Management domain map). The only consensus before selection is the one to open the vacancy, after the budget check. The slot files were reworded: the budget check starts from a stated need, and the need goes to the budget check and then to the consensus to open. The questions below that ask this are answered. Still contradicting, left for the consolidation: the Product Team's operating-budget-planning and member-selection-and-hiring (contract, specification, tool design) and its code pt.not-ready.membership-need-not-agreed; Business Support's staffing-needs-identification and operating-budget-management contracts; and the graph edges 'bss staffing-needs-identification triggers consensus-decision-making', 'bss operating-budget-management requires consensus-decision-making' and 'pt operating-budget-planning requires consensus-decision-making'. |
| `decisions` | Is a budget confirmation a condition of opening a vacancy or of handing a selected hire over? | No: there is no budget confirmation (5 December 2026, Management domain map). The budget check is self-managed by the hiring team, a check and not an approval; the team weighs its result in the consensus to open the vacancy. The slot files were reworded and the edge 'hand-over requires budget' was dropped. The questions below about a budget confirmation are answered. Still using a budget confirmation, to be brought into line in the consolidation: Business Support's operating-budget-management (including its record-budget-confirmation operation), vacancy-definition, hiring-under-corporate-procedures and consensus-decision-making contracts; the Technical Team's hiring-within-corporate-procedures; the Management Team's team-hiring-within-procedures; their tool designs, error codes and glossary terms. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-management-1` | Membership & hiring (Business Support, Technical and Management Teams' Team Management) | mgmt:subdomain/talent-acquisition | The selected hire handed over for employment, and the hire approval or decline back; a context-map row exists for Product Teams only |
| `pt-management-1` | Candidates (external party); Candidate screening support; People-practice training & materials | Membership & hiring of the Business Support, Technical and Management Teams | Applications, screened candidates and training for a non-Product team's own hiring |
| `pt-management-1` | mgmt:subdomain/talent-acquisition (workforce planning) | Each team's Membership & hiring | Workforce planning as an input to a team's membership need |
| `pt-management-2` | A team's Membership & hiring subdomain | The same team's budget subdomain | The cost of a planned hire (Product Team: Membership & hiring to Team budget & P&L has no row for it) |
| `pt-management-2` | A non-Product team's Membership & hiring subdomain | mgmt:subdomain/talent-acquisition | The team's own vacancy, asked to be opened or made known |
| `pt-management-2` | A non-Product team's Membership & hiring subdomain | Candidate screening support (Business Support, People Enablement) | The role's requirements for screening of the team's own candidates |
| `pt-management-2` | Pricing, budgeting & expense advisory (Business Support) | The Technical, Management and Business Support Teams' own budget subdomains | Budget advice on the team's own budget (the row was confirmed for Product Teams only) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-management-1` | Which selection criteria are lawful, and what AI may do in comparing candidates (automated hiring decisions) | US federal, then the states involved (not listed); Canada federal and provinces | Regulator guidance and statute; the existing research note covers federal level only |
| `pt-management-2` | What makes up the cost of a planned hire to an employer beyond base pay (employer payroll taxes, mandatory contributions, benefits) | US federal and the states involved (not listed); Canada federal and provincial | Tax authority and labour regulator guidance |
| `pt-management-2` | What a vacancy notice may or must say, including any duty to state pay, and non-discrimination in job advertisements | US federal (EEOC) and the states involved (not listed); Canada by province | Regulator guidance and statute |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `pt-management-1` | Stage order: the Product Team and Business Support contracts hold 'budget capability requires consensus-decision-making' (the budget check starts from the consensus decision); the shape mgmt:journey/common-member-hiring has the budget check at stage 2 and the consensus at stage 3. Files: ontologies/product-team/knowledge-catalog/contracts/consensus-decision-making.md, ontologies/business-support/knowledge-catalog/contracts/consensus-decision-making.md, ontologies/management/domain-models/journey-map.md. Would change the shape's stages; put to the steward. |
| `pt-management-1` | Edge type: hiring-and-interviewing-training 'precedes' member selection (ontologies/product-team/knowledge-catalog/contracts/member-selection-and-hiring.md) versus 'parallel_with' (ontologies/business-support/knowledge-catalog/contracts/member-selection.md). Changes no stage, owner or outcome; park in the Business Support domain map. |
| `pt-management-1` | Budget confirmation as a precondition of the hand-over: present in the Business Support, Technical and Management contracts, absent from the Product Team's. Would change a specification outcome; put to the steward. |
| `pt-management-1` | Mode of selection: Product Team AI-assisted, Business Support human-only with a guarantee that no AI agent selects, ranks or rejects. A slot has no mode; changes no common outcome; park in the Management domain map. |
| `pt-management-2` | Order of the budget check and Role and pay frameworks: pt:catalog/contract/operating-budget-planning says the check precedes Role and pay frameworks; bss:catalog/contract/operating-budget-management says Role and pay frameworks precedes the check. Would change no stage; an edge direction only. Park in the Management domain map. |
| `pt-management-2` | Budget check and vacancy definition in Business Support: bss:catalog/contract/vacancy-definition says vacancy definition requires operating budget management; bss:catalog/contract/operating-budget-management says the two are parallel_with. The common vacancy contract reports requires (it matches the shape's stage order). Would change the shape's stages 2 and 3 if parallel is right. |
| `pt-management-2` | Stage of the budget check: Product Team stage 2 (before the consensus to open); Business Support stage 3 (after it). The shape has stage 2. Would change the journey's stages. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-management-1` | Equivalent error codes. mgmt.declined.consensus-not-reached = pt.declined.consensus-not-reached = bss.declined.own-consensus-not-reached. mgmt.declined.vote-or-tie-breaker = pt.declined.vote-or-tie-breaker = bss.declined.own-vote-or-tie-breaker. mgmt.declined.matter-within-delegated-authority = bss.declined.own-matter-within-delegated-authority. mgmt.not-permitted.matter-reserved-outside-team = pt.not-permitted.matter-reserved-outside-team = bss.not-permitted.own-matter-reserved-to-management. mgmt.undecided.personal-stake-in-decision = pt.undecided.personal-stake-in-decision = bss.undecided.own-personal-stake-in-decision. mgmt.undecided.persistent-deadlock-criteria = pt.undecided.persistent-deadlock-criteria = bss.undecided.own-persistent-deadlock-criteria. mgmt.not-ready.membership-need-not-put-to-team = bss.not-ready.staffing-need-not-put-to-team (pt.not-ready.membership-need-not-agreed is the Product Team's nearest). mgmt.not-ready.no-candidates-for-vacancy = bss.not-ready.own-no-candidates-for-vacancy. mgmt.not-ready.vacancy-not-opened = pt.not-ready.vacancy-not-opened = bss.not-ready.own-vacancy-not-opened. mgmt.declined.selection-not-by-consensus = bss.declined.own-selection-not-by-consensus. mgmt.not-ready.member-not-selected = mgmt.not-ready.own-member-not-selected (worded for the Management Team only) = bss.not-ready.own-member-not-selected = tech.not-ready.member-not-selected. mgmt.not-ready.membership-need-inputs-missing = bss.not-ready.staffing-need-inputs-missing. mgmt.undecided.membership-need-measure = bss.undecided.staffing-need-measure. mgmt.undecided.membership-need-and-workforce-planning = bss.undecided.staffing-need-and-workforce-planning. mgmt.undecided.hire-handover-message-not-agreed = bss.undecided.own-hire-handover-message. Reused as they are: mgmt.undecided.hire-outside-procedures-budget-or-rate (= pt.undecided.hire-outside-corporate-procedures, bss.undecided.own-hire-outside-corporate-procedures, tech.undecided.hire-outside-corporate-procedures), mgmt.undecided.hiring-procedures-not-defined, mgmt.not-found.role-not-published, mgmt.declined.published-condition-not-met, mgmt.withdrawn.selected-person-withdrew. Whether the teams' codes are retired in favour of the common ones is not decided. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | Not used by the common contract, because they belong to one team's version: mgmt.not-ready.team-budget-fit-not-confirmed / bss.not-ready.team-budget-not-confirmed / tech.not-ready.hire-budget-not-confirmed (budget condition), tech.not-ready.hand-over-not-approved, bss.not-ready.staffing-need-not-approved, bss.undecided.own-candidates-screened-by-team-member, mgmt.undecided.own-hire-c-level-role, mgmt.undecided.own-hire-conflict-of-interest. They stay with the fillers as recorded differences. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | pt:catalog/invariant/consensus-not-voting and pt:catalog/policy/team-selects-its-own-members are worded for a Product Team; the slots rely on them for every team. Whether one entry should state each rule for every team. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | The existing per-team entries, specifications and contracts of the fillers were not changed; reducing them to bindings and recorded differences is still to do. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | Common term: 'membership need' (Product Team) or 'staffing need' (Business Support, Technical). The slots use 'membership need', the shape's stage name. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | What counts as consensus, who must take part, time limits, delegation of a hiring decision to one member, who interviews, who tells unsuccessful candidates, when a person counts as a member of the team. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | The Technical and Management Teams' fillers of Need identification, Consensus decision-making and Member selection have no catalog entries; their versions could not be compared. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | Role questions: who holds each team's membership, consensus and budget roles. | ontologies/management/domain-models/domain-map.md |
| `pt-management-2` | Equivalent codes, budget slot: mgmt.not-ready.membership-need-not-agreed = pt.not-ready.membership-need-not-agreed (bss.not-ready.own-vacancy-not-agreed differs: consensus to open); mgmt.not-ready.hire-cost-not-supplied = pt.not-ready.hire-cost-not-supplied = bss.not-ready.own-vacancy-cost-not-supplied; mgmt.not-ready.operating-budget-missing = pt.not-ready.operating-budget-missing = bss.not-ready.own-operating-budget-missing; mgmt.undecided.corporate-budget-procedures-not-defined = pt.undecided.hire-budget-procedures-undefined = bss.undecided.corporate-budget-procedures-not-defined; mgmt.undecided.hire-not-fitting-no-alternative = pt.undecided.hire-not-fitting-no-alternative, near bss.undecided.own-vacancy-not-fitting-budget. No common equivalent written for bss.undecided.budget-confirmation-meaning (the confirmation is open) or bss.declined.own-consensus-not-reached (belongs to the consensus slot). | ontologies/management/domain-models/domain-map.md |
| `pt-management-2` | Equivalent codes, vacancy slot: mgmt.not-ready.vacancy-opening-not-agreed = bss.not-ready.vacancy-opening-not-agreed; mgmt.not-ready.membership-need-not-identified = bss.not-ready.staffing-need-not-identified; mgmt.not-ready.role-description-not-approved = bss.not-ready.role-description-not-approved; mgmt.declined.role-description-not-accepted = bss.declined.role-description-not-accepted; no common code for bss.not-ready.vacancy-budget-not-confirmed (there is no budget confirmation, decision of 5 December 2026); mgmt.undecided.vacancy-outside-corporate-procedures = bss.undecided.own-hire-outside-corporate-procedures (near mgmt.undecided.hire-outside-procedures-budget-or-rate, which concerns a selected hire); mgmt.undecided.vacancy-opening-step = bss.undecided.own-vacancy-opening-step; mgmt.not-ready.vacancy-not-opened = bss.not-ready.own-vacancy-not-opened; mgmt.undecided.vacancy-withdrawn-or-changed = bss.undecided.own-vacancy-withdrawn-or-changed. Reused as they are: mgmt.not-found.role-not-published, mgmt.undecided.hiring-procedures-not-defined (add the vacancy slot's contract to their 'Raised by'). | ontologies/management/domain-models/domain-map.md |
| `pt-management-2` | The error for no consensus on a budget change is left Open in the budget slot's contract: the code belongs to the contract of mgmt:capability/common-consensus-decision-making, written by another run. | ontologies/management/domain-models/domain-map.md |
| `pt-management-2` | How a planned hire is costed and where the figures come from; needs agreement from mgmt-human-resources and mgmt-finance-investor-relations. | ontologies/management/domain-models/domain-map.md |
| `pt-management-2` | The budget period, and whether the check must use the agreed budget for the current period. | ontologies/management/domain-models/domain-map.md |
| `pt-management-2` | The Technical and Management fillers of the budget slot have no entry, specification or contract, so their differences from the common version are unknown. | ontologies/technical/domain-models/domain-map.md |
| `pt-management-2` | The consensus invariant (pt:catalog/invariant/consensus-not-voting) is worded for a Product Team; both slots cite it 'as extended'. A common wording or a Management-catalog rule is not written. | ontologies/management/domain-models/domain-map.md |
| `pt-management-2` | The approval of the role description rests on the Business Support filler's candidate mode; a slot has no mode. Whether approval is one role's or the team's is open. | ontologies/business-support/domain-models/domain-map.md |
| `pt-management-2` | Role questions: who holds the team's budget role and membership role in each team. | ontologies/management/domain-models/domain-map.md |
| `pt-management-2` | Guarantee 6 of the budget slot's contract (nothing promised about corporate procedures) has no scenario. | ontologies/management/domain-models/domain-map.md |
| `pt-management-pass2` | The graph edge 'common-hiring-within-corporate-procedures requires common-vacancy-definition' is not in the 'Related capabilities' table of the slot's contract. | ontologies/management/domain-models/domain-map.md |
| `pt-management-pass2` | Every proposed difference carries the same placeholder reason; a 'slot-unfilled' item has no 'decision' field, so an intended gap cannot be told apart from a missing filler. | ontologies/technical/domain-models/domain-map.md |
| `pt-management-pass2` | Differences between the teams' versions of one slot (budget confirmation, approval of a drafted need) are in catalog text only, not in the journeys' props.deviations. | ontologies/management/domain-models/domain-map.md |
| `pt-management-pass2` | The Product Team's member-selection-and-hiring fills two slots (selection and hand-over); whether it is split is not recorded. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-pass2` | For the Management Team's own hire both sides of the hand-over (team and Talent acquisition) are in one team; the common contract does not say how the separation holds. | ontologies/management/domain-models/domain-map.md |
| `pt-management-pass2` | Coaching and escalation after a failed consensus are not slots or shared capabilities of the shape; no edge leads from the consensus slot to them. | ontologies/management/domain-models/domain-map.md |
| `pt-management-pass2` | The kinds 'conformance', 'accountability' and 'tooling' are used for three questions; the earlier questions use dependency, impact, placement, exception and hand-over only. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
