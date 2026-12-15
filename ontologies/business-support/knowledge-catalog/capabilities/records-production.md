---
id: bss:catalog/capability/records-production
status: accepted
steward: bss:role/records-manager
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/records-production]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Data Management & Security, Records management & retention; Decisions from review, how far legal holds and the retention schedule reach)
  - ontologies/business-support/domain-models/context-map.md (section 1, Identity & access management to Records management & retention, access to restricted records; Management Team rows for Records management & retention)
  - ontologies/management/domain-models/domain-map.md (Decisions from review, who leads when a government agency opens an inquiry or audit)
  - ontologies/management/domain-models/context-map.md (Tax & statutory filings to Compliance and Payroll & benefits to Compliance, facts and records for a government inquiry)
  - ontologies/management/domain-models/journey-map.md (Responding to a government inquiry or audit, stage 3)
  - ontologies/business-support/domain-models/journey-map.md (Producing records for an inquiry, audit or dispute)
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - bss:catalog/capability/legal-hold-handling
  - bss:catalog/capability/restricted-repository-management
---

# Records production

Finds and hands over, from the retained records and restricted repositories, the company records that a government inquiry, an audit or a dispute calls for, and keeps a record of what was handed over.

This entry is written for one journey only: responding to a government inquiry or audit (`mgmt:journey/government-inquiry-response`, stage 3, "Gathering of facts and records from the subject's owner"). There the records are asked for by Compliance, which leads the inquiry, and are handed to Compliance. Production for a dispute or claim, for an independent audit, and the other journeys that use the capability are not covered here.

No record, and no personal data, is ever stored in this ontology repository (`CLAUDE.md`, working agreements). The records produced stay in the systems that hold them.

## Where it sits

Records management & retention subdomain, Data Management & Security domain, Business Support Team: "Retention rules and restricted repositories for company records" (Business Support domain map). (A subdomain says where the responsibility lives; it does not act.)

The inquiry is not led here. "Compliance always leads and is the single point of contact. The subdomain that knows the subject supplies the facts and records" (Management domain map, Decisions from review). The graph names Compliance (Management Team) as "lead of the inquiry; the single point of contact; destination of the records".

The graph also names, for this capability: Regulatory & compliance advisory (Legal domain) for "advice on what must and need not be handed over", and Identity & access management (same domain) for "grant of the time-limited access the handover needs".

## Roles

- Accountable: Records manager (`bss:role/records-manager`).
- Contributing: Access administrator (`bss:role/access-administrator`), "Time-limited access grants for the handover".
- This journey's stage 3 names the Compliance officer (`mgmt:role/compliance-officer`), the Financial controller, the Employment and separation officer and the Payroll and benefits administrator (Management Team), and the Privacy officer (`bss:role/privacy-officer`) and the Records manager (Business Support Team).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can search and assemble the records; a role approves each hand-over because of confidentiality and legal exposure.

## Starts when

In general: "Compliance, Disputes & claims or Governance asks for records for an inquiry, audit or dispute" (trigger of `bss:journey/records-production`, candidate).

For this journey: Compliance, leading a government inquiry or audit, asks Records management & retention for company records the inquiry calls for (stage 3). How the request arrives is open: no context-map row carries it (Open question 1).

## Ends when

"The records called for are handed over to the requester, with a record of exactly what was given" (outcome of `bss:journey/records-production`, candidate). For this journey: the Records manager has approved the hand-over, the records are with Compliance, and the record of what was handed over is kept in Records management & retention. Compliance, not this capability, responds to the agency (stage 5).

## Exceptions

Settled by a recorded decision, a context map or a catalog rule:

- For a government inquiry or audit the records go to Compliance, the single point of contact. Nothing is handed to a government agency from here (Management domain map, Decisions from review; graph, "destination of the records").
- Nothing is handed over until the Records manager has approved that hand-over (graph mode reason, candidate).
- A record held in a restricted repository is reached only with access granted in Identity & access management under the access policy; no access is granted here ([policy](../policies/access-follows-access-policy.md); context map, "Restricted records need controlled access").
- A hand-over lifts no legal hold and disposes of nothing. A hold is lifted only in Legal hold handling ([Legal hold handling](legal-hold-handling.md)); the retention schedule and any hold go on reaching the records ([policy](../policies/retention-schedule-and-legal-holds-reach-everything.md)).
- What must and need not be handed over is not judged here: that advice sits in Regulatory & compliance advisory (graph).

Not settled; each is an open question:

- Which records come through this capability and which the subject's owner supplies to Compliance directly.
- How records held by another team or subdomain are collected (recorded gap).
- Whether a review for personal data, or legal advice, must come before every hand-over.
- What happens when the Records manager and Compliance disagree about a hand-over.
- What the law requires to be produced, in what time and in what form: no source is in the RAG.

## Rules it depends on

- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): whoever holds a record carries out the rule, so the records called for may be held outside this subdomain.
- [Access follows access policy](../policies/access-follows-access-policy.md) (Business Support Team, draft). Apart from access at run time, the access policy's content is not written.
- [Who may request a legal hold](../policies/who-may-request-a-legal-hold.md) (Business Support Team, draft): the hold at stage 2 is requested by Compliance; this capability requests none.
- [Privacy requirements are published once, for every team](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft): records produced can hold personal data; no requirement for producing them is published.
- [What leaves the company passes the disclosure gate](../../../management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft): the gate is applied by Compliance at stage 5, not here, because nothing leaves the company from this capability.
- [Compliance leads every government inquiry or audit as the single point of contact](../../../management/knowledge-catalog/policies/compliance-leads-every-government-inquiry.md) (Management Team).

## Used by

- `mgmt:journey/government-inquiry-response`, stage 3, "Gathering of facts and records from the subject's owner", beside Government inquiry response (`mgmt:capability/government-inquiry-response`), Tax assessment handling (`mgmt:capability/tax-assessment-handling`) and Employee record keeping (`mgmt:capability/employee-record-keeping`), all Management Team.
- Also, per the graphs and not covered by this entry: `bss:journey/records-production` (the capability's own journey), `bss:journey/personal-data-breach-notification`, `bss:journey/legal-hold-lifecycle`, `bss:journey/applicant-record-legal-hold`, `bss:journey/team-records-retention-and-hold`, `mgmt:journey/lawsuit-defence`, `mgmt:journey/certification-and-external-audit`, `mgmt:journey/workplace-records-hold-and-retention`, `pt:journey/tmlu-record-retention` and `pt:journey/ontology-records-request`.

## Specification

[`../specifications/records-production.feature`](../specifications/records-production.feature)

## Contract

[`../contracts/records-production.md`](../contracts/records-production.md) (draft)

## Open questions

1. **No context-map row carries a production request into Records management & retention, or the records out to Compliance.** The only rows between the Management Team and this subdomain carry legal hold requests. So no cross-domain contract can be written for this journey. Needs agreement from `mgmt-risk-compliance`.
2. **Which records come through this capability.** The decision says the subdomain that knows the subject supplies the facts and records, and the Management context map carries "Facts and records for a government inquiry" to Compliance directly from Tax & statutory filings and from Payroll & benefits. The graph description limits this capability to "the retained records and restricted repositories". Whether a record the subject's owner holds ever passes through here, or only records held in Records management & retention do, is not recorded. Needs agreement from `mgmt-risk-compliance`.
3. **How records held by other holders are collected.** "Records held by other teams (product data, mail and chat, team records) must be collected from their holders; the request route to them is not described" (gap in `bss:journey/records-production`, stage 4).
4. **Whether a review for personal data comes before every hand-over.** The capability's own journey has a stage "Review for personal data before release" with the Privacy officer, and this journey's stage 3 names the Privacy officer; no rule makes the review a condition, and Privacy & data protection has published no requirement for it.
5. **Whether advice from Regulatory & compliance advisory comes before a hand-over.** The capability's own journey places the advice before the search; this journey places "Legal advice on the position" at stage 4, after the gathering. Which holds for an inquiry is not recorded.
6. **Whether more than the Records manager's approval is needed**, for example Compliance's confirmation of what it receives, and what happens when the two disagree.
7. **What "retained records" and "company record" cover.** Neither is defined (glossary, "Company record").
8. **What the record of a hand-over holds**, who may read it, and how long it is kept: no retention period is written.
9. **How the time-limited access is asked for and removed**, and how long it lasts. The capability's own journey has stages for the grant and the removal (Access provisioning, Access revocation); this journey names neither at stage 3.
10. **Whether a person whose personal data is in records handed over is told.** Not recorded; a privacy question for Privacy & data protection (same domain).
11. **What the law requires.** What a government agency may demand, the time allowed, what may be withheld and what follows a failure are not in the RAG, for the US (federal or any state) or for Canada. No legal rule is stated in this entry.
12. **The release of the hold.** The journey's stage 7 records the gap "No capability names the release of a legal hold"; Legal hold handling covers lifting a hold, and nothing ties the end of production to it.
