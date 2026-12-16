---
id: bss:catalog/contract/tmlu-commitment-negotiation-support
status: accepted
steward: bss:role/tmlu-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/tmlu-commitment-negotiation-support
graph_nodes: [bss:capability/tmlu-commitment-negotiation-support]
sources: [bss:catalog/capability/tmlu-commitment-negotiation-support, bss:catalog/specification/tmlu-commitment-negotiation-support, bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record, pt:catalog/policy/team-keeps-its-own-tmlu-records, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 1), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 12), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 13), ontologies/product-team/domain-models/decisions-steward-survey.md (Management 9), ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 16), ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 20), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-065), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-118), ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-017), ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3), ontologies/management/domain-models/reviews/open-register-2/register-business-support.md (bss2-008)]
---

# TMLU commitment negotiation support: capability contract

Promises a team that asks for it a facilitator for the negotiation of TMLU commitments between one of its members and the team, and promises every team that the facilitation decides no commitment, holds no TMLU record and is never a condition of a TMLU. It sits in TMLU facilitation.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for facilitation | That the team wants a TMLU negotiation between a member and the team facilitated | Responsibilities & TMLUs (Product Team); `pt:role/tmlu-steward`. It arrives through Service request intake (steward survey, Coaching & Advice 4); what intake may record of it is open (open question 1) | no | always |
| The member whose TMLU is negotiated | Which member's commitments are to be negotiated | Responsibilities & TMLUs (Product Team), which holds it | yes | always |
| What the member and the team say in the negotiation | The proposals and expectations put forward in the negotiation | The member and the team; it stays in the negotiation and in Responsibilities & TMLUs (Product Team). What TMLU facilitation may note of it is open (open question 4) | yes | always |
| TMLU procedures | The procedures a TMLU negotiation follows; content not recorded | Governance (Management Team) | no | always |
| That a facilitated first TMLU was recorded | A fact-only event that the team has recorded a first TMLU whose negotiation was facilitated; never its content (Product Team steward survey, Management 9) | The team's TMLU record keeping, in Responsibilities & TMLUs (`pt:capability/tmlu-record-keeping` for a Product Team) | yes: it is about a named member | conditional: after a facilitated first TMLU |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Facilitation of the negotiation | The facilitated discussion itself | Responsibilities & TMLUs (Product Team): the member and the team | no |
| Wording options | Options for how a commitment could be worded, for the member and the team to choose from or leave | Responsibilities & TMLUs (Product Team), which holds what is chosen | yes |
| *Proposed.* That the facilitation has ended | A fact about the facilitation (that it took place and has ended), never a commitment or anything said | Responsibilities & TMLUs (Product Team); held in TMLU facilitation | yes: it is about a named member's negotiation |

The agreed commitments and the TMLU are **not** outputs of this capability. They are the team's, recorded by the team (`pt:capability/tmlu-negotiation` and the team's own TMLU records).

## Preconditions

1. A team has asked for facilitation of a TMLU negotiation (scenario "A rebuilt team's member and the team agree commitments with a facilitator"; entry, "Starts when").
2. The negotiation is the team's own: it is between one of its members and the team, in the team's Responsibilities & TMLUs (same scenario; `pt:capability/tmlu-negotiation`).
3. The TMLU procedures have reached TMLU facilitation from Governance (entry, "Rules it depends on"; context map, section 4, Management Team, "TMLU procedures | Into Business Support").

## Guarantees

1. The negotiation is facilitated, and the commitments are those the member and the team agreed (scenario "A rebuilt team's member and the team agree commitments with a facilitator").
2. Neither the facilitator nor AI sets, agrees or decides a commitment; wording options are offered and the member and the team choose the wording, or none of it (scenario "The facilitator supports the process and decides no commitment").
3. The team keeps the record in its own TMLU records; Business Support holds no TMLU record (scenario "Business Support holds no TMLU record").
4. What was said in the negotiation stays behind the confidentiality wall (scenario "Business Support holds no TMLU record").
5. Facilitation is never a condition of a TMLU: a team that does not ask negotiates in the team, and no approval from Business Support is needed (scenario "A team negotiates a TMLU without asking for facilitation").
6. A TMLU is recorded only after agreement of those affected (the member and the colleagues the TMLU affects); whole-team consensus applies only to a dispute. Where they do not reach agreement, nothing is recorded, and the matter goes to consensus facilitation and then to the Management Team for a decision, which does not set the member's TMLU (The Board, K-05) (scenario "A negotiation without agreement of those affected records nothing and goes to consensus facilitation"; steward survey, Coaching & Advice 1 and 12; OUTCOME.md, conflict 20; The Board, E-0 to E-3, 10 December 2026, superseding "escalation to Governance"). Exception, for a Business Support Team member only: a renegotiation after a held TMLU review needs the consensus of the member and the team and is recorded in Responsibilities & TMLUs; where they cannot agree, nothing is recorded and the matter goes to facilitation by a Coaching & Advice member who steps outside the debate, then to the Management Team for a decision, which does not set the member's TMLU (The Board, K-05) (scenario "A Business Support Team member's renegotiation after a held review needs the consensus of the member and the team"; first open register FINAL-SET bss-118; both rules stand, Board answer 8, open register 2, tech2-017).
7. The Business Support Team's own negotiations are facilitated when it asks, by a Coaching & Advice member who is not party to the matter, or by an outside coach the team buys within its limits (steward survey, Coaching & Advice 6 and Team Management 16).
8. TMLU facilitation learns that a facilitated first TMLU was recorded only as a fact-only event from the team's TMLU record keeping, and receives and keeps nothing of its content (scenario "TMLU facilitation learns only that a facilitated first TMLU was recorded"; Product Team steward survey, Management 9; `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No team has asked for facilitation | `bss.not-ready.tmlu-facilitation-not-requested` | Nothing is facilitated; the team's own negotiation is unaffected | The team asks, or negotiates without facilitation |
| The TMLU procedures have not reached TMLU facilitation | `bss.not-ready.tmlu-procedures-not-received` | No facilitation starts on assumed procedures | Takes it to Governance (Management Team) |
| The facilitator, or AI, is asked to set, agree or decide a commitment | `bss.declined.tmlu-commitments-stay-with-member-and-team` | No commitment is set by Business Support | The member and the team agree it themselves |
| Business Support is asked to keep, hold or supply a TMLU or its content | `bss.not-permitted.tmlu-record-not-held-in-business-support` | No TMLU record is held in Business Support | Goes to the team's own TMLU records, in the team's Responsibilities & TMLUs |
| Another team, or the Management Team, asks what was said in the negotiation | `bss.not-permitted.negotiation-content-behind-confidentiality-wall` | Nothing said is passed on | On escalation, asks for the steps already taken (`bss:capability/escalation-process-history`) |
| Those affected (the member and the colleagues the TMLU affects) do not reach agreement | `pt.declined.consensus-not-reached` (exists) | Nothing is decided for them and nothing is recorded; a TMLU is recorded only after agreement of those affected (steward survey, Coaching & Advice 12; OUTCOME.md, conflict 20) | The team asks for consensus facilitation (`bss:capability/consensus-facilitation`); if still not agreed, the team's Consensus facilitator sends it to the Management Team for a decision (steward survey, Coaching & Advice 1; The Board, E-0 to E-3). For a Business Support Team member's renegotiation after a held review the member and the team must reach consensus; failing it, facilitation by a Coaching & Advice member, then the Management Team for a decision (bss-118; Board answer 8; E-0) |
| *Proposed.* Something of the negotiation is to be noted in TMLU facilitation and it cannot be told whether the note would be a TMLU record | `bss.undecided.tmlu-facilitation-note-content` | Nothing of what was said is noted | Raises the open question (open question 4) |
| *Proposed.* The request is to be recorded at intake as a request for a confidential service | `bss.undecided.confidential-request-record` (exists) | As that code states | Raises the open question |
| *Proposed.* The team withdraws or changes its request | `bss.undecided.service-request-withdrawn-or-changed` (exists) | As that code states | Raises the open question |
| The request comes from the Technical Team, or from the Management Team for one of its own members | none: the row exists (FINAL-SET.md, bss-065); `bss.undecided.tmlu-facilitation-for-team-without-link` is retired | Served through the row TMLU facilitation to Responsibilities & TMLUs (customer-supplier, advice only, no approval). Management Team members have TMLUs agreed by consensus (steward survey, Coaching & Advice 13) | Proceeds as for a Product Team (open question 6, closed) |

## Rules enforced

- `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`: guarantees 2, 3 and 4; errors `bss.declined.tmlu-commitments-stay-with-member-and-team`, `bss.not-permitted.tmlu-record-not-held-in-business-support` and `bss.not-permitted.negotiation-content-behind-confidentiality-wall`.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantee 3.
- The TMLU procedures (Governance, Management Team): precondition 3. Not yet a catalog entry.
- Context-map design rule "Product Teams are customers ... never routine approval gates" (`CLAUDE.md`; context map, design principle 2): guarantee 5. Not a catalog entry of its own.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/tmlu-commitment-negotiation-support` | parallel_with | `pt:capability/tmlu-negotiation` | The facilitation runs alongside the team's own negotiation, in the same stage (Management journey map, *Rebuilding a Product Team*, stage 5); neither produces a precondition of the other, since a team may negotiate without facilitation (guarantee 5) |
| `bss:capability/tmlu-commitment-negotiation-support` | precedes | `bss:capability/disagreement-mediation` | Where the renegotiation of an unfulfilled commitment was facilitated, TMLU facilitation hands it over to conflict coaching without the TMLU record (context-map row "TMLU facilitation, Conflict coaching & advice, unfulfilled commitments"; steward survey, Coaching & Advice 8). Mere order: a team may renegotiate without facilitation |

No edge to the capabilities of stages 3, 4 or 6 is reported: only the order of the journey's stages links them, and no source makes any of them a precondition of facilitation.

## Links

- Capability entry: [`../capabilities/tmlu-commitment-negotiation-support.md`](../capabilities/tmlu-commitment-negotiation-support.md)
- Specification: [`../specifications/tmlu-commitment-negotiation-support.feature`](../specifications/tmlu-commitment-negotiation-support.feature)
- Rules: [`../policies/tmlu-facilitation-holds-no-tmlu-record.md`](../policies/tmlu-facilitation-holds-no-tmlu-record.md); [`../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md`](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md)
- Decisions: Business Support domain map, Decisions from review, "Who keeps TMLU records?", "What is shared on escalation?" and "Does Business Support act as a neutral go-between (a mediator) inside a team?"; Management domain map, Decisions from review, "Who owns the TMLU procedures?" and "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people?".
- Cross-domain contracts it relies on: [`tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md`](tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md). None exists for "TMLU procedures" from Governance; it is Governance's to write.

## Open questions

1. Partly closed (steward survey, Coaching & Advice 4): a request arrives through Service request intake. What may be recorded of it at intake is open (entry, open question 1).
2. Closed: when those affected do not reach agreement nothing is recorded, and the matter goes to consensus facilitation, then to the Management Team for a decision (The Board, E-0 to E-3; a Management Team decision cannot set a member's TMLU: it is not agreed until the member agrees, The Board, K-05, 10 December 2026) (steward survey, Coaching & Advice 1 and 12; OUTCOME.md, conflict 20; entry, open question 2). Who counts as an affected colleague in the Technical Team is `tech-team-management`'s. A Business Support Team member's renegotiation after a held review follows bss-118 instead; both rules stand (Board answer 8, open register 2, tech2-017).
3. What the TMLU procedures require (entry, open question 3). Precondition 3 can be checked only as "received", not for content.
4. What an engagement note of a facilitated negotiation may hold (entry, open question 4; policy, open question 1).
5. A rebuilt team: who "the team" is, the order of the negotiations and whether needs are identified first (entry, open question 5).
6. Closed (FINAL-SET.md, bss-065): requests from the Technical Team and the Management Team go through the row TMLU facilitation to Responsibilities & TMLUs (advice only; entry, open question 6). Management Team members have TMLUs agreed by consensus (steward survey, Coaching & Advice 13). The Business Support Team's own case proceeds (steward survey, Coaching & Advice 6).
7. Whether the agreed commitments are an "agreed outcome" that may cross the wall (entry, open question 7).
8. AI in the negotiation: the operating model's proposals are not decisions, and no law is in the RAG (entry, open question 8).
9. Whether "Business Support is never a neutral go-between within a team" (domain map, Conflict coaching & advice) bears on a facilitator placed between a member and the team in a negotiation. The decision was taken for conflict; the graph's mode reason calls this role "a trusted facilitator". No source says how the two fit.
