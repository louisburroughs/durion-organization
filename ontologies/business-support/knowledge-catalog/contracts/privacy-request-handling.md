---
id: bss:catalog/contract/privacy-request-handling
status: accepted
steward: bss:role/privacy-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/privacy-request-handling
graph_nodes: [bss:capability/privacy-request-handling]
sources:
  - bss:catalog/capability/privacy-request-handling
  - bss:catalog/specification/privacy-request-handling
  - bss:catalog/capability/breach-notification
  - bss:catalog/contract/records-production
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - mgmt:catalog/policy/compliance-leads-every-government-inquiry
  - mgmt:catalog/contract/government-inquiry-response
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 7)
---

# Privacy request handling: capability contract

Promises the Management Team's Compliance that, in a data protection authority's inquiry it leads, Privacy & data protection supplies the facts and records the Privacy officer has approved and does not answer the authority itself; and promises a person who asks about their personal data that the request is answered, that nothing is released or deleted before the Privacy officer approves it, and that what was done is recorded. Written for one journey: *Notifying a personal data breach* (`bss:journey/personal-data-breach-notification`, stage 6). It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The request for facts and records about a privacy matter | What Compliance asks Privacy & data protection to supply for an authority's inquiry | Compliance officer (Management Team). Open: no context-map row carries it (open question 2) | Open: yes where it names a person | for an inquiry |
| The breach record | The notification decision, its reasons and the notices sent | Privacy & data protection (`bss:capability/breach-notification`, same subdomain) | no, unless a notice names a person | when the inquiry follows a breach |
| A person's request | What a person asks about their personal data (to see, correct, delete, move or stop its use), and who asks | The person, directly or through a customer (trigger of `bss:journey/privacy-request-handling`). Open: routing when Durion holds the data for a business customer (open question 5) | yes | for a person's request |
| Where the data is held | Which products, processes and records hold data of that kind | Personal data inventory (same subdomain); Data steward, through the data catalog (graph) | no | always |
| The retained records | Records kept under the retention schedule that the inquiry or request needs | Records manager (Records management & retention, same domain; graph) | yes where they concern a person | when retained records are needed |
| The legal hold status | Whether a legal hold covers the records | Records management & retention (Legal hold handling; stage 4 of `bss:journey/privacy-request-handling`) | no | before a deletion |
| *Proposed.* The law that applies | Which legal constraints apply to the request or the inquiry | Regulatory & compliance advisory (Legal constraint explanation). Open: the US states and Canadian provinces involved are not recorded (open question 6) | Open | Open |
| The Privacy officer's approval | That the release or deletion is approved | Privacy officer | no | before any release or deletion |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The facts and records for the inquiry | What Privacy & data protection supplies about the privacy matter, as approved | Compliance (Management Team), Compliance officer. Open: no context-map row (open question 2) | yes where they concern a person |
| The response to the person | The answer to the person's request | The person | yes |
| The action asked of a holder | The correction or deletion a holder is to carry out | Whoever holds the data. Open: no context-map row to holders in other teams (open question 7) | yes |
| The record of what was done | What was supplied or answered, what was approved and what action was taken | Held in Privacy & data protection | yes |

## Preconditions

1. For an inquiry: the inquiry is led from Compliance and Compliance has asked for the facts and records (scenario "An authority's inquiry is led from Compliance and Privacy & data protection supplies the facts", Given and When; `mgmt:catalog/policy/compliance-leads-every-government-inquiry`, points 1 and 2).
2. Before anything about a person is released or any data deleted: the Privacy officer has approved it (scenario "Nothing about a person is released until the Privacy officer approves it"; graph mode reason).
3. Before a deletion: the request has been checked against legal holds (scenario "Data under a legal hold is not deleted"; stage 4 of `bss:journey/privacy-request-handling`).
4. For a person's request: the data has been found (scenario "A person's request is answered and what was done is recorded", Given). How the person's identity and the law that applies are verified is open (open question 6).

## Guarantees

1. In an authority's inquiry led from Compliance, Privacy & data protection supplies the facts and records to Compliance, and does not answer the authority itself; Compliance remains the single point of contact ("An authority's inquiry is led from Compliance and Privacy & data protection supplies the facts"; Management policy, points 1 and 2).
2. Nothing about a person is released and nothing is deleted until the Privacy officer has approved it; *Proposed:* AI finds the data and drafts only ("Nothing about a person is released until the Privacy officer approves it"; graph mode reason, candidate).
3. Retained records are retrieved by the Records manager; company records an inquiry calls for are found and handed over in Records production, not here ("Retained records are retrieved by the Records manager"; `bss:catalog/contract/records-production`).
4. A person's request is answered, a correction or deletion is carried out by whoever holds the data, and what was done is recorded ("A person's request is answered and what was done is recorded").
5. Data under a legal hold is not deleted while the hold applies ("Data under a legal hold is not deleted"; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`).
6. *Proposed.* No law is assumed: where the jurisdiction of a person or of an authority is not known, the question is raised rather than a rule applied (*Proposed* shape; no scenario covers it).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Privacy & data protection is to answer a data protection authority directly in an inquiry led from Compliance, a follow-up after a breach notice included (Data Management & Security 7) | `bss.not-permitted.privacy-inquiry-answered-through-compliance` (*new*) | Nothing goes to the authority from Privacy & data protection (guarantee 1) | Supplies the facts and records to Compliance |
| *Proposed.* Facts and records are to go to Compliance and no context-map row carries them | `bss.undecided.privacy-inquiry-facts-handover` (*new*) | Nothing is handed over on an assumed link | Stops and raises the open question (open question 2) |
| Something drafted is to be released, or data deleted, and the Privacy officer has not approved it | `bss.not-ready.privacy-release-not-approved` (*new*) | Nothing is released or deleted (guarantee 2) | Takes the draft to the Privacy officer |
| *Proposed.* The Privacy officer declines a drafted release, response or deletion | `bss.declined.privacy-release-not-accepted` (*new*) | Nothing is released or deleted | Has it drafted again |
| A deletion is asked for and a legal hold covers the records | `bss.declined.records-under-legal-hold` | The records are not deleted (guarantee 5) | Waits for the hold to be lifted; the person is answered (what the answer says is open) |
| *Proposed.* A person's request concerns data Durion holds for a business customer and the routing rule is not set | `bss.undecided.privacy-request-routing` (*new*) | The request is not answered or refused on an assumption | Stops and raises the open question (open question 5) |
| *Proposed.* The answer depends on a US state or Canadian province that is not listed | `bss.undecided.jurisdictions-involved-not-listed` | No state or province is assumed (guarantee 6) | Stops and raises the open question (open question 6) |
| *Proposed.* A correction or deletion is to be asked of a holder in another team and no context-map row carries it | `bss.undecided.privacy-request-action-route` (*new*) | No action is asked over an assumed link | Stops and raises the open question (open question 7) |
| *Proposed.* A request or its record asked about does not exist | `bss.not-found.no-privacy-request-recorded` (*new*) | Nothing is changed | Checks which request or inquiry is meant |

## Rules enforced

- `mgmt:catalog/policy/compliance-leads-every-government-inquiry`, points 1 and 2: precondition 1, guarantee 1 and the `not-permitted` error.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: precondition 3, guarantees 4 and 5.
- *Proposed.* The graph's mode (AI-led and human-approved, candidate): precondition 2 and guarantee 2.
- *Proposed.* `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: not applied here; it governs Compliance's response to the authority (*Proposed* reading).
- No external constraint is enforced: no law on a person's rights or an authority's inquiry is in the RAG.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Breach notification (`bss:capability/breach-notification`) | precedes | Privacy request handling | Stage 5 (delivery of notices) before stage 6 (follow-up of authority questions); the breach record is an input but no precondition rests on it |
| Privacy request handling | precedes | Government inquiry response (`mgmt:capability/government-inquiry-response`) | Order only: facts and records are supplied before Compliance responds. That contract's precondition 3 rests on what the subject's owner supplies, but no context-map row carries it from Privacy & data protection, so `requires` is not reported |
| Privacy request handling | parallel_with | Records production (`bss:capability/records-production`) | Both at stage 6 for the same inquiry: retained records reach this capability through the Records manager while company records called for are produced there (graph contributing role; guarantee 3) |

## Links

- Capability entry: [`../capabilities/privacy-request-handling.md`](../capabilities/privacy-request-handling.md)
- Specification: [`../specifications/privacy-request-handling.feature`](../specifications/privacy-request-handling.feature)
- Rules: [`../../../management/knowledge-catalog/policies/compliance-leads-every-government-inquiry.md`](../../../management/knowledge-catalog/policies/compliance-leads-every-government-inquiry.md), [`../policies/retention-schedule-and-legal-holds-reach-everything.md`](../policies/retention-schedule-and-legal-holds-reach-everything.md), [`../../../management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md`](../../../management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md)
- Decisions: Management domain map, Decisions from review, "Who leads when a government agency opens an inquiry or audit?"; Business Support domain map, Decisions from review, "How far do legal holds and the retention schedule reach?"
- Cross-domain contracts it relies on: none written. The two maps carry "privacy obligations", two-way, between Privacy & data protection and Compliance; whether that row carries facts and records for an inquiry is not recorded, so no cross-domain contract was written for it. No contract exists for the Data protection authorities row.

## Open questions

1. Decided (Business Support steward survey, Data Management & Security 7; confirmed 10 December 2026 under The Board's point 16): an authority's later inquiries after a breach notice are led from Compliance, with Privacy & data protection supplying the facts, so they fall under guarantee 1 and `bss.undecided.authority-follow-up-route` is no longer raised (entry, open question 1; The Board, round 5c, 15 December 2026, B3). Closed.
2. The route for facts and records to Compliance (entry, open question 2).
3. What may go to Compliance about a person, and whether it is reviewed for personal data first (entry, open question 3).
4. The approving role: read as the Privacy officer (entry, open question 4).
5. Requests about data held for a business customer (entry, open question 5).
6. Jurisdictions, and how identity and the law that applies are verified (entry, open question 6).
7. The route to holders in other teams (entry, open question 7).
8. What the record holds, who may read it, how long it is kept (entry, open question 8).
9. What a person is told when a legal hold prevents a deletion: no source says.
10. What the law requires, in the US (federal and the states involved) and in Canada: no source in the RAG (entry, Evidence).
