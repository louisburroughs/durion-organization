---
id: pt:catalog/contract/member-selection-and-hiring
status: accepted
steward: pt:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/member-selection-and-hiring
graph_nodes: [pt:capability/member-selection-and-hiring]
sources:
  - pt:catalog/capability/member-selection-and-hiring
  - pt:catalog/specification/member-selection-and-hiring
  - pt:catalog/policy/team-selects-its-own-members
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/policy/hire-approval-on-published-conditions
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-078)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-124)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-052, Q-104, Q-112, Q-113)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-104)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-02, C-06, C-32)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-041)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-054)
  - bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners
---

# Member selection and hiring: capability contract

Promises the team that the choice of its new member is its own, made by consensus, and promises the Management Team that a hire is handed over for employment only when the team has selected that person. It sits in **Membership & hiring** (Product Team, Management domain) and is used at stages 6 (the selection) and 7 (the hand-over) of `pt:journey/member-hiring`. It fills two slots and follows their contracts: Member selection (common) (`mgmt:catalog/contract/common-member-selection`) and Hiring within corporate procedures (common) (`mgmt:catalog/contract/common-hiring-within-corporate-procedures`). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's consensus decision on the candidates | The selected person's identity, or that the matter is undecided | Consensus decisions & escalation | yes; held in Membership & hiring | always |
| The open vacancy | A vacancy the team agreed by consensus to open, opened within corporate hiring procedures, for a published role | Membership & hiring (`pt:capability/vacancy-definition`); the procedures and the published role are kept in Talent acquisition, Management Team (context map, "hiring procedures & conditions ⇄ hires") | no | always |
| Candidates | Applications and what interviews show | Candidates, an external party, through an anti-corruption layer (context map, "applications, interviews") | yes; held in Membership & hiring, the team's own records | always |
| Screened candidates | The result of preliminary screening | Candidate screening support, Business Support Team (context map, "screened candidates") | yes; held in Candidate screening support, and by the team once handed back | when the team asked for screening |
| Hiring and interviewing training and materials | How to hire and interview | People Enablement, Business Support Team (context map, "people-practice training") | no | when the team asked for it |
| Fitting recruiting partners | Business Support's hand-back of the fitting recruiting partners, the sourcing advice, and both check results (vendor and privacy), each passed, not passed or not yet done; no assessment detail. *Proposed:* Event `bss:event/recruiting-partner-search/partner-recommendation-approved` (a Proposal id, pt4-041), on `bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners` | Recruiting partner sourcing, Business Support Team (bss3-025 row; fourth open register, pt4-041) | *Proposed:* no (flag not yet reviewed by Data Management & Security) | when the team asked for recruiting-partner sourcing |
| Agreed terms and signed partner contract | One notice once a contract with a chosen partner is signed: a summary of the agreed terms and the contract record's reference, not the contract text (business documents). Event `bss:event/recruiting-partner-engagement-support/partner-contract-signed` (fifth open register, bss5-054) | Recruiting partner sourcing, Business Support Team (bss3-025 row, widened) | no; partners are businesses; for a sole trader, the trading name only (bss4-054) | when the team asked for engagement help and a contract is signed |
| The outcome at intake | That the selected hire was approved at intake, declined at intake on a published condition of employment, or that the selected person withdrew (the fact only, no reason) | Talent acquisition, Management Team (context map, "hiring procedures & conditions ⇄ hires", two-way; `mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires`); events `hire-approved`, `hire-declined-on-condition`, `selected-person-withdrew` (Q-104; C-06). Q-104's new row carries the same outcomes to the Business Support Team's Membership & hiring | yes; held in Membership & hiring | when it happens (steward survey, Management 2) |
| The employee handed back | That the selected person has been taken on: the employee handed back to the team on the first day, after eligibility is verified (Human Resources 6) | Talent acquisition, Management Team (context map, "The hire handed over on the first day, from Talent acquisition") | yes | when it happens; it ends the hiring (Q-113) |

The earlier input "The agreed need for a new member" was removed by the decision of 5 December 2026 (Management domain map, Decisions from review): the need is not agreed by a consensus decision of its own. No budget result and no budget confirmation is an input: the budget check is the team's own check at stage 2, before the vacancy is opened (same day's decision).

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The selected hire, handed over for employment | The selected person's identity and the vacancy (published role) the person was selected for. *Proposed:* What else is handed over is Open | Talent acquisition, Management Team (New-hire intake) | yes; held in Membership & hiring until hand-over, then in Human Resources |
| No selection | That nobody was selected | The team | no |
| Notice of the hand-over | That the selected person has been handed over, which triggers the direct transfer of that person's applicant record to Human Resources | Candidate screening support, Business Support Team (a new context-map link, steward survey, Management 3) | yes (the person's identity only; the applicant record itself never passes through the team) |
| A request for screening | That the team asks for preliminary screening for an open vacancy; screening starts only on it | Candidate screening support, Business Support Team (context map, "screened candidates", two-way); event `screening-requested` (Q-112) | no |
| A request for training | That the team asks for hiring and interviewing training | People-practice training & materials, Business Support Team (context map, "people-practice training ..."); event `training-requested` (Q-112) | no |
| The end of the hiring | That the hiring for a vacancy has ended (the selected person taken on, or the vacancy withdrawn), naming the vacancy only | Candidate screening support, Business Support Team; event `hiring-ended` (Q-113; C-06) | no |
| A request for a recruiting-partner search | That the team wants outside help to fill a hiring need, and what it needs filled; no search starts without it | Recruiting partner sourcing, Business Support Team (bss3-025 row); event `pt:event/member-selection-and-hiring/partner-search-requested` (fifth open register, bss5-054) | no |
| A request for help engaging a partner | That the team has chosen a partner (a business, not a person) by consensus and wants help engaging it | Recruiting partner sourcing, Business Support Team (bss3-025 row); event `pt:event/member-selection-and-hiring/partner-engagement-help-requested` (fifth open register, bss5-054) | no |

The hand-over carries no applicant record (steward survey, Management 3, 7 December 2026). Nothing is sent to Talent acquisition when the vacancy opens.

## Preconditions

1. Removed by the decision of 5 December 2026 (the need is not agreed by a consensus decision of its own; the only consensus before the selection is the one to open the vacancy, which is in precondition 2). The number is kept so that references still hold.
2. A vacancy the team agreed by consensus to open has been opened within corporate hiring procedures, for a published role (specification, Background; made true by `pt:capability/consensus-decision-making`, `pt:capability/vacancy-definition` and `mgmt:capability/hiring-procedures`).
3. The team has interviewed the candidates (specification, scenarios 1 and 3).
4. Preliminary screening is not a precondition: it happens only at the team's request (`bss:catalog/policy/screening-is-advisory`).

There is no budget condition on the selection or on the hand-over: the budget check is the team's own check at stage 2, and nobody confirms or approves the budget for a hire (decision of 5 December 2026, Management domain map, Decisions from review).

## Guarantees

1. The candidate the team reaches consensus on is the team's selection, and the selected hire is handed over to the Management Team for employment (scenario "The team selects its new member").
2. The selection is the team's decision; a screening result never decides it (scenario "The hiring decision stays with the team after preliminary screening").
3. Without consensus no candidate is selected and no hire is handed over (scenario "Nobody is selected without consensus"). Where the failed consensus then goes is promised by Consensus decision-making, guarantee 8, not here: Business Support's consensus facilitation first, then escalation to the Management Team (scenario "A selection the team cannot reach by consensus goes to consensus facilitation first, then to the Management Team"). The outcome of that route is not the team's selection: it only returns the matter to the team as input, and nobody is handed over for employment until the team itself reaches consensus on a candidate (scenario "The outcome of an escalation is not the team's selection"; decisions of 5 December 2026, Management domain map, Decisions from review).
4. Selection never employs the person: the employment agreement is handled in the Management Team, and the person is a member of the team once employed by Durion (scenario "Selection by the team does not itself employ the person").
5. After hand-over, the Management Team approves the hire against specific published conditions of employment only and does not otherwise substitute its judgment for the team's (domain map, Decisions from review; policy `team-selects-its-own-members`, point 4). This is promised to the team by intake, not by this capability; the scenarios are in the Management Team's New-hire intake specification.
6. The selection is always the team's collective decision and is never delegated to one member (scenario "The selection is never delegated to one member"; steward survey, Management 1).
7. Any reference check is part of the team's selection; no Business Support role takes part in the selection (scenario "A reference check is part of the team's selection"; steward survey, Management 4).
8. A hire declined at intake on a published condition, or a selected person's withdrawal, returns the hiring to the selection among the remaining candidates, and to sourcing if none is left (scenario "A hire declined at intake or withdrawn returns to the selection"; steward survey, Management 2).
9. The hand-over carries no applicant record; it triggers the direct transfer of the selected person's applicant record from Candidate screening support to Human Resources, received by Talent acquisition (`mgmt:subdomain/talent-acquisition`, through `mgmt:capability/new-hire-intake`; open register, mgmt-078) (scenario "The hand-over triggers the transfer of the applicant record"; steward survey, Management 3).
10. Preliminary screening and hiring training start only on the team's own request, which the team sends as its own message; neither is ever a condition of the selection or the hand-over (scenario "Screening starts only on the team's request"; Q-112; People Enablement 1; `bss:catalog/policy/screening-is-advisory`).
11. Candidate screening support is told that a hiring has ended, naming the vacancy only and no personal data about any candidate, when the selected person has been taken on (the employee handed back), the vacancy is withdrawn, or the hiring is given up with nobody selected once the team's consensus to end it is in its decision record; the message carries the reason; never at the hand-over and never on an approval at intake alone (scenario "Candidate screening support is told only that the hiring has ended"; Q-113; The Board's answer C-06; bss3-027, third open register).
12. An approval at intake, a decline or a withdrawal handed back by Talent acquisition is recorded in Membership & hiring; an approval does not end the hiring, and a decline or a withdrawal returns it to the selection as guarantee 8 states (Q-104; The Board's answer C-06). No scenario beyond guarantee 8's.
13. The fitting recruiting partners Business Support hands back are read for the team's consensus on whether to use a partner and which; reading them decides nothing, and a chosen partner is bought through Outside service contracting in Purchasing & outside services, under P-31 and P-11 (fourth open register, pt4-041, with `pt-finance`'s condition). No scenario.
14. A recruiting-partner search and help engaging a partner start only on the team's own request, sent as its own message; neither is a condition of hiring. The agreed terms and signed partner contract come back as one notice with business documents only and no personal data (fifth open register, bss5-054); *Proposed:* the team reads them and is bound by the terms it agreed. No scenario.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No vacancy has been opened within corporate hiring procedures | `pt.not-ready.vacancy-not-opened` | No selection is made and nobody is handed over | Have the vacancy agreed, defined and opened (stage 3 of the journey: the team's consensus to open, on a budget result of "fits"; `pt:capability/vacancy-definition`; Hiring procedures, Management Team) |
| The team does not reach consensus on any candidate | `pt.declined.consensus-not-reached` | No candidate is selected; no hire is handed over (guarantee 3) | Decided 5 December 2026 (Management domain map, Decisions from review): the matter goes first to Business Support's consensus facilitation, then, if still unresolved, by escalation to the Management Team. The outcome only returns the matter to the team: it is input, not the team's selection, and the team must then reach consensus on a candidate itself before anyone is handed over. See the Consensus decision-making contract, guarantee 8. A Coaching & Advice member outside the debate facilitates (K-01); if the team still has no consensus after the matter has returned, nobody is handed over and the team may withdraw the need, or give the hiring up with nobody selected (K-04; bss3-027) |
| A hand-over is asked for and the team has not selected a candidate by consensus (including on the outcome of consensus facilitation or of an escalation alone) | `pt.not-ready.member-not-selected` | Nobody is handed over (guarantee 3) | Take the selection to the team's consensus decision; an escalation's outcome is input to the team, not a selection (decision of 5 December 2026) |
| The selected hire is declined at intake on a published condition of employment | `mgmt.declined.published-condition-not-met` (the Management Team's code) | Nobody is employed from this hand-over (guarantee 8) | Return to the selection among the remaining candidates; if none is left, return to sourcing (steward survey, Management 2) |
| The selected person withdraws | `mgmt.withdrawn.selected-person-withdrew` (the Management Team's code) | Nobody is employed from this hand-over (guarantee 8) | As for a decline at intake |

The earlier first row (the team has not agreed by consensus that it needs a new member) was removed by the decision of 5 December 2026, and its error code is withdrawn from the error vocabulary. The earlier row "the hire does not fit corporate personnel and budget procedures" (`pt.undecided.hire-outside-corporate-procedures`) was removed by the steward survey decision Management 2 (7 December 2026): corporate procedures bind at intake only once published as conditions, so such a hire is declined at intake on a published condition (row above).

## Rules enforced

- `pt:catalog/policy/team-selects-its-own-members`: guarantees 1, 2, 4 and 5.
- `pt:catalog/invariant/consensus-not-voting`: guarantee 3 and the second and third error rows.
- Guarantee 3 (where a failed consensus goes, and what the outcome yields), precondition 2 (the consensus to open) and the absence of a budget condition rest on the decisions of 5 December 2026 (Management domain map, Decisions from review); no policy or invariant in a catalog states them yet.
- `mgmt:catalog/policy/hiring-within-corporate-procedures` and `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 2.
- Guarantees 6 to 9 rest on the steward survey decisions Management 1 to 4 (7 December 2026); no policy states them yet.
- `mgmt:catalog/policy/hire-approval-on-published-conditions`: guarantee 5.
- `bss:catalog/policy/screening-is-advisory`: precondition 4 and guarantee 2.
- `mgmt:catalog/invariant/only-management-ends-employment`: the limit of the delegation; guarantee 4.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/member-selection-and-hiring` | requires | `pt:capability/consensus-decision-making` | Guarantee 1: the selection is that capability's stage 6 decision; and precondition 2: the vacancy was opened on its stage 3 decision. The need is not a consensus decision (decision of 5 December 2026) |
| `pt:capability/member-selection-and-hiring` | requires | `pt:capability/vacancy-definition` | Precondition 2: the vacancy the candidates are for (as in the common contract). Now in the graph, and that capability has no catalog entry |
| `pt:capability/member-selection-and-hiring` | requires | `mgmt:capability/hiring-procedures` | Precondition 2: the vacancy is opened within the procedures kept there |
| `bss:capability/preliminary-candidate-screening` | precedes | `pt:capability/member-selection-and-hiring` | Stage 5 before stage 6; not required (precondition 4) |
| `bss:capability/hiring-and-interviewing-training` | precedes | `pt:capability/member-selection-and-hiring` | Delivered when the team is about to interview (its specification, scenario 1); offered, not a condition |
| `mgmt:capability/new-hire-intake` | requires | `pt:capability/member-selection-and-hiring` | Intake starts when the team passes on the person it has selected |
| `pt:capability/member-selection-and-hiring` | triggers | `bss:capability/applicant-record-keeping` | Guarantee 9: the hand-over triggers the direct transfer of the selected person's applicant record to Human Resources (steward survey, Management 3). Now in the graph |
| *Proposed.* `pt:capability/member-selection-and-hiring` | precedes | `bss:capability/non-hire-record-disposal` | Stage 8 follows; disposal starts when the team's hiring has ended, told by `record-hiring-ended` (guarantee 11; Q-113). Not `triggers`: a hiring that ends with nobody selected and the vacancy given up has no end event yet (open question 8) |

## Links

- Capability entry: [`../capabilities/member-selection-and-hiring.md`](../capabilities/member-selection-and-hiring.md)
- Specification: [`../specifications/member-selection-and-hiring.feature`](../specifications/member-selection-and-hiring.feature)
- Rules: [`../policies/team-selects-its-own-members.md`](../policies/team-selects-its-own-members.md), [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`hire-approval-on-published-conditions`](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md), [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md), [`screening-is-advisory`](../../../business-support/knowledge-catalog/policies/screening-is-advisory.md)
- Decisions: Product Team domain map, Decisions from review, "Can the Management Team decline to employ a person the team has selected?" (4 December 2026); "What the team decides, and what is reserved". Management domain map, Decisions from review, 5 December 2026 (the need is not agreed by consensus before the budget check; there is no budget confirmation; where a failed consensus on a hiring decision goes; the outcome of consensus facilitation and escalation only returns the matter to the team).
- Common versions: [`common-member-selection`](../../../management/knowledge-catalog/contracts/common-member-selection.md), [`common-hiring-within-corporate-procedures`](../../../management/knowledge-catalog/contracts/common-hiring-within-corporate-procedures.md) (the two slots this capability fills).
- Cross-domain contracts it relies on (written by the owning teams): `mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires`, `bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates`, `bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training`, `bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners`. Capability contracts on the other sides: `mgmt:catalog/contract/new-hire-intake`, `bss:catalog/contract/preliminary-candidate-screening`, `bss:catalog/contract/hiring-and-interviewing-training`.

## Open questions

1. What the team hands over at intake beyond the selected person's identity and the vacancy: no agreed message exists (New-hire intake entry, open question 4). To be checked against `mgmt:catalog/contract/new-hire-intake`.
2. Whether "hiring" here covers more than the selection and the hand-over. *Decided (4 December 2026):* the Management Team makes the offer, in Talent acquisition, on the team's selection (Product Team domain map, Decisions from review; `mgmt:capability/offer-of-employment`, candidate).
3. Settled; no longer open: a hire declined at intake on a published condition, or a selected person who withdraws, returns the hiring to the selection, then to sourcing if no candidate is left (guarantee 8; steward survey, Management 2).
4. Settled for this contract: corporate personnel and budget procedures bind at intake only once published as conditions (steward survey, Management 2). Their content was set by The Board on 10 December 2026 (third open register, draft): the procedures say only what is decided: a team checks a hire against its own agreed operating budget, counting full cost (published base pay, employer taxes and benefits) for the rest of the budget period; there is no corporate approval; if it does not fit, the vacancy is not opened (P-19, bss3-067). The Product Team's hiring and transfer procedure is one short procedure following the decided hiring stages, with a transfer annex (P-48, pt3-053; see `technical-team-member-selection`). Both rest on research that is US federal only; state and provincial law on selection criteria is not checked.
5. Who interviews, what record of interviews the team keeps and for how long; and who tells unsuccessful candidates the outcome.
6. What AI may do in comparing candidates, and which selection criteria are lawful: no rule is in a catalog. US federal law first, then the states involved, which are not yet listed; Canada differs by province.
7. Whether the team's own records of candidates it did not hire are handed to Business Support or disposed of by the team (the disposal specification covers both holders; which records sit where is not recorded). Settled in part (Q-113, 10 December 2026): the end of the hiring is told to Candidate screening support (guarantee 11).
8. Settled; no longer open: where a failed consensus on a candidate goes, and what the outcome yields. Business Support's consensus facilitation first, then escalation to the Management Team; the outcome only returns the matter to the team, as input, and nobody is handed over for employment on the outcome of an escalation alone (guarantee 3; decisions of 5 December 2026, Management domain map, Decisions from review; Consensus decision-making contract, guarantee 8). Settled (bss3-027, third open register, from pt3-036 option B): a hiring the team gives up with nobody selected ends with the existing event `pt:event/member-selection-and-hiring/hiring-ended`, carrying the reason "given up with nobody selected", sent only once the team's consensus to end the hiring is in its decision record; non-hire record retention starts when that event arrives, whatever the reason (the period is P-18, Business Support's).
9. Superseded (The Board, E-0 to E-3, 10 December 2026, third open register `REVISIT.md`): the earlier settlement that a team still unable to agree on a candidate after the return sends the matter to the board through Governance (tech-066; second-register confirmation 6; Q-086, Q-087; C-02, C-06 item 2) no longer holds. A team never sends a matter to the board of directors. The Management Team's decision on an escalated hiring decision is input (E-2): the team must still reach consensus on the candidate itself and nobody is handed over on it alone (guarantee 3). Settled (K-04): if the team still cannot reach consensus after that input, nobody is handed over and the team may withdraw the need.
10. Settled; no longer open: no budget confirmation is a condition of the selection or of the hand-over (decision of 5 December 2026, Management domain map, Decisions from review).
11. Settled; no longer open (The Board's answer C-32, 10 December 2026, kept by E-2 of the third open register, which moves it from the board's answer to the Management Team's decision): on a hiring decision the Management Team's decision on an escalation is input, not a decision for the team; the team must still reach consensus itself, `record-team-selection` records only the team's own consensus, and nobody is handed over for employment on that input alone. On a decision that belongs to the team, the Management Team's decision binds the team once the team and facilitation have both failed (E-2, K-03). The Board's words for C-32: "For hiring decisions, I don't want the board to force a team member on the team whom some team members do not want. They must reach consensus." (pt3-009: the member-selection scenarios already say the team's own consensus is recorded; see the notes file.)
