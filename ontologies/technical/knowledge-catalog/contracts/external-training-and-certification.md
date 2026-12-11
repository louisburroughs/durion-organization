---
id: tech:catalog/contract/external-training-and-certification
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/external-training-and-certification
graph_nodes: [tech:capability/external-training-and-certification]
sources:
  - tech:catalog/capability/external-training-and-certification
  - tech:catalog/specification/external-training-and-certification
  - tech:catalog/contract/development-planning
  - tech:catalog/capability/experiment-based-learning
  - tech:catalog/capability/learning-effectiveness-review
  - bss:catalog/capability/external-training-programme-sourcing
  - bss:catalog/capability/vendor-selection-guidance
  - mgmt:catalog/capability/team-purchase-payment
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - tech:catalog/capability/budget-tracking
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-061)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-82)
---

# External training and certification: capability contract

Promises a member of the Technical Team, and the Mentor who develops the member, that a course or certification from a training provider is arranged only for a skill in the member's agreed development plan that mentoring and experiments do not cover, takes effect only once the Mentor approves it and, if paid, only once its cost has been checked against a line of the team's agreed budget, is recorded in the Technical Team's own record, and leads to the member applying the skill in experiments, without changing the member's employment, role or base pay. The capability is a proposal in the graph.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The development plan | The member's agreed development plan | Mentoring & skill growth (passed on from Development planning, its guarantee 3) | yes | always |
| The uncovered skill | A skill in the plan that mentoring and experiments do not cover | Mentor or Capability assessor (roles) | yes | always |
| Programmes Business Support already offers | Which outside programmes Business Support has adopted. Open: whether they are offered to the Technical Team (entry, open question 10) | People-practice training & materials (Business Support) | no | open |
| Vendor selection guidance | Criteria and steps for choosing a provider | Vendor management advice (Business Support). Open: whether it serves the Technical Team (entry, open question 10) | no | open |
| Courses and certifications on offer | What training providers offer for the skill | Training providers (external party, through an anti-corruption layer) | no | always |
| The Mentor's approval | That a person holding the Mentor role approves the proposed arrangement. It does not commit the spend: a paid arrangement is checked against the team's agreed budget (Talent Development 8) | Mentor (role) | yes | to approve |
| The budget check | Whether the cost of a paid arrangement falls within a line of the team's agreed budget. A check, not an approval: within an agreed line no new decision is needed; a change to the budget goes to the team's consensus (Talent Development 8) | Team budget & profit-share allocation (Budget tracking, `tech:capability/budget-tracking`). No context-map row carries it yet | no | for a paid arrangement |
| Evidence of completion | That the member completed the course or obtained the certification | Training providers (external party) or the member | yes | to note completion |
| Whose arrangement is asked for | Which member the arrangement is read for | Whoever reads it; held in Mentoring & skill growth | yes | when read |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A proposed training arrangement | One course or certification, from one training provider, for the member's uncovered skill, awaiting approval (*Proposed:* name) | Mentor (role); held in Mentoring & skill growth | yes |
| The approved training arrangement | The arrangement as the Mentor approved it, its cost checked against the team's agreed budget | Mentoring & skill growth; its cost to Team budget & profit-share allocation for the check (Talent Development 8). Open: the purchase route and limit and how payment is made (entry, open questions 2 and 3) | yes |
| Completion of the training | That the member completed the course or obtained the certification | Mentor (role), for application in experiments (Experiment-based learning); recorded in the Technical Team's own record, in Mentoring & skill growth (Talent Development 5) | yes |

## Preconditions

1. The member has an agreed development plan, passed on to Mentoring & skill growth (`tech:capability/development-planning`, its contract's guarantee 3; scenario "No arrangement is proposed for a skill outside the member's development plan").
2. The skill sought is in that plan, and the Mentor or the Capability assessor has found that mentoring and experiments do not cover it (graph description; journey trigger and stage 1; scenario "A training arrangement is proposed for a skill mentoring and experiments do not cover").
3. To approve: a training arrangement has been proposed for the member ("A proposed arrangement takes no effect until the Mentor approves it").
4. To note completion: the arrangement was approved ("A completed course passes to application in experiments"). Whether payment must also have been made is Open (entry, open question 3).
5. To approve a paid arrangement: its cost falls within a line of the team's agreed budget, as checked in Budget tracking ("Paid training is checked against the team's agreed budget"; Talent Development 8).

## Guarantees

1. An arrangement is proposed only for a skill in the member's agreed development plan that mentoring and experiments do not cover, and names the training provider and the course or certification ("A training arrangement is proposed for a skill mentoring and experiments do not cover"; "No arrangement is proposed for a skill outside the member's development plan").
2. A proposed arrangement takes no effect until a person holding the Mentor role approves it: until then it is not given as the member's arrangement, and neither the team's budget nor the member's time is committed ("A proposed arrangement takes no effect until the Mentor approves it"). Rests on the candidate mode reason.
3. An approved arrangement stands as the member's training arrangement in Mentoring & skill growth (entry, Ends when). A paid arrangement stands only within a line of the team's agreed budget; within it no new decision is needed, and an arrangement outside it waits for the team's consensus on a budget change (Talent Development 8). Within the line the team makes the purchase itself without further approval; Business Support's procurement advice is available as advice and not as a gate (tech-061). There is no separate limit for paid training: it is limited by the team's agreed training budget line, and above that line the team decides by consensus (P-82, third open register, 10 December 2026; `status: draft`). How payment is made is Open.
4. A noted completion is given to the Mentor for the member's application of the new skill in experiments ("A completed course passes to application in experiments"; journey stages 5 and 6 and outcome).
5. Training or a certification never makes, changes or ends the member's employment or placement, and sets no published role and no base pay ("Training leaves employment, role and base pay as the Management Team set them").
6. The capability pays no training provider: payment sits in Payables (Management Team) (entry, Exceptions; Management domain map, Payables row).
7. A training provider's terms, course descriptions and certificates are translated at the edge and never become the Technical Team's model (context-map design rule: external parties connect through an anti-corruption layer).
8. Course and certification records are kept in the Technical Team's own record, in Mentoring & skill growth, and are not reported to the Management Team ("A completion is kept in the Technical Team's own record"; Talent Development 5).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The member has no agreed development plan | `tech.not-ready.development-plan-not-agreed` | No arrangement is proposed (guarantee 1) | Has the plan agreed (`tech:capability/development-planning`) |
| The skill sought is not in the member's development plan | `tech.declined.skill-not-in-development-plan` (*new*) | No arrangement is proposed (guarantee 1) | Revises the plan first, in Development planning, if the skill belongs in it |
| Mentoring or experiments cover the skill | `tech.declined.skill-covered-by-mentoring-or-experiments` (*new*) | No arrangement is proposed | Uses mentoring or Experiment-based learning |
| An arrangement is to be approved and none has been proposed | `tech.not-ready.training-arrangement-not-proposed` (*new*) | Nothing is approved | Proposes the arrangement first |
| The proposed arrangement is declined at approval | `tech.declined.training-arrangement-not-accepted` (*new*) | The proposal takes no effect (guarantee 2) | Changes the proposal and proposes it again |
| A completion is to be noted, or the arrangement read as in effect, and it has not been approved | `tech.not-ready.training-arrangement-not-approved` (*new*) | Nothing is noted; nothing is committed (guarantee 2) | Puts the arrangement to the Mentor |
| A paid arrangement is to be approved or bought and its cost does not fall within the team's agreed training budget line | `tech.not-ready.training-outside-agreed-budget-line` | Nothing is committed (guarantee 3) | Takes it to the team's consensus (Talent Development 8; P-82: no separate limit, the budget line is the limit) |

`tech.undecided.training-purchase-limit-not-set` is no longer raised here: P-82 (third open register) sets no separate limit, so the agreed budget line is the limit and `tech.not-ready.training-outside-agreed-budget-line` covers the case above it.
| The member does not complete the course or does not obtain the certification | `tech.undecided.training-not-completed` (*new*) | No completion is noted; guarantee 5 holds | Stops and raises the open question (entry, open question 5) |
| The training provider cannot deliver the course or certification | `tech.provider-unavailable.training-provider-cannot-deliver` (*new*) | No completion is noted. Open: what follows | Raises it with the Mentor (entry, open question 5) |
| The member leaves, or the placement ends, while an arrangement is open | `tech.withdrawn.person-left-during-development` | Open; guarantee 5 still holds | Open (entry, open question 6) |
| The capability is asked to pay a provider, judge progress or readiness, or change a member's TMLU, role, pay or employment | `tech.declined.outside-external-training-and-certification` (*new*) | Nothing of it is done (guarantees 5 and 6) | Payables (Management Team) for payment; Learning effectiveness review or Readiness review; the Management Team for employment |
| A member's arrangement is asked for and none exists | `tech.not-found.training-arrangement-not-found` (*new*) | Nothing is returned | Proposes an arrangement if one is needed |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5.
- `mgmt:catalog/policy/published-roles-and-base-pay`: point 1 (guarantee 5).
- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: names Product Teams only; for paid training the Technical Team buys within its agreed budget line without further approval, with Business Support's procurement advice as advice and not a gate (tech-061). Needs agreement from `bss-procurement-advisory`.
- No policy or invariant on training exists. Guarantee 2 and precondition 3 rest on the candidate mode only.
- Technical steward survey decisions of 7 December 2026: Talent Development 8 as amended in review (precondition 5, guarantee 3), resting on the Management decisions of 5 December 2026 that a team's budget is self-managed (a check, not an approval); Talent Development 5 (guarantee 8).

## Related capabilities

Edges to other capabilities of `tech:journey/external-training-and-certification` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| External training and certification | requires | Development planning (`tech:capability/development-planning`) | Precondition 1 holds only because an agreed plan was passed on (its guarantee 3; stage 1) |
| Learning effectiveness review (`tech:capability/learning-effectiveness-review`) | precedes | External training and certification | Stage 1 before stage 3; its entry lists training among the adjustments it may propose |
| External training programme sourcing (`bss:capability/external-training-programme-sourcing`) | precedes | External training and certification | Stage 2 before stage 3. Open whether it serves the Technical Team at all |
| External training and certification | parallel_with | Vendor selection guidance (`bss:capability/vendor-selection-guidance`) | Both in stage 3, "Choice of training provider and course" |
| External training and certification | precedes | Team purchase payment (`mgmt:capability/team-purchase-payment`) | Stage 3 before stage 4. Not `requires`: Payables' contract stops on a purchase from a team other than a Product Team |
| External training and certification | precedes | Experiment-based learning (`tech:capability/experiment-based-learning`) | Stage 5 before stage 6; the completion is given to the Mentor for application in experiments (guarantee 4) |

| External training and certification | requires | Budget tracking (`tech:capability/budget-tracking`) | Precondition 5: a paid arrangement is checked against the team's agreed budget there (Talent Development 8). Proposed; to be confirmed by `tech-team-management`, which owns Budget tracking |

## Links

- Capability entry: [`../capabilities/external-training-and-certification.md`](../capabilities/external-training-and-certification.md)
- Specification: [`../specifications/external-training-and-certification.feature`](../specifications/external-training-and-certification.feature)
- Rules: [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md), [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), [`corporate-buying-sits-in-procurement`](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md)
- Decisions: Technical steward survey, 7 December 2026, Talent Development 5 and 8. The Technical context map carries "courses, certifications" between Training providers and Mentoring & skill growth, two ways.
- Cross-domain contracts it relies on: none. The row with Training providers is an external party's, handled through an anti-corruption layer; no row links Mentoring & skill growth to Business Support's People-practice training & materials or Vendor management advice, to Team budget & profit-share allocation, or to Payables.

## Open questions

1. *Closed (Talent Development 8, as amended):* paid training is checked against the team's agreed budget in Team budget & profit-share allocation; within an agreed line no new decision is needed, and a budget change goes to the team's consensus. The Mentor approves the arrangement; the approval does not commit the spend.
2. *Closed (tech-061; P-82, third open register):* the Technical Team buys training itself within its agreed training budget line, with no further approval; Business Support's procurement advice is not a gate. There is no separate limit: above the line the team decides by consensus. `tech.undecided.training-purchase-limit-not-set` is no longer raised.
3. How the approved arrangement reaches Payables, and the context-map row that carries the budget check to Team budget & profit-share allocation (entry, open question 3). Whether completion may be noted before payment is not recorded.
4. *Closed (Talent Development 5):* course and certification records stay in the Technical Team's own record, in Mentoring & skill growth. `tech.undecided.certification-record-holder-not-defined` is no longer raised.
5. What follows a course not completed or a provider that cannot deliver (entry, open question 5).
6. The member leaving while an arrangement is open (entry, open question 6).
7. What may be passed to a training provider about the member (entry, open question 9).
8. Whether any law bears on employer-arranged training (pay for time in training, tax treatment of what the employer pays, repayment terms, accessibility, records). No source is in the RAG, so no check is in this contract.
