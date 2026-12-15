---
id: mgmt:catalog/capability/defence-direction
status: accepted
steward: mgmt:role/disputes-and-claims-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/defence-direction]
sources:
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Disputes & claims; Decisions from review, who owns disputes and litigation; legal advice from a third-party expert service)
  - ontologies/management/domain-models/context-map.md (section 3, External legal counsel and Disputes & claims; Business Support Team and Disputes & claims)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/lawsuit-defence, stage 6)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15)
---

# Defence direction

Directs the corporation's defence of a lawsuit or claim from intake to its resolution, deciding how the case is run.

## Where it sits

Disputes & claims subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Outside counsel conducts the defence and connects as an external party through an anti-corruption layer ("Instructions on disputes and litigation; advice and representation back"). Business Support's Legal domain supports the case (`bss:capability/dispute-case-support`); the records the case needs are kept under the legal hold and produced in Records management & retention (`bss:capability/records-production`); the insurance claim is managed in Enterprise risk; provisions and costs are recorded in Accounting & financial reporting (graph edges). Choosing and instructing counsel is `mgmt:capability/outside-counsel-instruction`; bringing the dispute to its end is `mgmt:capability/dispute-settlement-and-resolution`.

## Roles

- Accountable: Disputes and claims coordinator (`mgmt:role/disputes-and-claims-coordinator`).
- Contributing: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`), "management of the insurance claim alongside the defence".
- The journey also names, at stage 6, Business Support's Contract counsel and Records manager.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: third-party. Reason given in the graph: outside counsel conducts the defence with expertise Durion lacks; a Durion role holder works closely with them and decides how the case runs. For a third-party capability the mode describes Durion's part.

## Starts when

A claim against the corporation is recorded and outside counsel has been instructed (`mgmt:journey/lawsuit-defence`, stages 2 and 5 before stage 6).

## Ends when

The case reaches the point where a settlement, a judgment or a withdrawal ends it, and it is passed to dispute settlement and resolution (journey stage 7).

## Exceptions

Settled by the sources:

- The defence is directed in Disputes & claims; Business Support's Legal domain supports the case and does not direct it ([policy](../policies/disputes-and-claims-handled-in-disputes-claims.md), points 1 and 2).
- Legal judgement comes from outside counsel; a Management role instructs them and approves or works with the result (policy, point 6).
- The insurance claim is managed in Enterprise risk alongside the defence (graph edges).

Not settled; each is an open question:

- The dollar values of the settlement limit and the material line, fixed at the first operating budget (open question 1).
- What the insurance policy's consent terms say about the defence (decided in principle, Risk & Compliance 14; no policy recorded).
- How the records the case needs are asked for and handed over (no context-map row to or from Records management & retention for production).
- How provisions and costs arising from the case reach the books (no context-map row).
- Counsel does not deliver, or the corporation and counsel disagree on how the case is run.

## Rules it depends on

- [Disputes and claims of the corporation are handled in Disputes & claims](../policies/disputes-and-claims-handled-in-disputes-claims.md) (Management Team, draft).
- [Legal advice comes from a third-party expert service](../../../business-support/knowledge-catalog/policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft): the same choice on the side that supports the case.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): the records the case needs stay under the hold.
- No external constraint is linked. Court rules, deadlines, privilege and the duty to produce records (US federal law and the law of each US state involved; in Canada, federal and provincial law) are not in the RAG, and no law is stated here.

## Used by

- `mgmt:journey/lawsuit-defence`, stage 6, "Direction of the defence".
- Also, in the graph, not taken through phase 5 for this capability: `mgmt:journey/insurance-claim` (stage 3), `mgmt:journey/customer-dispute-claim` (4), `mgmt:journey/escalated-chargeback` (4), and a Business Support journey on a customer dispute (5).

## Specification

[`../specifications/defence-direction.feature`](../specifications/defence-direction.feature)

## Contract

[`../contracts/defence-direction.md`](../contracts/defence-direction.md) (draft)

## Open questions

1. *Decided 7 December 2026 (steward survey Risk & Compliance 13):* within delegated limits a Disputes and claims lead decides to pursue, settle, withdraw or agree an agency penalty; above a limit the CEO, once Governance lists it; the board for material matters. *Decided 10 December 2026 (third open register, P-24 and R-18):* the Disputes and claims lead is the relabelled Disputes and claims coordinator; a matter is material if it is above the board's material figure, admits wrongdoing publicly, is a criminal or regulator action, restricts a product or involves a founder or a board member, and the CEO decides in between. *Decided 11 December 2026 (fourth open register, P-01, mgmt4-061; draft; figures not checked):* the lead's limit is 1% and the material line 5% of the annual operating budget per matter. Still open: their dollar values, fixed when the first operating budget is approved (journey gap, stage 6).
2. *Decided in principle (steward survey Risk & Compliance 14):* the defence of an insured claim follows the policy's consent terms, checked through Insurance programme management. Still open: the terms (no policy recorded).
3. No context-map row carries a request for records, or the records produced, between Disputes & claims and Records management & retention; the rows carry legal hold requests only. Needs agreement from `bss-data-management-security`.
4. No context-map row carries provisions and costs arising from the case to Accounting & financial reporting. Needs agreement from `mgmt-finance-investor-relations`.
5. The graph gives Business Support's Contract support as the source of the contract history; the context-map row names "Legal advice and case support" for the Business Support Team without a subdomain, and the journey names Dispute case support in Regulatory & compliance advisory. Needs agreement from `bss-legal`.
6. What the coordinator may decide alone in running the case, and what must go to someone else (the CEO, the board): steward survey Risk & Compliance 13 settles pursuit, settlement, withdrawal and agency penalties by delegated limits; other case decisions are not covered. Once counsel is instructed the case rests on counsel's analysis, with Legal supplying history and earlier advice (Risk & Compliance 15).
7. Whether the defence is always conducted by outside counsel: `mgmt:journey/escalated-chargeback` uses this capability without Outside counsel instruction.
8. How legal privilege is kept when AI assists and when Business Support and other subdomains supply material. No source; see the notes of this run (`evidence_needed`).
9. Whether the same capability directs a claim the corporation pursues, or only its defence (`mgmt:capability/supplier-claim-pursuit` exists for pursuit).
