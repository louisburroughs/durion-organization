---
id: bss:catalog/contract/legal-hold-requests
status: accepted
steward: bss:role/legal-hold-requester
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/legal-hold-requests
graph_nodes: [bss:capability/legal-hold-requests]
sources:
  - bss:catalog/capability/legal-hold-requests
  - bss:catalog/specification/legal-hold-requests
  - bss:catalog/policy/who-may-request-a-legal-hold
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/legal-advice-from-third-party-expert-service
  - bss:catalog/contract/legal-hold-handling
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 13)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (R-01, C-06)
---

# Legal hold requests: capability contract

Promises Records management & retention, and the matters the Legal domain advises on, that the Legal domain's legal hold requests rest on the third-party expert service's view of what a hold must cover, go directly to Records management & retention only once a person holding the Legal hold requester role has approved them, and are the Legal domain's own; and that the Legal domain asks for its holds to be lifted when the matter ends. Written for `bss:journey/legal-hold`, stage 1.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The matter | That a matter the Legal domain advises on makes records likely to be needed as evidence, and what it is | Regulatory & compliance advisory or Contract support, where the matter is advised on (graph: Regulatory advisor and Contract counsel contribute) | Open: yes where the matter concerns a person | always |
| *Proposed.* Where records are held | Which teams or subdomains hold the kinds of record the matter may need | Open: Data governance & stewardship and Privacy & data protection hold the data catalog and inventory (journey stage 2); no context-map row carries them here (open question 3) | no | when known |
| The outside service's view of what the hold must cover | Which records, systems and people a hold must cover | External party: third-party legal expert service (policy) | Open: yes where it names people | to make a request |
| The Legal hold requester's approval | That a person holding the role approved the request, or the request to lift, or did not | Legal hold requester | no | before anything goes to Records management & retention |
| That the matter has ended | That the matter the hold serves is over | Legal hold requester | no | to ask for lifting |
| The Compliance officer's judgement whether Accounting may be implicated | Whether Accounting "may be implicated" in a hold on finance records (R-27, K-11), judged and recorded in the hold request | Compliance officer (`mgmt:role/compliance-officer`, Management Team), on the two-way line between Regulatory & compliance advisory and Compliance (fifth open register, bss5-047) | no | for a hold on finance records (The Board, R-01, mgmt4-073, fourth open register) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The question put to the outside service | The matter and what is asked about it | External party: third-party legal expert service | Open: yes where the matter concerns a person (open question 4) |
| The legal hold request | That a matter needs records preserved, and which records, systems and people a hold must cover. What it must contain is Open (open question 1) | Records management & retention, by the context-map row "Legal hold requests" | Open: yes where it names people; once sent, held in Records management & retention |
| The request to lift the hold | That the matter has ended and the Legal domain asks for its hold to be lifted | Records management & retention | no |
| *Proposed.* The record of requests made | Each request and request to lift, the outside service's view behind it and the approval | Held in Regulatory & compliance advisory (*Proposed* shape) | Open: yes where a request names people |

## Preconditions

1. A matter the Legal domain advises on has been stated (`bss:journey/legal-hold-lifecycle`, trigger; scenario "What a hold must cover is the outside service's judgement, approved before the request goes", Given).
2. To make a request: the third-party expert service has returned its view of what the hold must cover (same scenario; `bss:catalog/policy/legal-advice-from-third-party-expert-service`).
3. The hold asked for is the Legal domain's own, not one for Disputes & claims or Compliance (scenario "Disputes & claims and Compliance request their own holds, not through Legal"; graph `relates_to` edges).
4. To ask for lifting: a hold the Legal domain requested is in place and the matter it serves has ended (scenario "The Legal domain asks for its hold to be lifted when the matter ends", Given).
5. For a hold on finance records: the Legal domain has first asked the Compliance officer, and the Compliance officer's judgement whether Accounting may be implicated is recorded in the hold request (The Board, R-01, mgmt4-073, fourth open register, 11 December 2026; draft; scenario "A hold on finance records carries the Compliance officer's judgement").

## Guarantees

1. No legal hold request and no request to lift goes to Records management & retention before a person holding the Legal hold requester role has approved it ("What a hold must cover is the outside service's judgement, approved before the request goes"; "The Legal domain asks for its hold to be lifted when the matter ends").
2. What a request says the hold must cover rests on the third-party expert service's view; the role approves it and gives no legal judgement of its own (same first scenario; policy, statement 1).
3. An approved request goes directly to Records management & retention, with no agreement needed from Disputes & claims or Compliance ("The Legal domain requests its own hold directly"; `bss:catalog/policy/who-may-request-a-legal-hold`, statement 1).
4. No request is made on behalf of Disputes & claims, Compliance or Tax & statutory filings ("Disputes & claims and Compliance request their own holds, not through Legal").
5. No record is preserved, kept or disposed of here; whether and what is placed is decided in Records management & retention and disposal is suspended by whoever holds the records ("A legal hold request preserves nothing itself"; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`).
6. A request to lift is made only once the matter has ended; the hold stays in place until the Records manager approves the release ("The Legal domain asks for its hold to be lifted when the matter ends"; `bss:catalog/contract/legal-hold-handling`, guarantee 6).
7. *Proposed.* Each request and request to lift, with the view and the approval behind it, can be read afterwards (Outputs; *Proposed* shape, no scenario covers it).
8. The Legal domain asks to lift only the holds it placed; only the requester that placed a hold may ask for its lifting (Data Management & Security 13; scenario "The Legal domain asks to lift only the holds it placed").
9. An urgent request may go before the third-party expert service's view, with the Legal hold requester's approval, and is confirmed or corrected once the view is given (Data Management & Security 13; scenario "An urgent hold is requested before the outside service's view and confirmed after"). Precondition 2 does not apply to an urgent request.
10. A Legal hold request on finance records goes to Records management & retention only with the Compliance officer's judgement recorded in it. The Legal domain does not judge whether Accounting may be implicated. Where it cannot be ruled out, the matter counts as implicated and the Records manager places the hold, and the records-to-preserve contract goes to Records management & retention (C-06); otherwise the Financial controller approves and places it. Who places the hold is decided outside this capability (The Board, R-01 and C-06, fourth open register, 11 December 2026; draft; scenario "A hold on finance records carries the Compliance officer's judgement").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No matter has been stated | `bss.not-ready.hold-matter-not-stated` | Nothing is put to the outside service and no request is drafted | States the matter, then asks again |
| A request is to be drafted and the outside service has not returned its view | `bss.not-ready.hold-scope-advice-not-returned` | No request is drafted on an assumed scope (guarantee 2) | Waits for the service |
| The outside service cannot deliver | `bss.provider-unavailable.legal-expert-service-not-delivered` | No request is made on the service's account | *Proposed:* Waits; or, where the hold is urgent, makes the request without the view and has it confirmed after (guarantee 9) |
| A request or a request to lift is to go without a person holding the Legal hold requester role approving it | `bss.not-permitted.hold-request-without-requester-approval` | Nothing reaches Records management & retention (guarantee 1) | Puts it before the Legal hold requester |
| The Legal hold requester does not approve the drafted request or request to lift | `bss.declined.hold-request-not-approved` | Nothing is sent; a hold already in place stays as it is | *Proposed:* Revises the draft with the outside service, or drops it |
| The Legal domain is asked to request a hold for Disputes & claims, Compliance or Tax & statutory filings | `bss.declined.hold-requested-directly-by-its-own-requester` | No request is made on their behalf (guarantee 4) | Disputes & claims and Compliance request directly; Tax & statutory filings through Compliance |
| This capability is asked to preserve, keep or dispose of records itself | `bss.declined.hold-carried-out-by-record-holder` | Nothing is preserved or disposed of here (guarantee 5) | Requests a hold; the holder carries it out |
| A hold request on finance records is to go and the Compliance officer's judgement whether Accounting may be implicated is not recorded in it | `bss.not-ready.finance-hold-implication-not-judged` | Nothing reaches Records management & retention (precondition 5, guarantee 10) | Asks the Compliance officer, then approves the request again |
| Lifting is to be asked for and the matter has not ended | `bss.not-ready.hold-matter-not-ended` | No request to lift is made; the hold stays in place (guarantee 6) | Asks again when the matter ends |
| *Proposed.* Lifting is asked for a hold that is not recorded | `bss.not-found.no-legal-hold-recorded` | Nothing is changed | Checks which hold is meant |
| Lifting is to be asked for a hold Disputes & claims or Compliance requested | `bss.not-permitted.lifting-hold-placed-by-another-requester` (replaces `bss.undecided.lifting-hold-placed-by-another-requester`) | No request to lift is made (guarantee 8) | Leaves the lifting to the requester that placed the hold |
| *Proposed.* A request is to name what it covers and what a request must contain is not recorded | `bss.undecided.legal-hold-request-content` | The request names the matter and the scope the service gave; nothing more is assumed | Stops and raises the open question where more is needed (open question 1) |
| *Proposed.* Where records are held must be learned from the data catalog or inventory | `bss.undecided.hold-scoping-inventory-handover` | No holder is assumed | Stops and raises the open question (open question 3) |
| *Proposed.* The matter identifies a person and something about it is to go to the outside service | `bss.undecided.personal-data-to-legal-expert-service` | Nothing identifying a person goes to the service | Stops and raises the open question (open question 4) |

## Rules enforced

- `bss:catalog/policy/who-may-request-a-legal-hold`: guarantees 3 and 4; precondition 3.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: guarantee 5; a request may reach anything Durion holds.
- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: precondition 2; guarantee 2.
- Scenario "What a hold must cover is the outside service's judgement, approved before the request goes": guarantee 1.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Legal hold requests | triggers | Legal hold handling (`bss:capability/legal-hold-handling`) | The Legal domain's request starts the placing of a hold, and its request to lift starts the release (journey stage 1; context-map row "Legal hold requests"; legal hold handling, precondition 1) |

Not reported: `Legal hold handling requires Legal hold requests`, because a hold may also be requested by Disputes & claims or Compliance, so handling's precondition does not hold only because of this capability. No edge with Data catalog maintenance or Personal data inventory (stage 2): the journey uses them to set what the hold covers in Records management & retention, and no row carries them to the Legal domain (open question 3).

## Links

- Capability entry: [`../capabilities/legal-hold-requests.md`](../capabilities/legal-hold-requests.md)
- Specification: [`../specifications/legal-hold-requests.feature`](../specifications/legal-hold-requests.feature)
- Rules: [`../policies/who-may-request-a-legal-hold.md`](../policies/who-may-request-a-legal-hold.md), [`../policies/retention-schedule-and-legal-holds-reach-everything.md`](../policies/retention-schedule-and-legal-holds-reach-everything.md), [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md)
- Decisions: Business Support domain map, Decisions from review, "Who may request a legal hold?", "How far do legal holds and the retention schedule reach?", "Is legal advice given in-house or by an outside expert service?"
- Cross-domain contracts it relies on: [`regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests.md`](regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests.md) (written in this run). Capability contract on the other side: [`legal-hold-handling.md`](legal-hold-handling.md).

## Open questions

1. What a request must contain, and what it may record about a person (entry, open question 1). Needs a privacy requirement from Privacy & data protection.
2. *Closed by Data Management & Security 13:* only the requester that placed a hold may ask to lift it (guarantee 8).
3. How the requester learns where records are held: no context-map row carries the data catalog or inventory to Regulatory & compliance advisory (entry, open question 3).
4. What may go to the outside service when a matter identifies a person, and whether it stays protected from disclosure (entry, open question 4; no source in the RAG).
5. *Partly closed by Data Management & Security 13:* an urgent hold may go without the service's view and be confirmed after (guarantee 9). What counts as urgent, and what follows a non-urgent hold the service cannot deliver a view on, stay open.
6. Whether anything comes back to the Legal domain once a hold is placed, widened or lifted (entry, open question 7).
7. What the law requires to be preserved, in the US (federal and the states involved) and in Canada: no source in the RAG (entry, open question 10).
