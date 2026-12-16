---
id: mgmt:catalog/contract/offer-of-employment
status: accepted
steward: mgmt:role/people-and-pay-framework-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/offer-of-employment
graph_nodes: [mgmt:capability/offer-of-employment]
sources:
  - mgmt:catalog/capability/offer-of-employment
  - mgmt:catalog/specification/offer-of-employment
  - mgmt:catalog/policy/hire-approval-on-published-conditions
  - mgmt:catalog/policy/published-roles-and-base-pay
  - pt:catalog/policy/team-selects-its-own-members
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - mgmt:rag/research-note-background-checks
  - mgmt:rag/research-note-employment-eligibility
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-094)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-095)
---

# Offer of employment: capability contract

Promises the person a team has selected one offer from the corporation as employer, carrying the published role, its base pay and the published conditions of employment, and promises intake the fact that the offer is accepted. The capability is accepted (approval round 3); that the Management Team makes the offer is a recorded decision. It never weighs or reopens the team's choice.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The selected hire | The selected person's identity, and that a team has handed the person over | New-hire intake (Talent acquisition); held in Talent acquisition | yes | always |
| The published role and its base pay rate | Published role; published pay rate | Role and pay frameworks (Talent acquisition) | no | always |
| The published conditions of employment | Each condition the hire will be tested against | Conditions of employment publication (Talent acquisition) | no | always. *Proposed:* Open: whether an offer can be made while none is published |
| *Proposed.* Approval to make the offer for the corporation | Open: which role may bind the corporation with an offer; the signing-authority list sits with Governance | Open | no | always |
| The person's answer | That the person accepts or declines | The selected person (external party "Recruiters & candidates", through an anti-corruption layer) | yes | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The offer of employment | Offer of employment (Management glossary): the published role, its base pay and the published conditions | The selected person | yes |
| That the offer is accepted | A fact about the hire; the offer and the answer stay in Talent acquisition | New-hire intake (Talent acquisition); from there employment eligibility verification (Employment & separation, candidate placement) | yes |
| That the offer is declined | A fact about the hire | New-hire intake (Talent acquisition), which tells the handing-over team only that the person withdrew (Board answer C-06; new-hire intake contract, guarantee 12) | yes |

## Preconditions

1. A team has selected the person by consensus and handed the person over, and intake has received the selected hire (`mgmt:capability/new-hire-intake`; "No offer is made without a team's selection").
2. The person was selected for a published role with a published rate (`mgmt:capability/role-and-pay-frameworks`).
3. The conditions the offer states are published (`mgmt:capability/conditions-of-employment-publication`).

## Guarantees

1. The offer comes from the corporation as employer, on the team's selection; the team does not make it ("The offer is made by the Management Team on the team's selection"; decision of 4 December 2026).
2. The offer carries the published role, its published base pay rate and the published conditions of employment, and no other condition ("The offer carries the published role, base pay and conditions of employment").
3. The choice of person remains the team's; no offer is made to another candidate in the selected person's place ("The offer does not reopen the team's choice").
4. No offer is made to a person no team has selected and handed over ("No offer is made without a team's selection").
5. When the person accepts, intake is told, and employment eligibility may be verified from then on ("The acceptance of the offer is reported to intake"; decision "When is employment eligibility verified ...?").
6. *Order decided (open register mgmt-094; conditional offer first, then eligibility verification and the background check, hire approval, the employment agreement, hand-over on the first day). If eligibility is not verified, the conditional offer lapses by its own condition, no agreement is prepared and nothing is handed to the team (mgmt-095):* an accepted offer does not replace the approval or the agreement. Where a published condition is then not met, the hire is declined on that condition and the offer does not lead to an employment agreement ("The offer is conditional on the published conditions of employment"; "An accepted offer does not replace the approval or the agreement").
7. An offer and its answer are never recorded in this repository (entry, "Rules it depends on").

## Error behaviour

All codes are in [`errors.md`](errors.md); those first proposed for this contract are drafts like the rest.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No team has handed over a selection for the person | `mgmt.not-ready.no-team-selection` | No offer is made (guarantee 4) | Waits for a team's hand-over at intake |
| The role the person was selected for is not published | `mgmt.not-found.role-not-published` | No offer is made: there is no rate to carry | See the role and pay frameworks contract |
| *Proposed.* No condition of employment is published | `mgmt.undecided.conditions-not-defined` | Open: whether an offer can be made | Stops and raises the open question |
| *Proposed.* Nobody is named to make the offer for the corporation | `mgmt.undecided.offer-authority-not-named` | No offer is made | Stops and raises the open question with Governance |
| The selected person declines the offer | `mgmt.withdrawn.selected-person-withdrew` | No check is started on the offer and no agreement is prepared; intake tells the handing-over team only that the person withdrew (new-hire intake contract, guarantee 12) | The handing-over team decides in its own Membership & hiring whether to reopen selection or close the vacancy (Board answer C-06) |
| *Proposed.* The selected person asks for terms other than the published ones | `mgmt.undecided.offer-terms-outside-published` | The offer still carries the published role, rate and conditions (guarantee 2). Open: what happens to the hire | Stops and raises the open question |
| *Proposed.* The selected person does not answer, or the team withdraws its selection after the offer is made | `mgmt.undecided.offer-unanswered-or-selection-withdrawn` | Open | Stops and raises the open question |
| A published condition is not met after the offer is accepted | `mgmt.declined.published-condition-not-met` (raised by intake) | The hire is declined on that condition; no employment agreement is prepared. Open: what the law requires before and after the decline (US federal evidence in `mgmt:rag/research-note-background-checks`, findings 4 and 5; the states are not listed) | See the intake contract |

## Rules enforced

- `mgmt:catalog/policy/hire-approval-on-published-conditions` (points 2, 3, 6 and 7): guarantees 1 to 3 and 6.
- `mgmt:catalog/policy/published-roles-and-base-pay` (point 6): precondition 2 and guarantee 2.
- `pt:catalog/policy/team-selects-its-own-members`: guarantees 3 and 4.
- "Personal data stays inside this domain" (Management domain map; no catalog entry): the shape of the outputs and guarantee 7.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Offer of employment | requires | Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | The offer carries the published role and rate (decision) |
| Offer of employment | requires | Conditions of employment publication (`mgmt:capability/conditions-of-employment-publication`) | The offer carries the published conditions (decision) |
| Offer of employment | precedes | Pre-employment background check (`mgmt:capability/pre-employment-background-check`) | The check runs once the conditional offer is accepted (open register FINAL-SET mgmt-094, conditional offer first) |
| Offer of employment | precedes | Employment agreements (`mgmt:capability/employment-agreements`) | The offer is made before the agreement (conditional offer first, mgmt-094); the agreement still requires the approval |

New-hire intake `triggers` this capability (receipt of the selected hire starts the offer); that edge is in the intake contract. Employment eligibility verification `requires` this capability (it starts only after the offer is accepted, by decision); that edge is in its contract.

## Links

- Capability entry: [`../capabilities/offer-of-employment.md`](../capabilities/offer-of-employment.md)
- Specification: [`../specifications/offer-of-employment.feature`](../specifications/offer-of-employment.feature)
- Rules: [`../policies/hire-approval-on-published-conditions.md`](../policies/hire-approval-on-published-conditions.md), [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md)
- Decisions: Management domain map, Decisions from review (4 December 2026), "Who makes the offer to the person a team has selected: the team or the Management Team?"; also "When is employment eligibility verified ...?" and "Do the checks and the approval of a hire come before or after the employment agreement?". Product Team domain map, the matching row.
- Cross-domain contracts it relies on: [`talent-acquisition-to-membership-hiring-procedures-and-hires`](talent-acquisition-to-membership-hiring-procedures-and-hires.md). The link to the selected person is the context-map row "Recruiters & candidates | Talent acquisition | Sourcing, interviews, offers"; no contract is written for it.

## Open questions

1. Settled (open register mgmt-094): the offer is conditional and comes first (entry, "Order"). The edges `offer-of-employment` `precedes` `mgmt:capability/pre-employment-background-check` and `employment-eligibility-verification` `requires` the offer hold (graph change listed in the apply notes of 9 December 2026).
2. Whether an accepted conditional offer is, in law, an agreement that would have to be undone when a condition is not met (entry, open question 2). Depends on the US state or Canadian province; not in the RAG. A point for the steward.
3. Which role may make an offer that binds the corporation is a role question (Management domain map, open question 7; Governance keeps the list of who may bind the corporation).
4. What the offer states beyond the published role, base pay and conditions, and how long it stays open (entry, open question 5).
5. What the team is told about the offer and its acceptance (entry, open question 6); for a decline, only that the person withdrew (Board answer C-06). No row of the cross-domain contract carries it.
