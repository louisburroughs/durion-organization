---
id: pt:catalog/contract/tmlu-negotiation
status: accepted
steward: pt:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/tmlu-negotiation
graph_nodes: [pt:capability/tmlu-negotiation]
sources:
  - pt:catalog/capability/tmlu-negotiation
  - pt:catalog/specification/tmlu-negotiation
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - pt:catalog/policy/bonus-structure-within-corporate-rules
  - pt:catalog/contract/new-member-onboarding
  - pt:catalog/contract/team-rebuild-cooperation
  - pt:catalog/contract/profit-participation-allocation-to-responsibilities-tmlus-bonus-structure
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 8)
---

# TMLU negotiation: capability contract

Promises each member that their commitments to the team are negotiated between them and the team and set by nobody else, and that the content stays in the team; and promises the team that a new or formed member's first commitments are negotiated here and passed on to be agreed and kept. It sits in **Responsibilities & TMLUs** (Product Team, Management domain). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The new member, passed on | That a new member has joined and their first TMLU negotiation is due; never the content of a TMLU | Membership & hiring (context map, "new members"; New member onboarding, or Team rebuild cooperation for a formed member) | yes; held in the team's own records | when the negotiation is a first TMLU |
| The change of responsibilities | That a member's responsibilities have changed enough to need a new TMLU | Responsibilities & TMLUs (TMLU steward). Where the line with TMLU review falls is Open (open question 5) | yes; held in the team's own records | when the negotiation is not a first TMLU |
| *Proposed.* The team's responsibilities | Which responsibilities the team must cover and which are held, uncovered or held by one member only | Responsibilities & TMLUs (Responsibility allocation). Whether it must come first is Open (open question 6) | yes; held in the team's own records | Open |
| The team's bonus structure | The structure the team agreed by consensus, within corporate rules | Profit participation allocation (context map, "bonus structure"; Profit participation steward) | Open: depends on whether a structure names members | when the negotiation draws on it |
| What the member proposes to contribute | The commitments the member proposes and the expectations of the team | The member and the team. No graph role stands for the member (open question 9) | yes; held in the team's own TMLU records | always |
| The team's request for facilitation | That the team asks Business Support to facilitate a negotiation | The team (TMLU steward) | no content of a TMLU; that a named member's negotiation is open is personal data, held in the team | when the team wants facilitation |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The negotiated commitments | What the member and the team have negotiated as the member's TMLU | Responsibilities & TMLUs only (TMLU record keeping) | yes; held in the team's own TMLU records |
| A negotiated TMLU awaiting agreement | That a member's negotiated TMLU is ready for the team's agreement; never its content beyond what the team itself sees | Consensus decisions & escalation (context map, "commitments & gaps"), for the team's consensus decision, to which the member agrees as a party and in which the member does not count when the team consents on its side (steward survey, Management 8; P-27) | yes; held in the team's own records |
| The request for facilitation | That the team asks for facilitation of a TMLU negotiation | TMLU facilitation, Business Support Team (both context maps, "TMLU negotiation & reviews") | Open: what the facilitator is told about the member (open question 7) |
| Who does what | That the member's commitments have changed what the member holds | Project management (context map, "who does what") | yes; held in the team's own records |

## Preconditions

1. The person is a member of the team and their joining is recorded; for a first TMLU, the new member has been passed on to negotiate first commitments (scenario "A new member negotiates their first commitments with the team"; made true by `pt:capability/new-member-onboarding`, contract guarantee 2, or by `pt:capability/team-rebuild-cooperation`, contract guarantee 3).
2. To ask for facilitation, or to record negotiated commitments: a negotiation for that member is open (scenario "The team asks Business Support to facilitate a negotiation", Given).
3. To record negotiated commitments: the member and the team have negotiated them themselves (scenario "A new member negotiates their first commitments with the team"; graph mode human-only, candidate).
4. Where the negotiation draws on the bonus structure: the team has a bonus structure agreed by consensus (scenario "The negotiation draws on the team's bonus structure without changing it"; made true by `pt:capability/bonus-structure-design`, contract guarantee 3).

Whether the team's responsibilities must have been set out or allocated first is Open (open question 6); no source makes it a condition.

## Guarantees

1. A member's commitments are negotiated between the member and the team; nobody outside that negotiation sets them (scenario "A new member negotiates their first commitments with the team").
2. A formed member's commitments are negotiated here, in Responsibilities & TMLUs; they are not set in Team rebuild cooperation (scenario "The members of a rebuilt team negotiate their commitments in the team").
3. Where the team asks for facilitation, the TMLU facilitator supports the negotiation; the commitments are still negotiated by the member and the team, and the facilitator holds no TMLU record (scenario "The team asks Business Support to facilitate a negotiation").
4. The negotiated commitments are passed on only to the team's own TMLU records; no other team and no other capability's records hold their content (scenario "The content of a negotiated TMLU stays in the team").
5. The negotiation may draw on the team's agreed bonus structure and never changes it (scenario "The negotiation draws on the team's bonus structure without changing it").
6. The capability does not itself agree the TMLU for the team or record it: the negotiated TMLU becomes the member's TMLU only when the team reaches consensus on it and the member agrees to it as a party; the member does not count when the team consents on its side; it is recorded only after that agreement (scenario "A negotiated TMLU is agreed by the team's consensus and by the member as a party"; steward survey, Management 8; P-27).
7. It never ends a person's employment or removes a member from the team (capability entry, Rules it depends on; no scenario).
8. A revision of a TMLU follows the same route as a first TMLU: negotiation between the member and the team, then the team's consensus and the member's agreement as a party, then recording. If the member disagrees, the consensus-failure route applies (Business Support's consensus facilitation, then escalation); nothing is recorded meanwhile (scenario "A member who disagrees with a TMLU follows the consensus-failure route"; steward survey, Management 8).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A negotiation is asked for a person whose joining the team has not been recorded | `pt.not-ready.member-arrival-not-recorded` | No negotiation is opened (precondition 1) | Record that the member has joined, then start again |
| Facilitation is asked for, or negotiated commitments are to be recorded, and no negotiation is open for the member | `pt.not-ready.tmlu-negotiation-not-opened` | Nothing is asked of Business Support and nothing is recorded (precondition 2) | Open the negotiation first |
| Commitments are offered as a member's TMLU that the member and the team have not negotiated themselves (set from outside the negotiation, or drafted and not negotiated) | `pt.not-permitted.commitments-not-negotiated-with-team` | They are not the member's negotiated commitments (guarantee 1) | Take them into the negotiation between the member and the team |
| The content of a member's TMLU, or of an open negotiation, is asked for outside the team's own TMLU records | `pt.not-permitted.tmlu-content-stays-in-team` | Nothing of the content is given (guarantee 4) | Ask for a fact about it only (for example that a negotiation is open or concluded); originals for termination cases are Governance's (Management Team) |
| The negotiation is to draw on the bonus structure and the team has none agreed by consensus | `pt.not-ready.bonus-structure-not-agreed` | The negotiation goes on without it; no draft structure is used (precondition 4) | Agree a bonus structure by consensus first |
| The member and the team do not come to agreement on the commitments, or the member disagrees in the team's decision | `pt.declined.consensus-not-reached` | No commitments are agreed or recorded (guarantee 8) | Follow the consensus-failure route: Business Support's consensus facilitation, then escalation (steward survey, Management 8) |
| A negotiated TMLU is to be treated as agreed, or recorded, without the team's consensus and the member's agreement as a party | `pt.not-ready.no-consensus-decision-to-record` | The negotiated commitments stay negotiated, not agreed (guarantee 6) | Take the negotiated TMLU to the team's consensus decision |
| *Proposed.* The negotiation is in a rebuilt or new team with no standing members, or too few, to negotiate with | `pt.undecided.team-side-without-members` | Open: no source says who holds the team's side | Stop and raise the open question (open question 2) |
| *Proposed.* The caller asks whether a negotiation followed the TMLU procedures, whose content is not recorded | `pt.undecided.tmlu-procedures-undefined` | Open: only that the member and the team negotiated can be stated | Stop and raise the open question (open question 3) |

The earlier rows for `pt.undecided.tmlu-negotiation-without-agreement` and `pt.undecided.tmlu-acceptance-procedure` were removed by the steward survey decision Management 8 (7 December 2026).

## Rules enforced

- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantees 3 and 4; error `pt.not-permitted.tmlu-content-stays-in-team`.
- `pt:catalog/policy/bonus-structure-within-corporate-rules`: precondition 4 and guarantee 5.
- `pt:catalog/invariant/consensus-not-voting`: guarantees 6 and 8; the agreement of a TMLU is the team's consensus with the member agreeing as a party (steward survey, Management 8; P-27).
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 7.
- Guarantee 1 rests on the graph description ("with the team") and on the neighbouring contracts' guarantees; no policy or invariant in a catalog states it in one sentence. The TMLU procedures (Governance, Management Team) have no catalog entry.

## Related capabilities

All in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/team-rebuild-cooperation` | precedes | `pt:capability/tmlu-negotiation` | Precondition 1: a formed member who has joined is passed on (that contract's guarantee 3); `pt:journey/team-rebuild`, stages 1 and 3 |
| `pt:capability/new-member-onboarding` | precedes | `pt:capability/tmlu-negotiation` | Precondition 1: the new member is passed on to negotiate first commitments (that contract's guarantee 2); `mgmt:journey/product-team-rebuild`, stages 4 and 5. Not `requires`: a formed member may also be passed on by Team rebuild cooperation |
| `pt:capability/tmlu-negotiation` | parallel_with | `bss:capability/tmlu-commitment-negotiation-support` | Guarantee 3: same stage (stage 5), the facilitation supports the negotiation while it is open; both context maps, "TMLU negotiation & reviews" |
| `pt:capability/tmlu-negotiation` | precedes | `pt:capability/member-selection-and-hiring` | Stage 5 before stage 6 of `mgmt:journey/product-team-rebuild`; mere order. No source makes agreed TMLUs a condition of the return of hiring (open question 8) |
| `pt:capability/tmlu-negotiation` | precedes | `bss:capability/disagreement-mediation` | A disputed commitment goes to conflict coaching only after direct discussion and renegotiation (Business Support steward survey, Coaching & Advice 8, which folded TMLU commitment mediation into conflict coaching; open register bss-085 moved the edge here). Order only |

## Links

- Capability entry: [`../capabilities/tmlu-negotiation.md`](../capabilities/tmlu-negotiation.md)
- Specification: [`../specifications/tmlu-negotiation.feature`](../specifications/tmlu-negotiation.feature)
- Rules: [`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md), [`../policies/bonus-structure-within-corporate-rules.md`](../policies/bonus-structure-within-corporate-rules.md), [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review, "Who owns the TMLU procedures?" (Governance); Product Team domain map, Decisions from review, "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people?" (Product portfolio management).
- Cross-domain contracts it relies on: [`profit-participation-allocation-to-responsibilities-tmlus-bonus-structure.md`](profit-participation-allocation-to-responsibilities-tmlus-bonus-structure.md). The row "TMLU negotiation & reviews" between Responsibilities & TMLUs and TMLU facilitation (Business Support Team) is in both context maps; the service exposed is Business Support's, so the cross-domain contract is its to write, and none is cited here. The links "new members", "commitments & gaps" and "who does what" are inside the Product Team's Management domain, which may share a model, so no cross-domain contract is written for them.

## Open questions

1. Settled; no longer open: a negotiated TMLU becomes the member's TMLU by the team's consensus, with the member deciding with the others, and is recorded only after (guarantee 6; steward survey, Management 8). Still open: `mgmt:journey/product-team-rebuild` and `pt:journey/team-rebuild` have no stage for the agreement or for the recording (listed for the graph).
2. Who holds the team's side of a negotiation when most or all members of a rebuilt team are new, and whether the Portfolio steward takes any part.
3. What the TMLU procedures (Governance) require of a negotiation; no catalog entry holds them.
4. Settled; no longer open: when the member and the team cannot agree, the consensus-failure route applies (guarantee 8; steward survey, Management 8).
5. The line between TMLU negotiation and TMLU review when responsibilities change. Settled in part: a revision follows the same route as a first TMLU (guarantee 8).
6. Whether Responsibility allocation must come before the negotiation.
7. What the TMLU facilitator is told about the member and the negotiation, and what crosses back. Business Support's context map lets only "anonymised patterns, agreed outcomes, and on escalation the list of steps already taken" cross its confidentiality wall for coaching; whether that wording covers TMLU facilitation is for the Business Support contract.
8. Whether the team's TMLUs must be agreed before hiring returns to the team in a rebuild (`pt:journey/team-rebuild` has the outcome "with agreed TMLUs and responsibilities"; what shows the return is not defined).
9. No graph role stands for the member whose TMLU is negotiated; parked as a role question.
10. What the negotiation does with the bonus structure (cross-domain contract, question 1).
11. Guarantee 7 has no scenario.
12. No legal point is stated. Law on a TMLU as an employment record, and on what an employer may keep of it (US federal and the states involved, which are not listed; Canada by province), has no source in the RAG.
