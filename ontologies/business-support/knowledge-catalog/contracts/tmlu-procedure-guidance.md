---
id: bss:catalog/contract/tmlu-procedure-guidance
status: accepted
steward: bss:role/tmlu-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/tmlu-procedure-guidance
graph_nodes: [bss:capability/tmlu-procedure-guidance]
sources: [bss:catalog/capability/tmlu-procedure-guidance, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4), bss:catalog/specification/tmlu-procedure-guidance, bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record, bss:catalog/contract/tmlu-commitment-negotiation-support, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md, ontologies/technical/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 7), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 13), ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 11), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-065), ontologies/management/domain-models/reviews/open-register-2/register-business-support.md (bss2-008), ontologies/management/domain-models/reviews/open-register-2/register-business-support.md (bss2-002)]
---

# TMLU procedure guidance: capability contract

Promises a team that asks an explanation of what the TMLU procedures say on its question, drawn only from the procedures Governance has passed to TMLU facilitation, and a person's help with an unusual case; and promises every team and Governance that the guidance changes no procedure, approves no TMLU, holds no TMLU record and is never a condition of a TMLU. It sits in TMLU facilitation. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's question | What the team wants to know about the TMLU procedures, or about applying them | Responsibilities & TMLUs of the team that asks. Settled for a Product Team (`pt:role/tmlu-steward`); for the Technical Team (`tech:role/tmlu-steward`) and the Management Team it arrives on the row TMLU facilitation to Responsibilities & TMLUs (decisions row bss-065; open question 5, closed). It arrives through Service request intake (steward survey, Coaching & Advice 4) | yes, where it describes a named member's case; *Proposed:* where it is held is open (open question 6) | always |
| TMLU procedures | The procedures as Governance last passed them on; content not recorded | Governance (Management Team) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Explanation | What the TMLU procedures say on the question | Responsibilities & TMLUs of the team that asked | yes, where it answers a named member's case |
| That the procedures do not answer the question | A fact about the procedures | Responsibilities & TMLUs of the team that asked. *Proposed:* To Governance: Open, no context-map row (open question 3) | no |
| An unusual case, passed to a person | That the question needs the TMLU facilitator's help | `bss:role/tmlu-facilitator`; stays in TMLU facilitation | yes, where it describes a named member's case |
| The facilitator's help with an unusual case | Help applying the procedures, given by a person | Responsibilities & TMLUs of the team that asked | yes, where it concerns a named member |

No TMLU, no commitment and no decision about a TMLU is an output of this capability.

## Preconditions

1. The TMLU procedures have reached TMLU facilitation from Governance (scenario "A team's question is answered from the TMLU procedures"; context map, section 4, Management Team, "TMLU procedures | Into Business Support"; maintained in `mgmt:capability/tmlu-procedure-stewardship`).
2. A team has asked a question about the TMLU procedures (same scenario; entry, "Starts when").

## Guarantees

1. The explanation states only what the TMLU procedures say, and the team applies the procedures itself (scenario "A team's question is answered from the TMLU procedures").
2. Where the procedures have not been received, no explanation is given and the team is told so (scenario "No explanation is given on assumed procedures").
3. A question the procedures do not answer is not answered by a guess: the team is told, and the question is one for Governance (scenario "A question the procedures do not answer is not answered by a guess").
4. An unusual case, and a case that cannot be told to be usual, passes with no stop to a person in the TMLU facilitator role, who helps the team (scenario "A person helps with an unusual case"; steward survey, Coaching & Advice 7).
5. No procedure is changed or waived, and no approval of a TMLU is given or needed from Business Support (scenario "Guidance changes no procedure and approves no TMLU").
6. Business Support holds no TMLU record (`bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`; entry, "Exceptions"). No scenario of this specification states it; it is the scenario "Business Support holds no TMLU record" of `bss:catalog/specification/tmlu-commitment-negotiation-support`.
7. A person in the TMLU facilitator role approves each explanation AI drafts before it reaches the team (scenario "A person approves the explanation AI drafts before it reaches the team"; steward survey, Coaching & Advice 7; Technical Team steward survey, Team Management 11). *Proposed:* The graph's mode is AI-led and human-approved, and the tool design approves before the effect; the facilitator's help with an unusual case is given in the secondary mode, AI-assisted (operation `issue-facilitator-help`, open register 2, bss2-002).
8. The Business Support Team's own questions are answered as any team's; help with an unusual case is given by a Coaching & Advice member who is not party to the matter, or by an outside coach the team buys within its limits (steward survey, Coaching & Advice 6).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The TMLU procedures have not reached TMLU facilitation | `bss.not-ready.tmlu-procedures-not-received` (exists) | No explanation is given on assumed procedures | Takes it to Governance (Management Team) |
| The procedures do not answer the question | `bss.not-found.tmlu-procedures-silent-on-question` | Nothing is made up | Takes the question to Governance; how is open (open question 3) |
| The guidance is asked to change, waive or add to a procedure | `bss.declined.tmlu-procedures-stay-with-governance` | The procedures are unchanged | Takes it to Governance |
| The guidance is asked to confirm or approve that a TMLU or a negotiation follows the procedures | `bss.declined.tmlu-procedure-guidance-is-not-approval` | Nothing is approved or refused; the team's TMLU is unaffected | The team applies the procedures itself; who agrees a TMLU is the team's question; members' TMLUs are agreed by consensus (steward survey, Coaching & Advice 13; open register bss-072) |
| Business Support is asked to keep, hold or supply a TMLU or its content | `bss.not-permitted.tmlu-record-not-held-in-business-support` (exists) | No TMLU record is held in Business Support | Goes to the team's own TMLU records |
| *Proposed.* An explanation, or the question behind it, is to be kept and no rule says whether, where or for how long | `bss.undecided.tmlu-procedure-explanation-record` | Open | Raises the open question (open question 6) |
| *Proposed.* The procedures change while explanations given under the earlier text are in use | `bss.undecided.tmlu-procedure-change-after-explanation` | Open | Raises the open question (open question 7) |
| The question comes from the Technical Team, or from the Management Team about one of its own members | none: the row exists (FINAL-SET.md, bss-065); `bss.undecided.tmlu-facilitation-for-team-without-link` is retired | Served through the row TMLU facilitation to Responsibilities & TMLUs (customer-supplier, advice only, no approval). Management Team members have TMLUs agreed by consensus (steward survey, Coaching & Advice 13) | Proceeds as for a Product Team (open question 5, closed) |

A case that cannot be told to be usual is not an error: it passes to the TMLU facilitator with no stop (guarantee 4).

## Rules enforced

- The TMLU procedures (Governance, Management Team; Management domain map, Decisions from review, "Who owns the TMLU procedures?"): preconditions 1; guarantees 1, 2, 3 and 5; errors `bss.not-ready.tmlu-procedures-not-received`, `bss.not-found.tmlu-procedures-silent-on-question` and `bss.declined.tmlu-procedures-stay-with-governance`. Not yet a catalog entry.
- `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`: guarantee 6.
- Context-map design principle 2, "Enable, don't gate", and the domain map's Purpose ("they do not gain routine veto authority by providing expertise"): guarantee 5; error `bss.declined.tmlu-procedure-guidance-is-not-approval`. Not a catalog entry of its own.

## Related capabilities

Edges to capabilities of `tech:journey/first-tmlu-agreement` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/tmlu-procedure-guidance` | requires | `mgmt:capability/tmlu-procedure-stewardship` | Precondition 1 holds only because the procedures are maintained in Governance and passed on (context-map row "TMLU procedures", both maps; graph: "Maintains the TMLU procedures"). The journey lists stewardship in stage 4, for the recording of the TMLU; the edge is about the procedures existing, not about that stage |
| `bss:capability/tmlu-procedure-guidance` | parallel_with | `tech:capability/tmlu-negotiation` | Both are in stage 2, "Negotiation of the TMLU"; neither produces a precondition of the other, since a team may negotiate without asking for guidance |
| `bss:capability/tmlu-procedure-guidance` | parallel_with | `bss:capability/tmlu-commitment-negotiation-support` | Both are in stage 2, both on request; that contract has the same precondition on the procedures, and neither needs the other |

## Links

- Capability entry: [`../capabilities/tmlu-procedure-guidance.md`](../capabilities/tmlu-procedure-guidance.md)
- Specification: [`../specifications/tmlu-procedure-guidance.feature`](../specifications/tmlu-procedure-guidance.feature)
- Rules: [`../policies/tmlu-facilitation-holds-no-tmlu-record.md`](../policies/tmlu-facilitation-holds-no-tmlu-record.md)
- Decisions: Management domain map, Decisions from review, "Who owns the TMLU procedures?"; Business Support domain map, Decisions from review, "Who keeps TMLU records?".
- Cross-domain contracts it relies on: none exists for "TMLU procedures" from Governance to TMLU facilitation; Governance owns what is exposed, so it is Governance's to write. [`tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md`](tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md) realizes the row to a Product Team and does not list procedure guidance in its "Exposed" table. None is written yet for the rows to the Technical Team and the Management Team, though the rows are drawn (decisions row bss-065).

## Open questions

1. The TMLU procedures are not recorded; precondition 1 cannot hold today, and can be checked only as "received", not for content (entry, open question 1).
2. Closed (steward survey, Coaching & Advice 4): through Service request intake as a catalog service. What intake may record of it is open (`bss.undecided.confidential-request-record`; entry, open question 2).
3. How a question the procedures do not answer reaches Governance and how the answer returns; no context-map row flows that way (entry, open question 3).
4. What makes a case unusual (entry, open question 4). An uncertain case passes to a person with no stop (steward survey, Coaching & Advice 7).
5. Closed (decisions row bss-065; open register 2, bss2-008): questions from the Technical Team and the Management Team arrive on the drawn row and are answered as a Product Team's (entry, open question 5). The Business Support Team's own case proceeds (steward survey, Coaching & Advice 6).
6. Whether explanations and questions are kept, where, for how long, and as personal data of whom (entry, open question 6).
7. What happens when the procedures change (entry, open question 7).
8. A person in the TMLU facilitator role reviews the AI's explanation (steward survey, Coaching & Advice 7) before it reaches the team, as the candidate mode AI-led and human-approved gives. Any law on AI use in employment matters is open (entry, open question 8).
