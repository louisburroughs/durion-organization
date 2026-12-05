---
id: bss:catalog/contract/tmlu-needs-identification
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/tmlu-needs-identification
graph_nodes: [bss:capability/tmlu-needs-identification]
sources: [bss:catalog/capability/tmlu-needs-identification, bss:catalog/specification/tmlu-needs-identification, bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record, bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall, pt:catalog/policy/team-keeps-its-own-tmlu-records, bss:catalog/contract/tmlu-commitment-negotiation-support, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/technical/domain-models/journey-map.md, mgmt:rag/organizational-operating-model]
---

# TMLU needs identification: capability contract

Promises a team that asks for it support in identifying the needs its members' TMLUs must cover, and promises every team that the support decides no need, holds no TMLU record and is never a condition of a TMLU. It sits in TMLU facilitation. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for support | That the team wants support in identifying the needs its members' TMLUs must cover | Responsibilities & TMLUs of the team that asks. Settled for a Product Team (`pt:role/tmlu-steward`, candidate); for the Business Support Team (`bss:role/bss-tmlu-record-keeper`) and the Technical Team (`tech:role/tmlu-steward`) no context-map row carries it (open question 5). How the request arrives is open (open question 1) | no | always |
| What the team says about its needs | What members put forward about outcomes, responsibilities and dependencies | The team's members; it stays in the team and in the engagement. What TMLU facilitation may note of it is open (open question 3) | yes, where it concerns a named member | always |
| The responsibilities already allocated | That responsibilities have been allocated to the member, where they have | Responsibilities & TMLUs of the team, which holds it | yes | Open: the journeys differ on whether allocation comes first (open question 2) |
| TMLU procedures | The procedures TMLU work follows; content not recorded | Governance (Management Team) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Support for the identification | The supported discussion itself | Responsibilities & TMLUs of the team that asked | no |
| Structure, prompts and a draft list of needs | Help for the team to use or leave; the team keeps the list | Responsibilities & TMLUs of the team that asked, which holds what it keeps | yes, where it concerns a named member |
| That the support has ended | A fact about the support, never a need or anything said | Responsibilities & TMLUs of the team that asked; held in TMLU facilitation | Open: whether it names a member |

The list of needs is the team's, and so is every TMLU negotiated to cover it. Neither is held in Business Support.

## Preconditions

1. A team has asked for support in identifying the needs its members' TMLUs must cover (scenario "A team identifies the needs its members' TMLUs must cover, with support"; entry, "Starts when").
2. The TMLU procedures have reached TMLU facilitation from Governance (entry, "Rules it depends on"; context map, section 4, Management Team, "TMLU procedures | Into Business Support").

That first responsibilities have been allocated is not a precondition any source states (open question 2).

## Guarantees

1. The team is supported, and the needs are those the team identified (scenario "A team identifies the needs its members' TMLUs must cover, with support").
2. Neither the facilitator nor AI decides what the team needs; structure, prompts and a draft list are offered and the team decides what is on the list, or uses none of the draft (scenario "The facilitator supports the process and decides no need").
3. The team keeps the list of needs, and a TMLU negotiated to cover them is in the team's own TMLU records; Business Support holds no TMLU record (scenarios "A team identifies the needs its members' TMLUs must cover, with support" and "Business Support holds no TMLU record").
4. What was said while the needs were identified stays behind the confidentiality wall (scenario "Business Support holds no TMLU record").
5. The support is never a condition of a TMLU: a team that does not ask identifies its needs in the team, and no approval from Business Support is needed (scenario "A team identifies its needs without asking for support").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No team has asked for support | `bss.not-ready.tmlu-needs-identification-not-requested` | Nothing is supported; the team's own work is unaffected | The team asks, or identifies its needs itself |
| The TMLU procedures have not reached TMLU facilitation | `bss.not-ready.tmlu-procedures-not-received` (exists) | No support starts on assumed procedures | Takes it to Governance (Management Team) |
| The facilitator, or AI, is asked to decide what the team needs | `bss.declined.tmlu-needs-stay-with-team` | No need is decided by Business Support | The team decides itself |
| Business Support is asked to keep, hold or supply a TMLU or its content | `bss.not-permitted.tmlu-record-not-held-in-business-support` (exists) | No TMLU record is held in Business Support | Goes to the team's own TMLU records |
| Another team, or the Management Team, asks what was said | `bss.not-permitted.coaching-content-behind-confidentiality-wall` | Nothing said is passed on | On escalation, asks for the steps already taken (`bss:capability/escalation-process-history`) |
| The list of needs, or a note of it, is to be held in TMLU facilitation and it cannot be told whether that would be a TMLU record | `bss.undecided.tmlu-needs-list-held-outside-team` | Nothing of the list is held in Business Support | Raises the open question (open question 3) |
| It must be known whether needs are identified before or after responsibilities are allocated | `bss.undecided.tmlu-needs-and-responsibility-allocation-order` | Nothing is assumed about the order | Raises the open question (open question 2) |
| The request is for needs identification inside the Business Support Team itself | `bss.undecided.tmlu-facilitation-of-own-team` (exists) | Open | Raises the open question (open question 5) |
| The request comes from the Technical Team, for which no context-map row carries TMLU facilitation | `bss.undecided.tmlu-facilitation-for-team-without-link` (exists) | Open | Raises the open question (open question 5) |
| The request comes from the Management Team for one of its own members | `mgmt.undecided.management-tmlu-not-ratified` (exists) | No support starts on an unratified TMLU | Raises the open question (Management domain map, open question 2) |
| The request is to be recorded at intake as a request for a confidential service | `bss.undecided.confidential-request-record` (exists) | As that code states | Raises the open question |
| The team withdraws or changes its request | `bss.undecided.service-request-withdrawn-or-changed` (exists) | As that code states | Raises the open question |

The two existing `tmlu-facilitation-…` codes were worded for a negotiation; their meaning would have to be widened to needs identification (reported in the run's notes).

## Rules enforced

- `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`: guarantees 2 and 3; errors `bss.declined.tmlu-needs-stay-with-team` and `bss.not-permitted.tmlu-record-not-held-in-business-support`.
- `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`: guarantee 4; error `bss.not-permitted.coaching-content-behind-confidentiality-wall`.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantee 3, for a Product Team.
- The TMLU procedures (Governance, Management Team): precondition 2. Not yet a catalog entry.
- Context-map design principle 2, "Enable, don't gate": guarantee 5. Not a catalog entry of its own.

## Related capabilities

Edges to capabilities of `bss:journey/new-member-onboarding` and `tech:journey/first-tmlu-agreement` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/tmlu-needs-identification` | precedes | `bss:capability/tmlu-commitment-negotiation-support` | The domain map lists TMLU facilitation's work as "identifying needs, negotiating commitments and the quarterly reviews"; the operating model (evidence) has "1. Identify team needs" before "2. Negotiate commitments". Mere order: a team may negotiate without either service (guarantee 5) |
| `bss:capability/tmlu-needs-identification` | precedes | `bss:capability/tmlu-negotiation` | Same sources; both are in stage 4 of `bss:journey/new-member-onboarding`. Mere order, and only where the team asks for the support |
| `bss:capability/tmlu-needs-identification` | precedes | `tech:capability/tmlu-negotiation` | Stage 1 before stage 2 of `tech:journey/first-tmlu-agreement`. Mere order, and only where the team asks |
| `bss:capability/tmlu-needs-identification` | parallel_with | `tech:capability/responsibility-allocation` | Both are in stage 1, "Identification of the responsibilities to offer", of `tech:journey/first-tmlu-agreement`; no source makes either a precondition of the other |

No edge to `bss:capability/responsibility-allocation` is reported: `bss:journey/new-member-onboarding` puts it a stage earlier, the Technical Team's journey puts the two side by side and the operating model (evidence) puts needs first (open question 2).

## Links

- Capability entry: [`../capabilities/tmlu-needs-identification.md`](../capabilities/tmlu-needs-identification.md)
- Specification: [`../specifications/tmlu-needs-identification.feature`](../specifications/tmlu-needs-identification.feature)
- Rules: [`../policies/tmlu-facilitation-holds-no-tmlu-record.md`](../policies/tmlu-facilitation-holds-no-tmlu-record.md); [`../policies/coaching-content-stays-behind-confidentiality-wall.md`](../policies/coaching-content-stays-behind-confidentiality-wall.md); [`../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md`](../../../product-team/knowledge-catalog/policies/team-keeps-its-own-tmlu-records.md)
- Decisions: Business Support domain map, Decisions from review, "Who keeps TMLU records?" and "What is shared on escalation?"; Management domain map, Decisions from review, "Who owns the TMLU procedures?".
- Cross-domain contracts it relies on: [`tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md`](tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md) realizes the row to a Product Team; its "Exposed" table does not yet list needs identification (its open question 4). None exists for the Technical Team or for the Business Support Team's own Responsibilities & TMLUs, where no context-map row exists. None exists for "TMLU procedures" from Governance; it is Governance's to write.

## Open questions

1. How a request for TMLU facilitation arrives, and what may be recorded of it at intake (entry, open question 1).
2. Whether needs are identified before or after responsibilities are allocated, and how a need relates to a responsibility and to a TMLU commitment (entry, open question 2).
3. Whether the list of needs is a TMLU record, and what TMLU facilitation may note of it (entry, open question 3).
4. What a "need" is (entry, open question 4).
5. Requests from the Technical Team, the Management Team and the Business Support Team itself (entry, open question 5).
6. What the TMLU procedures require of needs identification; precondition 2 can be checked only as "received" (entry, open question 6).
7. Whether needs are identified afresh for each new member (entry, open question 7).
8. AI in needs identification: the operating model's proposals are not decisions, and no law is in the RAG (entry, open question 8).
