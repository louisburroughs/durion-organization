---
id: bss:catalog/capability/tmlu-commitment-negotiation-support
status: accepted
steward: bss:role/tmlu-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/tmlu-commitment-negotiation-support]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/journey-map.md, ontologies/product-team/domain-models/context-map.md, mgmt:rag/organizational-operating-model, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 12), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 13), ontologies/product-team/domain-models/decisions-steward-survey.md (Management 9), ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 16), ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 20), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-118), ontologies/business-support/domain-models/decisions-steward-survey.md (bss-065), ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-001), ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-017), ontologies/management/domain-models/reviews/open-register-2/register-business-support.md (bss2-008), ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)]
---

# TMLU commitment negotiation support

Facilitates the negotiation of TMLU commitments between a member and the team; the team keeps the record.

## Where it sits

TMLU facilitation, in the Coaching & Advice domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

## Roles

- Accountable: `bss:role/tmlu-facilitator`.
- Contributing: none recorded on the capability. In `mgmt:journey/product-team-rebuild`, stage 5 also lists `pt:role/tmlu-steward`, which acts in the team's own TMLU negotiation (`pt:capability/tmlu-negotiation`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-assisted**, **in-house**. "Negotiation between a member and the team needs a trusted facilitator; AI helps with wording options, and the team keeps the record."

## Starts when

A team asks for facilitation of a negotiation of TMLU commitments between one of its members and the team. In `mgmt:journey/product-team-rebuild` that is stage 5, "TMLUs for the rebuilt team", after the people chosen have been taken in and product knowledge has been transferred.

It is a service the team requests (context map, section 4: "Every interface is a service they request or a published constraint with help to meet it"). The request reaches TMLU facilitation through Service request intake (steward survey, Coaching & Advice 4).

## Ends when

The negotiation the team asked to have facilitated has ended. The commitments are those the member and the team agreed, and the team keeps the record in its own TMLU records, in Responsibilities & TMLUs. Business Support holds no TMLU record. When a facilitated first TMLU has been recorded, the team's TMLU record keeping sends TMLU facilitation a fact-only event that it was recorded, never its content (Product Team steward survey, Management 9).

## Exceptions

- The team does not ask: the negotiation takes place in the team without this capability. Facilitation is a service, never an approval or a condition of a TMLU (context map, design principle 2 and section 4).
- The facilitator is asked to set, agree or decide a commitment: declined. Business Support supports the process only (context map, section 2, "ACL: confidentiality wall").
- The facilitator is asked to keep or supply a TMLU: not permitted. Teams keep their own TMLU records; Business Support does not hold them (domain map, TMLU facilitation; Decisions from review, "Who keeps TMLU records?").
- Another team or the Management Team asks what was said: not permitted. On escalation the Management Team learns which steps have been taken, never what was said (domain map, Decisions from review, "What is shared on escalation?"); that is `bss:capability/escalation-process-history`, not this capability.
- Those affected do not reach agreement: nothing is recorded, since a TMLU is recorded only after agreement of those affected (the member and the colleagues the TMLU affects); whole-team consensus applies only to a dispute. The matter then goes to consensus facilitation and then to the Management Team for a decision, sent by the team's own Consensus facilitator (steward survey, Coaching & Advice 1 and 12; OUTCOME.md, conflict 20; The Board, E-0 to E-3, 10 December 2026, `ontologies/management/domain-models/reviews/open-register-3/REVISIT.md`, superseding "escalation to Governance"; a Management Team decision cannot set a member's TMLU: the TMLU is not agreed until the member agrees, The Board, K-05, 10 December 2026). Who counts as an affected colleague in the Technical Team is for `tech-team-management`, not decided here. Two rules stand (Board answer 8, open register 2, tech2-017): for a Business Support Team member, a renegotiation after a held TMLU review needs the consensus of the member and the team, is recorded in Responsibilities & TMLUs, and if they cannot agree goes to facilitation by a Coaching & Advice member who steps outside the debate, then to the Management Team for a decision (first open register, bss-118; route after mediation superseded by E-0 to E-2); every other team follows conflict 20 as above.

## Rules it depends on

- [`../policies/tmlu-facilitation-holds-no-tmlu-record.md`](../policies/tmlu-facilitation-holds-no-tmlu-record.md) (`bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`): process only, no TMLU record held, content behind the confidentiality wall.
- [`../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md`](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md) (`pt:catalog/policy/team-keeps-its-own-tmlu-records`): the record of what is agreed is the team's.
- The TMLU procedures, which sit in Governance (Management Team) and flow into TMLU facilitation (context map, section 4, Management Team: "TMLU facilitation | TMLU procedures | Into Business Support"). No catalog entry exists for them; what they require of a negotiation is not recorded (open question 3).

## Used by

- `mgmt:journey/product-team-rebuild`, stage 5, "TMLUs for the rebuilt team"
- `mgmt:journey/mgmt-member-tmlu`, stage 2
- `pt:journey/tmlu-agreement`, stage 2
- `tech:journey/new-hire-onboarding-and-assessment`, stage 7
- `tech:journey/first-tmlu-agreement`, stage 2
- `bss:journey/new-team-self-management-start`, stage 4
- `bss:journey/tmlu-establishment-for-new-member`, stage 3
- `bss:journey/quarterly-tmlu-review`, stage 3
- `bss:journey/new-member-onboarding`, stage 5 (after the needs stage added by open register 2, bss2-001)
- `bss:journey/tmlu-review-cycle`, stage 4
- `bss:journey/unfulfilled-commitment-resolution`, stage 2
- `bss:journey/tmlu-commitment-dispute`, stage 2

This entry, its specification and its contract were written for the first of these. The scenarios name a Product Team; the others are not covered where they differ (open questions 5 and 6).

## Specification

[`../specifications/tmlu-commitment-negotiation-support.feature`](../specifications/tmlu-commitment-negotiation-support.feature)

## Contract

[`../contracts/tmlu-commitment-negotiation-support.md`](../contracts/tmlu-commitment-negotiation-support.md) (draft). The link to the Product Team is in [`../contracts/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md`](../contracts/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md) (draft).

## Open questions

1. Partly closed (steward survey, Coaching & Advice 4): a request arrives through Service request intake. What a request for a confidential service may record at intake is itself undecided (`bss.undecided.confidential-request-record`).
2. Closed (steward survey, Coaching & Advice 1 and 12; OUTCOME.md, conflict 20): a TMLU is recorded only after agreement of those affected, the member and the colleagues the TMLU affects; whole-team consensus applies only to a dispute. A negotiation that does not conclude records nothing and goes to consensus facilitation, then to the Management Team for a decision (The Board, E-0 to E-3). For a Business Support Team member's renegotiation after a held review, FINAL-SET bss-118 applies instead (consensus of the member and the team); both rules stand (Board answer 8, open register 2, tech2-017).
3. What the TMLU procedures require of a negotiation, and of its facilitation. They sit in Governance and are not in the catalog or the RAG; needs agreement from `mgmt-strategy-governance`.
4. What an engagement note of a facilitated negotiation may hold. Engagement and case notes stay inside each subdomain (context map, section 2), and Business Support holds no TMLU record (domain map); where the line falls is not stated.
5. A rebuilt team: nearly every member is new and was chosen in Product portfolio management, not by the team. Who "the team" is on the other side of each member's negotiation, in what order the TMLUs are negotiated, and whether the team's needs are identified first (`bss:capability/tmlu-needs-identification` is not in stage 5 of the journey; the operating model, a working draft, puts "Identify team needs" before "Negotiate commitments") are not recorded.
6. Closed (decisions row bss-065; open register 2, bss2-008): the context-map rows carry TMLU facilitation to the Technical Team's and the Management Team's Responsibilities & TMLUs, advice only and no approval, as "TMLU negotiation & reviews" reaches Product Teams. Management Team members have TMLUs agreed by consensus (steward survey, Coaching & Advice 13). The Business Support Team's own negotiations proceed, facilitated by a Coaching & Advice member not party to the matter or an outside coach the team buys within its limits (steward survey, Coaching & Advice 6 and Team Management 16).
7. Whether "agreed outcomes", which may cross the confidentiality wall (context map, design principle 3), include the agreed commitments, and to whom.
8. The operating model (a working draft) proposes "restricted AI access for gap/dependency analysis" and says "AI must not make consequential personnel decisions". No recorded decision turns either into a rule, and no law on AI use in employment decisions is in the RAG (US federal and the states involved, which are not listed; Canada). The scenarios keep AI to wording options, as the graph's mode reason says.
9. Whether what is agreed in a TMLU negotiation has any effect in employment law (US: Delaware for the entity, federal law and the states where members work, which are not listed; Canada by province). The operating model says the TMLU supplements employment agreements and company policies; no legal source is in the RAG.
