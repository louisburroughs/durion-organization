---
id: bss:catalog/capability/privacy-request-handling
status: accepted
steward: bss:role/privacy-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/privacy-request-handling]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security, Privacy & data protection; Decisions from review, how far legal holds and the retention schedule reach)
  - ontologies/business-support/domain-models/context-map.md (section 3, Data protection authorities; section 4, Management Team, privacy obligations)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, who leads when a government agency opens an inquiry or audit)
  - ontologies/business-support/domain-models/journey-map.md (Notifying a personal data breach, stage 6; Answering an individual's request about their personal data)
  - ontologies/business-support/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/compliance-leads-every-government-inquiry
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/capability/breach-notification
  - bss:catalog/capability/records-production
---

# Privacy request handling

Handles requests from individuals about their personal data, and supplies the facts and records when an inquiry from a data protection authority is led from Compliance (graph description, candidate).

This entry is written for one journey: *Notifying a personal data breach* (`bss:journey/personal-data-breach-notification`, stage 6, "Follow-up of authority questions"). There, once notices have been delivered, questions from an authority are followed up: Privacy & data protection supplies the facts and records, Compliance leads, and Records production finds and hands over company records. The handling of an individual's own request (`bss:journey/privacy-request-handling`) is covered only as far as the graph and that journey's recorded stages reach.

This entry states no law. No source in the RAG covers a person's rights over their personal data or an authority's powers of inquiry, in any jurisdiction (see Evidence).

## Where it sits

Privacy & data protection subdomain, Data Management & Security domain, Business Support Team (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to the Management Team's Compliance, "lead of an authority's inquiry; the single point of contact". The Management Team's decision is that Compliance always leads a government inquiry, on any subject including privacy, and that the subdomain that knows the subject supplies the facts and records ([policy](../../../management/knowledge-catalog/policies/compliance-leads-every-government-inquiry.md), points 1 and 2). The Business Support context map also has "Data protection authorities | Privacy & data protection | notifications, inquiries | Two-way"; how the two fit is open (open question 1).

## Roles

- Accountable: Privacy officer (`bss:role/privacy-officer`).
- Contributing: Records manager (`bss:role/records-manager`), "Retrieval of retained records for an individual's request or an authority's inquiry"; Data steward (`bss:role/data-steward`), "Location of the individual's data through the business data catalog".
- At this journey's stage 6 the Compliance officer (`mgmt:role/compliance-officer`, Management Team) is also named, through Government inquiry response.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason: "AI can find the data and draft the response; a role approves each release or deletion of personal data." The approving role is read as the Privacy officer, the accountable role (*Proposed*; the reason says "a role").

## Starts when

- For an authority's inquiry: a data protection authority's inquiry is led from Compliance and Compliance asks Privacy & data protection for the facts and records (graph description; policy point 2).
- In this journey: after notices have been delivered (stage 5), an authority asks questions about the breach (stage 6). Whether every such question is an "inquiry" in the sense of the Compliance policy is not recorded (open question 1).
- For an individual: "A person asks to see, correct, delete, move or stop the use of their personal data, directly or through a customer" (trigger of `bss:journey/privacy-request-handling`, candidate).

## Ends when

- For an authority's inquiry: the facts and records the Privacy officer has approved for release have been supplied to Compliance, and what was supplied is recorded. Compliance responds to the authority.
- For an individual: "The request is answered within the law that applies, and what was done is recorded" (outcome of `bss:journey/privacy-request-handling`, candidate).

## Exceptions

Settled by a recorded source:

- **Compliance leads an authority's inquiry and is the single point of contact**; Privacy & data protection supplies the facts and records and does not answer the authority itself (graph description and edge; [Management policy](../../../management/knowledge-catalog/policies/compliance-leads-every-government-inquiry.md), points 1 and 2).
- **Nothing about a person is released and nothing deleted until a role approves it**; AI finds the data and drafts (graph mode reason, candidate).
- **Retained records are retrieved by the Records manager** (graph, contributing role). Company records called for by an inquiry are found and handed over in [Records production](records-production.md), which sits beside this capability at stage 6.
- **Action on a person's data is taken by whoever holds it** (stage 5 of `bss:journey/privacy-request-handling`, "Action by whoever holds the data"; [policy](../policies/retention-schedule-and-legal-holds-reach-everything.md), point 2, for the same pattern on retention).
- **Data under a legal hold is not deleted while the hold applies** (stage 4 of `bss:journey/privacy-request-handling`, "Check against legal holds and retention"; [policy](../policies/retention-schedule-and-legal-holds-reach-everything.md)).

Not settled; each is an open question:

- Whether an authority's follow-up questions after a breach notice go through Compliance as an inquiry, or are answered from Privacy & data protection under the Data protection authorities row.
- Where Durion processes data on a business customer's behalf, whether a person's request is the customer's to answer (gap in `bss:journey/privacy-request-handling`, stage 1).
- Which law applies to a person or to an authority: the US states and Canadian provinces involved are not recorded (gap in the same journey, stage 2; gap in `bss:journey/personal-data-breach-notification`, stage 2).
- How facts and records reach Compliance, and how an action reaches a holder in another team: no context-map row carries either.

## Rules it depends on

- [Compliance leads every government inquiry or audit as the single point of contact](../../../management/knowledge-catalog/policies/compliance-leads-every-government-inquiry.md) (Management Team, draft), points 1 and 2. Its own open question asks how point 1 fits a privacy inquiry; needs agreement from `mgmt-risk-compliance`.
- [What leaves the company passes the disclosure gate](../../../management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft): applies to Compliance's response, not to what Privacy & data protection supplies to Compliance inside Durion (*Proposed* reading).
- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- [Privacy requirements are published once, for every team](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft). No requirement on handling a person's request is written.

## Used by

- `bss:journey/personal-data-breach-notification`, stage 6, "Follow-up of authority questions", beside Government inquiry response (`mgmt:capability/government-inquiry-response`) and Records production (`bss:capability/records-production`).
- Also, per the graphs and not covered by this entry: `bss:journey/privacy-request-handling` (1, 2 and 6), `mgmt:journey/employee-hr-enquiry` (3), `pt:journey/customer-data-loss` (4), `pt:journey/research-participant-data-request` (1 and 5).

## Specification

[`../specifications/privacy-request-handling.feature`](../specifications/privacy-request-handling.feature)

## Contract

[`../contracts/privacy-request-handling.md`](../contracts/privacy-request-handling.md) (draft)

## Evidence

Nothing in the Business Support or Management RAG covers what a person may ask about their personal data, within what time, or how a request is verified, under US federal or state law (the states involved are not listed) or under Canadian federal or provincial law; nor which authorities may inquire into a breach or privacy matter in either country, or with what powers. The RAG holds two Office of the Privacy Commissioner of Canada pages (employee records; retention and disposal), which do not cover these points. This entry states no law.

## Open questions

1. **Authority follow-up after a breach: inquiry through Compliance, or the Data protection authorities row?** The graph and the Management policy put the lead and the single point of contact in Compliance; the Business Support context map links data protection authorities to Privacy & data protection, two-way, for "notifications, inquiries". Which governs follow-up questions after a breach notice is not recorded, and the line between a routine notice and an inquiry is not defined (Management policy, open questions). Reported as a cross-team conflict.
2. **The route for facts and records to Compliance.** No context-map row carries them; the two maps carry "privacy obligations", two-way, between Privacy & data protection and Compliance, which may or may not cover it. Government inquiry response lists the same gap from its side.
3. **What may go to Compliance about a person**, and whether it is reviewed for personal data first (`mgmt.undecided.personal-data-for-an-inquiry` on the Management side).
4. **The approving role.** The mode reason says "a role approves each release or deletion"; read as the Privacy officer.
5. **Requests for data held for a business customer** (gap in `bss:journey/privacy-request-handling`, stage 1).
6. **Jurisdictions and identity verification** (gap in the same journey, stage 2).
7. **The route to holders in other teams** for a correction or deletion (Live product maintenance in Product Teams, Company software administration in the Management Team): no context-map row.
8. **What the record of a request holds**, who may read it and how long it is kept; it holds personal data and its retention period is not written.
