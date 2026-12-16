---
id: bss:catalog/contract/records-production
status: accepted
steward: bss:role/records-manager
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/records-production
graph_nodes: [bss:capability/records-production]
sources:
  - bss:catalog/capability/records-production
  - bss:catalog/specification/records-production
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/contract/legal-hold-handling
  - mgmt:catalog/policy/compliance-leads-every-government-inquiry
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
---

# Records production: capability contract

Promises Compliance, when it leads a government inquiry or audit, that the company records it asks for are found and handed to it only with the Records manager's approval, that nothing goes to the agency from here, and that a record of exactly what was handed over is kept. Written for one journey: responding to a government inquiry or audit (`mgmt:journey/government-inquiry-response`, stage 3).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The production request | That a government inquiry or audit Compliance leads calls for company records, and which records. What a request must hold is not recorded (open question 6) | Compliance (Management Team), Compliance officer. Open: no context-map row carries it (open question 1) | Open: yes where the request names a person whose records are called for; held in Compliance and, once received, in Records management & retention | always |
| That access to the restricted records is granted | That time-limited access to the restricted repository holding a record called for has been granted | Identity & access management (same domain), Access administrator (graph) | no | when a record called for is held in a restricted repository |
| *Proposed.* The Records manager's approval of the hand-over | That the Records manager approved the proposed hand-over, or did not | Records manager | no | before a hand-over |
| *Proposed.* Advice on what must and need not be handed over | What the law obliges Durion to produce and what it may withhold | Regulatory & compliance advisory (Legal domain), graph | no | Open: whether it is needed before every hand-over is not recorded (open question 4) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The proposed hand-over | Which records were found and are put forward to be handed over, and which records called for were not found | Records manager | yes where the records concern a person |
| The records handed over | The company records the inquiry calls for | Compliance (Management Team), Compliance officer. Open: no context-map row carries it (open question 1) | yes where the records hold personal data; the records stay held where they were held, and Compliance holds what it received |
| The record of the hand-over | Exactly what was handed over; *Proposed:* to whom, for which request, and the approval | Held in Records management & retention; *Proposed:* readable by the Records manager and, Open, the requester | Open: yes where it names a person; what it holds is not recorded (open question 6) |

No record itself is written into this ontology repository. This file names kinds of fact only and holds no personal data.

## Preconditions

1. A production request has been received from Compliance for a government inquiry or audit it leads (entry, Starts when; Management domain map, Decisions from review; scenario "Records are handed over only once the Records manager has approved the hand-over", Given).
2. Where a record called for is held in a restricted repository: access to it has been granted in Identity & access management (`bss:catalog/policy/access-follows-access-policy`; scenario "A record in a restricted repository is reached only with access granted in Identity & access management").
3. *Proposed.* To approve a hand-over: the records found have been assembled into a proposed hand-over (scenario "Records are handed over only once the Records manager has approved the hand-over", Given).
4. To read the record of a hand-over: the hand-over is recorded (scenario "A record is kept of exactly what was handed over").

## Guarantees

1. *Proposed.* Nothing is handed over until the Records manager has approved that hand-over ("Records are handed over only once the Records manager has approved the hand-over").
2. For a government inquiry or audit, the records are handed to Compliance; nothing is handed to a government agency from Records management & retention ("Records for a government inquiry go to Compliance and never to the agency").
3. A record of exactly what was handed over is kept in Records management & retention and can be read afterwards ("A record is kept of exactly what was handed over").
4. A hand-over lifts no legal hold and disposes of no record; the retention schedule and any hold go on reaching the records (same scenario; `bss:catalog/contract/legal-hold-handling`, guarantees 4 and 6).
5. A record in a restricted repository is reached only with access granted in Identity & access management under the access policy; no access is granted here ("A record in a restricted repository is reached only with access granted in Identity & access management").
6. *Proposed.* A record called for that is not found in the retained records and restricted repositories is reported as not found; it is not collected from another holder on an assumed route (*Proposed* shape, no scenario covers it; entry, open question 3).
7. What must and need not be handed over is not judged here (entry, Exceptions).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A hand-over is proposed and the Records manager has not yet approved it | `bss.not-ready.records-hand-over-not-approved` | Nothing is handed over (guarantee 1) | Waits for the approval |
| *Proposed.* The Records manager does not accept the proposed hand-over | `bss.declined.records-hand-over-not-accepted` | Nothing is handed over; the request stays open | Proposes a changed hand-over |
| A hand-over for a government inquiry or audit is asked to go to anyone other than Compliance, including the agency itself | `bss.not-permitted.records-hand-over-not-to-compliance` | Nothing is handed over (guarantee 2) | Takes the request to Compliance, the single point of contact |
| A record called for is held in a restricted repository and access to it has not been granted | `bss.not-ready.restricted-record-access-not-granted` | The record is not reached and not put in a proposed hand-over (guarantee 5) | Asks for the access in Identity & access management |
| *Proposed.* No record called for is found in the retained records and restricted repositories | `bss.not-found.no-records-found-for-production-request` | Nothing is proposed as found; the request is answered as not found (guarantee 6) | Compliance asks the subdomain that knows the subject |
| A hand-over named for reading is not recorded | `bss.not-found.no-records-hand-over-recorded` | Nothing is changed | Checks which hand-over is meant |
| *Proposed.* A record called for is held by another team or subdomain and no route to collect it is defined | `bss.undecided.records-collection-from-other-holders` | The record is not collected by assumption (guarantee 6) | Stops and raises the open question (open question 3) |
| *Proposed.* A production request, or the records, is to pass between Compliance and Records management & retention and no hand-over is defined | `bss.undecided.records-production-handover-message` | The approval is recorded; nothing is reported as handed over | Stops and raises the open question (open question 1) |
| *Proposed.* A production request comes from anyone other than Compliance, Disputes & claims or Governance | `bss.undecided.records-production-requester` | Nothing is searched for or proposed | Stops and raises the open question (open question 7) |
| *Proposed.* It is asked whether a review for personal data, or legal advice, must come before a hand-over | `bss.undecided.review-before-records-hand-over` | No hand-over is reported as reviewed or advised on | Stops and raises the open question (open questions 4 and 5) |

`bss.declined.records-under-legal-hold` (existing) is not raised here: a hold suspends disposal, not production.

## Rules enforced

- Management domain map, Decisions from review, "Who leads when a government agency opens an inquiry or audit?": precondition 1; guarantee 2 and its error. Policy: `mgmt:catalog/policy/compliance-leads-every-government-inquiry`.
- `bss:catalog/policy/access-follows-access-policy`: precondition 2; guarantee 5 and its error.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: guarantee 4; the records called for may be held by other holders (guarantee 6).
- The graph's mode (AI-led and human-approved, candidate): guarantee 1.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Records production | requires | Government inquiry response (`mgmt:capability/government-inquiry-response`) | Precondition 1 holds only because Compliance, leading the inquiry, asks for the records (decision; graph: Compliance is "lead of the inquiry ... destination of the records"). No context-map row carries the request (open question 1) |
| Legal hold handling (`bss:capability/legal-hold-handling`) | precedes | Records production | Stage 2 comes before stage 3; the journey's outcome is that the records were "preserved and produced". Mere order: no precondition here rests on a hold |
| Records production | parallel_with | Tax assessment handling (`mgmt:capability/tax-assessment-handling`) | Both are used at stage 3; no source orders them |
| Records production | parallel_with | Employee record keeping (`mgmt:capability/employee-record-keeping`) | Both are used at stage 3; no source orders them |

Not reported, because the sources do not show it: any edge with Legal constraint explanation (stage 4; the capability's own journey places the advice before the search, this journey after the gathering, open question 5); any edge with Outbound disclosure compliance check (stage 5), which checks what Compliance sends to the agency, not what is handed over here.

## Links

- Capability entry: [`../capabilities/records-production.md`](../capabilities/records-production.md)
- Specification: [`../specifications/records-production.feature`](../specifications/records-production.feature)
- Rules: [`../policies/access-follows-access-policy.md`](../policies/access-follows-access-policy.md), [`../policies/retention-schedule-and-legal-holds-reach-everything.md`](../policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Management domain map, Decisions from review, "Who leads when a government agency opens an inquiry or audit?"; Business Support and Management domain maps, "How far do legal holds and the retention schedule reach?"
- Cross-domain contracts it relies on: none. No context-map row carries a production request into Records management & retention or the records out to Compliance (open question 1). Inside the domain, the row from Identity & access management ("access to restricted records") links two subdomains of one domain.

## Open questions

1. No context-map row carries the production request or the records between Compliance and Records management & retention (entry, open question 1). Needs agreement from `mgmt-risk-compliance`.
2. Which records come through this capability and which the subject's owner supplies to Compliance directly (entry, open question 2). Needs agreement from `mgmt-risk-compliance`.
3. How records held by other holders are collected (entry, open question 3).
4. Whether a review for personal data must come before every hand-over (entry, open question 4). Needs a privacy requirement from Privacy & data protection (same domain).
5. Whether advice from Regulatory & compliance advisory comes before a hand-over (entry, open question 5).
6. What a production request and the record of a hand-over contain, including what they record about a person, who may read the record and how long it is kept (entry, open question 8).
7. Who may make a production request. The capability's own journey names Compliance, Disputes & claims and Governance in its trigger (candidate); no decision or policy lists the requesters, unlike legal holds.
8. Whether more than the Records manager's approval is needed, and what happens when the Records manager and Compliance disagree (entry, open question 6).
9. How the time-limited access is asked for, how long it lasts and how it is removed (entry, open question 9).
10. What the law requires to be produced, in what time and form, in the US (federal and the states involved) and in Canada: no source in the RAG (entry, open question 11).
