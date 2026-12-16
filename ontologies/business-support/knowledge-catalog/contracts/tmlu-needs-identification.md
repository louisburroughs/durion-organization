---
id: bss:catalog/contract/tmlu-needs-identification
status: accepted
steward: bss:role/tmlu-facilitator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/tmlu-needs-identification
graph_nodes: [bss:capability/tmlu-needs-identification]
sources: [bss:catalog/capability/tmlu-needs-identification, bss:catalog/specification/tmlu-needs-identification, bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, pt:catalog/policy/team-keeps-its-own-tmlu-records, bss:catalog/contract/tmlu-commitment-negotiation-support, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/technical/domain-models/journey-map.md, mgmt:rag/organizational-operating-model, ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 5), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 6), ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 13), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-065), ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-001), ontologies/management/domain-models/reviews/open-register-2/register-business-support.md (bss2-008)]
---

# TMLU needs identification: capability contract

Promises a team that asks for it support in identifying the needs its members' TMLUs must cover, and promises every team that the support decides no need, holds no TMLU record and is never a condition of a TMLU. It sits in TMLU facilitation. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for support | That the team wants support in identifying the needs its members' TMLUs must cover | Responsibilities & TMLUs of the team that asks, through Service request intake (steward survey, Coaching & Advice 4). Settled for a Product Team (`pt:role/tmlu-steward`) and for the Business Support Team (`bss:role/bss-tmlu-record-keeper`; steward survey, Coaching & Advice 6); for the Technical Team (`tech:role/tmlu-steward`) and the Management Team it arrives on the row TMLU facilitation to Responsibilities & TMLUs (decisions row bss-065; open question 5, closed) | no | always |
| What the team says about its needs | What members put forward about outcomes, responsibilities and dependencies | The team's members; it stays in the team and in the engagement. What TMLU facilitation may note of it is open (open question 3) | yes, where it concerns a named member | always |
| TMLU procedures | The procedures TMLU work follows; content not recorded | Governance (Management Team) | no | always |

Responsibilities already allocated are **not** an input: needs are identified before responsibilities are allocated and commitments negotiated (steward survey, Coaching & Advice 5).

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Support for the identification | The supported discussion itself | Responsibilities & TMLUs of the team that asked | no |
| Structure, prompts and a draft list of needs | Help for the team to use or leave; the team keeps the list | Responsibilities & TMLUs of the team that asked, which holds what it keeps | yes, where it concerns a named member |
| *Proposed.* That the support has ended | A fact about the support, never a need or anything said | Responsibilities & TMLUs of the team that asked; held in TMLU facilitation | Open: whether it names a member |

The list of needs is the team's, and so is every TMLU negotiated to cover it. Neither is held in Business Support.

## Preconditions

1. A team has asked for support in identifying the needs its members' TMLUs must cover (scenario "A team identifies the needs its members' TMLUs must cover, with support"; entry, "Starts when").
2. The TMLU procedures have reached TMLU facilitation from Governance (entry, "Rules it depends on"; context map, section 4, Management Team, "TMLU procedures | Into Business Support").

That first responsibilities have been allocated is not a precondition: needs come first (steward survey, Coaching & Advice 5).

## Guarantees

1. The team is supported, and the needs are those the team identified (scenario "A team identifies the needs its members' TMLUs must cover, with support").
2. Neither the facilitator nor AI decides what the team needs; structure, prompts and a draft list are offered and the team decides what is on the list, or uses none of the draft (scenario "The facilitator supports the process and decides no need").
3. The team keeps the list of needs, and a TMLU negotiated to cover them is in the team's own TMLU records; Business Support holds no TMLU record (scenarios "A team identifies the needs its members' TMLUs must cover, with support" and "Business Support holds no TMLU record").
4. What was said while the needs were identified stays behind the confidentiality wall (scenario "Business Support holds no TMLU record").
5. The support is never a condition of a TMLU: a team that does not ask identifies its needs in the team, and no approval from Business Support is needed (scenario "A team identifies its needs without asking for support").
6. Needs are identified before responsibilities are allocated and commitments negotiated, in every journey including a rebuilt team; consensus facilitation does not wait for the first TMLUs (scenario "Needs are identified before responsibilities are allocated"; steward survey, Coaching & Advice 5).
7. The Business Support Team's own needs identification proceeds, given by a Coaching & Advice member who is not party to the matter, or by an outside coach the team buys within its limits (scenario "The Business Support Team's own needs identification proceeds"; steward survey, Coaching & Advice 6).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No team has asked for support | `bss.not-ready.tmlu-needs-identification-not-requested` | Nothing is supported; the team's own work is unaffected | The team asks, or identifies its needs itself |
| The TMLU procedures have not reached TMLU facilitation | `bss.not-ready.tmlu-procedures-not-received` (exists) | No support starts on assumed procedures | Takes it to Governance (Management Team) |
| The facilitator, or AI, is asked to decide what the team needs | `bss.declined.tmlu-needs-stay-with-team` | No need is decided by Business Support | The team decides itself |
| Business Support is asked to keep, hold or supply a TMLU or its content | `bss.not-permitted.tmlu-record-not-held-in-business-support` (exists) | No TMLU record is held in Business Support | Goes to the team's own TMLU records |
| Another team, or the Management Team, asks what was said | `bss.not-permitted.coaching-content-behind-confidentiality-wall` | Nothing said is passed on | On escalation, asks for the steps already taken (`bss:capability/escalation-process-history`) |
| *Proposed.* The list of needs, or a note of it, is to be held in TMLU facilitation and it cannot be told whether that would be a TMLU record | `bss.undecided.tmlu-needs-list-held-outside-team` | Nothing of the list is held in Business Support | Raises the open question (open question 3) |
| The request comes from the Technical Team, or from the Management Team for one of its own members | none: the row exists (FINAL-SET.md, bss-065); `bss.undecided.tmlu-facilitation-for-team-without-link` is retired | Served through the row TMLU facilitation to Responsibilities & TMLUs (customer-supplier, advice only, no approval). Management Team members have TMLUs agreed by consensus (steward survey, Coaching & Advice 13) | Proceeds as for a Product Team (open question 5, closed) |
| *Proposed.* The request is to be recorded at intake as a request for a confidential service | `bss.undecided.confidential-request-record` (exists) | As that code states | Raises the open question |
| *Proposed.* The team withdraws or changes its request | `bss.undecided.service-request-withdrawn-or-changed` (exists) | As that code states | Raises the open question |

The two existing `tmlu-facilitation-…` codes were worded for a negotiation; their meaning would have to be widened to needs identification (reported in the run's notes).

## Rules enforced

- `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`: guarantees 2 and 3; errors `bss.declined.tmlu-needs-stay-with-team` and `bss.not-permitted.tmlu-record-not-held-in-business-support`.
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 4; error `bss.not-permitted.coaching-content-behind-confidentiality-wall`.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantee 3, for a Product Team.
- The TMLU procedures (Governance, Management Team): precondition 2. Not yet a catalog entry.
- Context-map design principle 2, "Enable, don't gate": guarantee 5. Not a catalog entry of its own.
- Steward survey, Coaching & Advice 5 and 6: guarantees 6 and 7.

## Related capabilities

Edges to capabilities of `bss:journey/new-member-onboarding` and `tech:journey/first-tmlu-agreement` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/tmlu-needs-identification` | precedes | `bss:capability/tmlu-commitment-negotiation-support` | The domain map lists TMLU facilitation's work as "identifying needs, negotiating commitments and the quarterly reviews"; the operating model (evidence) has "1. Identify team needs" before "2. Negotiate commitments". Mere order: a team may negotiate without either service (guarantee 5) |
| `bss:capability/tmlu-needs-identification` | precedes | `bss:capability/tmlu-negotiation` | Same sources; stage 3 before stage 5 of `bss:journey/new-member-onboarding` (open register 2, bss2-001). Mere order, and only where the team asks for the support |
| `bss:capability/tmlu-needs-identification` | precedes | `tech:capability/tmlu-negotiation` | Stage 1 before stage 2 of `tech:journey/first-tmlu-agreement`. Mere order, and only where the team asks |
| `bss:capability/tmlu-needs-identification` | precedes | `tech:capability/responsibility-allocation` | Needs are identified before responsibilities are allocated (steward survey, Coaching & Advice 5). Replaces the earlier `parallel_with`. Mere order, and only where the team asks for the support |
| `bss:capability/tmlu-needs-identification` | precedes | `bss:capability/responsibility-allocation` | The same decision, for `bss:journey/new-member-onboarding`: stage 3 (needs) before stage 4 (allocation of first responsibilities) (open register 2, bss2-001). Mere order, and only where the team asks |

## Links

- Capability entry: [`../capabilities/tmlu-needs-identification.md`](../capabilities/tmlu-needs-identification.md)
- Specification: [`../specifications/tmlu-needs-identification.feature`](../specifications/tmlu-needs-identification.feature)
- Rules: [`../policies/tmlu-facilitation-holds-no-tmlu-record.md`](../policies/tmlu-facilitation-holds-no-tmlu-record.md); [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md); [`../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md`](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md)
- Decisions: Business Support domain map, Decisions from review, "Who keeps TMLU records?" and "What is shared on escalation?"; Management domain map, Decisions from review, "Who owns the TMLU procedures?".
- Cross-domain contracts it relies on: [`tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md`](tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md) realizes the row to a Product Team; its "Exposed" table does not yet list needs identification (its open question 4). None is written yet for the rows to the Technical Team, the Management Team or the Business Support Team's own Responsibilities & TMLUs, though the rows are drawn (decisions row bss-065; Coaching & Advice 6). None exists for "TMLU procedures" from Governance; it is Governance's to write.

## Open questions

1. What may be recorded of a request at intake; the route is Service request intake (entry, open question 1).
2. How a need relates to a responsibility and to a TMLU commitment. The order is decided: needs first (steward survey, Coaching & Advice 5; entry, open question 2).
3. Whether the list of needs is a TMLU record, and what TMLU facilitation may note of it (entry, open question 3).
4. What a "need" is (entry, open question 4).
5. Closed: requests from the Technical Team and the Management Team arrive on the drawn row and are served as a Product Team's (decisions row bss-065; entry, open question 5). The Business Support Team's own case is settled (steward survey, Coaching & Advice 6).
6. What the TMLU procedures require of needs identification; precondition 2 can be checked only as "received" (entry, open question 6).
7. Whether needs are identified afresh for each new member (entry, open question 7).
8. AI in needs identification: the operating model's proposals are not decisions, and no law is in the RAG (entry, open question 8).
