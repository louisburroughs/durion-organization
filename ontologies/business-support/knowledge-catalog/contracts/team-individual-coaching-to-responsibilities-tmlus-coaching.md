---
id: bss:catalog/contract/team-individual-coaching-to-responsibilities-tmlus-coaching
status: accepted
steward: bss:role/self-management-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/team-individual-coaching
  to: pt:subdomain/responsibilities-tmlus
  carries: coaching
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [bss:subdomain/team-individual-coaching, pt:subdomain/responsibilities-tmlus]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, bss:catalog/capability/individual-management-coaching, bss:catalog/specification/individual-management-coaching, bss:catalog/contract/individual-management-coaching, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, pt:catalog/contract/tmlu-review, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 2), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 3), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4)]
---

# Team & individual coaching to Responsibilities & TMLUs, coaching: cross-domain contract

Promises a member of a Product Team coaching on self-management, at the member's request, with the solution staying the member's and what is said staying behind the confidentiality wall. For this journey (`bss:journey/quarterly-tmlu-review`, stage 4) it covers individual management coaching after a TMLU review; team coaching crosses the same link and is outside this slice.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Team & individual coaching | coaching | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Responsibilities & TMLUs | coaching | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The two maps agree.

## Owner

Team & individual coaching (Business Support Team, Coaching & Advice) owns the coaching service. Responsibilities & TMLUs (Product Team) is its customer side; the member's commitments, the review and the TMLU record are the team's, and the solutions the member builds are the member's. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Individual management coaching | Coaching of a member on self-management | no | When the member asks |
| *Proposed.* That the coaching was given | A fact about the engagement, never anything said. Not told to the team; the member may tell it (steward survey, Coaching & Advice 2) | yes: it is about a named member; held in Team & individual coaching | Open: when an engagement has ended is not recorded |
| That the help has ended | That Business Support's help has ended, so the record of the member's request closes; nothing of the content (steward survey, Coaching & Advice 4) | yes: it is about a named member; to the member who asked | When the help ends |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Request for individual coaching | That a member wants coaching on self-management | yes: it shows that a named member asked. Only the member makes it; the team or its TMLU steward may only suggest it (steward survey, Coaching & Advice 3). It comes through Service request intake (steward survey, Coaching & Advice 4) | To start |
| What the member says in coaching | What the member brings to the coaching | yes; stays in the engagement, in Team & individual coaching | During the coaching |

Nothing of the TMLU, of the review or of its result is required.

## Permitted interactions

This is a **service the member requests**. It is never a routine approval gate: a review is held, a result reached and a TMLU recorded without it (capability contract, guarantee 5).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Responsibilities & TMLUs (Product Team) and its members | Ask for coaching, or not; take or leave anything from it; build their own solutions | Make coaching a condition of a review or of a TMLU through Business Support; ask what a member said in coaching; hand the review or the TMLU to the coach through Business Support |
| Team & individual coaching | Coach the member; *Proposed:* prepare sessions and practice material with the help of AI | Decide a solution for the member; pass on what was said, to the team or to TMLU facilitation; hold a TMLU record; give an approval or an opinion on a review |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Team Member Letter of Understanding (TMLU) | Business Support; Product Team | Both glossaries hold it |
| Confidentiality wall | Business Support | |
| *Proposed.* Coaching engagement | Business Support | *Proposed* term there |
| Individual management coaching | none yet | Reported for the glossary |
| Self-management need | none yet | The journey's wording (stage 4); reported for the glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| No member has asked for coaching | `bss.not-ready.individual-coaching-not-requested` | The member asks, or the team carries on without coaching |
| The coach is asked to decide a solution for the member | `bss.declined.solutions-stay-with-colleague` | The member decides |
| Somebody asks what was said in coaching | `bss.not-permitted.coaching-content-behind-confidentiality-wall` | On escalation, the Management Team asks for the steps already taken |
| The team, or its TMLU steward, asks for coaching on a member's behalf | `bss.not-ready.individual-coaching-not-requested` | The team may suggest coaching to the member; the member may ask (steward survey, Coaching & Advice 3) |
| The team asks whether the member is being coached | `bss.not-permitted.coaching-content-behind-confidentiality-wall` | The member may tell the team themselves (steward survey, Coaching & Advice 2) |

## Links

- Capability contracts on each side: [`individual-management-coaching.md`](individual-management-coaching.md); Product Team side: `pt:catalog/contract/tmlu-review` names "The request for coaching" as an output to Team & individual coaching.
- Specifications: [`../specifications/individual-management-coaching.feature`](../specifications/individual-management-coaching.feature)
- Rules: [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md)
- Decisions: Business Support domain map, Decisions from review, "What is shared on escalation?".

## Open questions

1. Closed: the request crosses through Service request intake, as a catalog service (steward survey, Coaching & Advice 4).
2. Closed: only the member starts individual coaching; the team or its TMLU steward may only suggest it (steward survey, Coaching & Advice 3). The Product Team's TMLU review contract says the same (its guarantee 11).
3. Closed: the fact that a member was coached is not told to the team; the member may tell it (steward survey, Coaching & Advice 2).
4. Team coaching crosses the same link; its contract (`bss:catalog/contract/team-coaching`) was written for the Business Support Team's own onboarding and does not use this row.
5. No event is defined: nothing about an individual's coaching is announced across the boundary.
6. The Product Team's `pt:capability/facilitation-and-mediation-requests` asks whether requests for individual and team coaching sit there (its open question 4); this contract does not decide it.
