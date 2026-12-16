---
id: bss:catalog/contract/mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching
status: accepted
steward: bss:role/mediator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/mediation-conflict-resolution
  to: pt:subdomain/consensus-decisions-escalation
  carries: conflict coaching
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [bss:subdomain/mediation-conflict-resolution, pt:subdomain/consensus-decisions-escalation]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/disagreement-mediation, bss:catalog/specification/disagreement-mediation, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 3), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 8), ontologies/business-support/domain-models/decisions-steward-survey.md (bss4-041)]
---

# Conflict coaching & advice to Consensus decisions & escalation, conflict coaching: cross-domain contract

Promises the people of a Product Team who are in a disagreement coaching and advice on ways through it, at their request, with the resolution staying theirs and what is said staying behind the confidentiality wall. For this journey (`pt:journey/member-removal`, stage 1) it covers conflict coaching asked for while a member's removal is raised; conflict coaching over an unfulfilled TMLU commitment crosses the same link and is outside this slice. The subdomain's id keeps its earlier name (`mediation-conflict-resolution`); its label is Conflict coaching & advice.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Conflict coaching & advice | conflict coaching | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Consensus decisions & escalation | conflict coaching | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The two maps agree.

## Owner

Conflict coaching & advice (Business Support Team, Coaching & Advice) owns the conflict coaching service. Consensus decisions & escalation (Product Team) is its customer; the disagreement, its resolution and any removal decision are the team's and its members'. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Conflict coaching | Coaching of the people in a disagreement and advice on ways through it | no | When the people ask |
| That conflict coaching took place | A fact about the engagement, never anything said, never an outcome and never whether the people settled; given only on escalation, as one of the steps taken (steward survey, Coaching & Advice 2) | yes: it is about named people; held in Conflict coaching & advice | On escalation |
| That the help has ended | Event `bss:event/disagreement-mediation/help-ended`, emitted by `bss:operation/disagreement-mediation/record-help-ended`. It carries the request reference and the fact that help has ended, so the team's record of its request closes. It never carries what was said, whether the people settled, or a person's name (steward survey, Coaching & Advice 4; fourth open register, bss4-041) | no | When the help ends |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Request for conflict coaching | That a person in a disagreement wants conflict coaching; any member may ask alone (steward survey, Coaching & Advice 3). It comes through Service request intake; a person asks and AI may only draft (steward survey, Coaching & Advice 4) | yes: it shows that named people are in a disagreement. *Proposed:* What may be recorded of it is open | To start |
| What the people say in conflict coaching | What each person says about the disagreement | yes; stays in the engagement, in Conflict coaching & advice | During the coaching |

## Permitted interactions

This is a **service the team's people request**. It is never a routine approval gate: Business Support gives no approval of, and no opinion on, a removal or any other decision of the team (capability contract, guarantee 4). "Help has ended" is never a precondition of the team's own decision (P-17; fourth open register, bss4-041).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Consensus decisions & escalation (Product Team) and the people in the disagreement | Ask for conflict coaching, or not; take or leave any advice; resolve the disagreement themselves; decide a removal by the team's own consensus; buy an outside mediator themselves within the team's limits | Hand the disagreement to Business Support to settle; ask the Conflict coach to act as a go-between; ask what another person said in conflict coaching |
| Conflict coaching & advice | Coach the people and advise them on ways through the disagreement; on escalation, confirm that conflict coaching took place | Act as a neutral go-between within the team; settle or decide anything; give an approval or a recommendation on a removal; pass on what was said; arrange an outside mediator |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Conflict coaching | Business Support | The domain map's wording (`bss:term/conflict-coaching`) |
| Neutral go-between | Business Support | The domain map's wording for what Business Support is not (`bss:term/neutral-go-between`) |
| *Proposed.* Help has ended | none yet | *Proposed* term; says nothing about the outcome; reported for the glossary |
| Confidentiality wall | Business Support | |
| Steps already taken | Business Support | Conflict coaching is one of the steps named |
| Removal from the team | Product Team | |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The Conflict coach is asked to act as a go-between or to bring a settlement | `bss.declined.conflict-coach-not-a-go-between` | The people work it through themselves, with coaching if they want it |
| Business Support is asked to settle the disagreement or to say whether a member should leave the team | `bss.declined.resolution-stays-with-the-people` | The people resolve it; a removal goes to the team's own consensus decision |
| Business Support is asked to arrange an outside mediator | `bss.declined.outside-mediator-not-arranged` | The team buys the service itself within its limits |
| Somebody asks what was said in conflict coaching | `bss.not-permitted.coaching-content-behind-confidentiality-wall` | On escalation, the Management Team asks for the steps already taken |
| Conflict coaching is asked for on another person's behalf | `bss.not-ready.conflict-coaching-not-requested` | That person asks, or not; a member who asks alone is coached (steward survey, Coaching & Advice 3) |

## Links

- Capability contracts on each side: [`disagreement-mediation.md`](disagreement-mediation.md); Product Team side: the contract for `pt:capability/facilitation-and-mediation-requests`, written by the Product Team's agent.
- Specifications: [`../specifications/disagreement-mediation.feature`](../specifications/disagreement-mediation.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Business Support domain map, Decisions from review, "What is shared on escalation?", "Does Business Support act as a neutral go-between (a mediator) inside a team?", "What happens to the Mediation & conflict resolution subdomain?" and "Does Business Support arrange outside professional mediators?".

## Open questions

1. Closed: the request crosses through Service request intake, as a catalog service (steward survey, Coaching & Advice 4). Closed: the existing conflict-coaching row in both maps carries the request (Product Team Management 11; Coaching & Advice 4).
2. Closed: any member may ask alone (steward survey, Coaching & Advice 3).
3. Settled (Product Team steward survey, Management 11): every request for help in a disagreement is made through `pt:capability/facilitation-and-mediation-requests` in Consensus decisions & escalation; any member may ask alone.
4. What Conflict coaching & advice may keep of an engagement, and when it has ended.
5. The same link carries conflict coaching over an unfulfilled TMLU commitment, now part of the same capability (`bss:capability/disagreement-mediation`; steward survey, Coaching & Advice 8).
6. No row carries conflict coaching to the Technical Team, the Management Team or the Business Support Team's own Team Management.
7. Closed: one event, `bss:event/disagreement-mediation/help-ended`, carries the fact that help has ended and nothing of the engagement (fourth open register, bss4-041). The Product Team's `record-help-request-closed` consumes it (`pt-management`).
