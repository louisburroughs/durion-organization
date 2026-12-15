---
id: bss:catalog/capability/dispute-case-support
status: accepted
steward: bss:role/regulatory-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/dispute-case-support]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/domain-models/journey-map.md, ontologies/management/knowledge-graph/graph.yaml, ontologies/product-team/knowledge-graph/graph.yaml, bss:catalog/policy/legal-supports-disputes-run-by-the-management-team, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/who-may-request-a-legal-hold, bss:catalog/capability/legal-hold-handling, bss:catalog/capability/outside-counsel-engagement, bss:catalog/capability/contract-obligation-advice, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 7)", "ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15)"]
---

# Dispute case support

Supports a dispute or claim run in the Management Team's Disputes & claims, by supplying the legal analysis, contract history and earlier advice the case needs.

The capability comes from the domain map (graph, `basis: map`): the Management Team "owns disputes and litigation as an activity for the corporation. Legal keeps advising Product Teams and supports the case."

## Where it sits

Regulatory & compliance advisory, in the Legal domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

The graph relates it to:

- Disputes & claims (Management Team): "running of the dispute or claim; destination of the legal advice and case support".
- Contract support (Business Support): "source of the contract and its negotiation history".
- Records management & retention (Business Support): "preservation of the records the case needs".
- Sales & customer contracts (Product Team): "the customer relationship the dispute concerns".

## Roles

- Accountable: Regulatory advisor (`bss:role/regulatory-advisor`).
- Contributing: Contract counsel (`bss:role/contract-counsel`), "Contract and negotiation history for the case"; Legal hold requester (`bss:role/legal-hold-requester`), "Preservation of the records the case needs".
- Other team, from the journeys: the Disputes and claims coordinator (`mgmt:role/disputes-and-claims-coordinator`) runs the dispute and receives the support.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-assisted**, **third-party**. "Legal analysis for a live dispute comes from the outside service; a role holder works closely with it and supplies confidential history." The provider follows the decision that legal advice is given by a third-party expert service ([policy](../policies/legal-advice-from-third-party-expert-service.md)).

## Starts when

- "Disputes & claims opens a dispute or claim, or a team refers a customer dispute" (`bss:journey/dispute-case-support`, trigger).
- A question about what a contract obliges becomes a dispute: it passes whole to Disputes & claims, and Contract support's work on it continues only here, as dispute case support (decided 7 December 2026, Legal 7).
- In `mgmt:journey/lawsuit-defence`: at stage 2, "Intake and recording of the claim", where the journey names the Regulatory advisor beside the Disputes and claims coordinator; and at stage 6, "Direction of the defence", where it names the Contract counsel and the Records manager beside the coordinator. *Answered by The Board (R-07, bss3-075, third open register, 10 December 2026):* Legal's role at stage 6 is the Regulatory advisor, who owns this capability; the Contract counsel contributes only where the claim concerns a contract. The graph change at stage 6 is the Management Team's (listed for its steward).

## Ends when

"Disputes & claims has the legal analysis, contract history and earlier advice for the case" (`bss:journey/dispute-case-support`, outcome). The dispute goes on after that: "running and settling the dispute" is handed to Disputes & claims (same journey, `hands_to`).

## Exceptions

Settled by a recorded source:

- **A dispute is not run here.** Receiving lawsuits and claims, directing the defence, instructing outside counsel and pursuing claims are the Management Team's, in Disputes & claims ([policy](../policies/legal-supports-disputes-run-by-the-management-team.md); Management domain map, Decisions from review).
- **Counsel for the dispute is not instructed here.** It is instructed from Disputes & claims (Management context map, external parties: "External legal counsel | Disputes & claims | Instructions on disputes and litigation; advice and representation back"; [outside counsel engagement](outside-counsel-engagement.md), Exceptions).
- **The legal analysis is the outside service's.** A Business Support role works with the service and supplies the history; it does not give the legal judgement itself ([policy](../policies/legal-advice-from-third-party-expert-service.md); graph, mode reason).
- **Records are preserved elsewhere.** A legal hold is requested directly from Records management & retention, by Legal, by Disputes & claims or by Compliance ([policy](../policies/who-may-request-a-legal-hold.md)), and placed in [legal hold handling](legal-hold-handling.md). In `mgmt:journey/lawsuit-defence`, stage 3, the hold is its own stage, with the Disputes and claims coordinator and the Records manager.
- **Legal keeps advising Product Teams** while a dispute is run ([policy](../policies/legal-supports-disputes-run-by-the-management-team.md), statement 3).

Not settled; each is an open question:

- Disputes & claims has instructed outside counsel, and the third-party expert service also gives a legal analysis of the same case.
- The earlier advice cannot be found: "No capability keeps a record of advice Legal has given, apart from licence clearance" (gap in `bss:journey/dispute-case-support`, stage 3).
- The contract or its negotiation history cannot be found, or is incomplete.
- The outside service cannot deliver.
- The case concerns a person: a claim by an employee or former employee (`mgmt:journey/lawsuit-defence` hands to Employment & separation), or a customer who is a person.
- What is supplied would have to be disclosed to the other party.
- The dispute is with a vendor a Product Team manages itself, or is a chargeback the billing provider hands back.

## Rules it depends on

- [The Legal domain supports a dispute; the Management Team runs it](../policies/legal-supports-disputes-run-by-the-management-team.md) (Business Support Team, draft; written in this run from the two domain maps).
- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft).
- [Who may request a legal hold](../policies/who-may-request-a-legal-hold.md) (Business Support Team, draft).

No external constraint is linked: see Evidence.

## Used by

- Management: `mgmt:journey/lawsuit-defence` (stage 2, "Intake and recording of the claim", and stage 6, "Direction of the defence"); `mgmt:journey/customer-dispute-claim` (2); `mgmt:journey/escalated-chargeback` (3); `mgmt:journey/supplier-or-third-party-claim` (2).
- Business Support: `bss:journey/dispute-case-support` (stages 3, 4 and 5); `bss:journey/records-production` (2); `bss:journey/screening-challenge-review` (3); `bss:journey/vendor-failure-advice` (5).
- Product Team: `pt:journey/team-vendor-dispute` (3); `pt:journey/customer-dispute-referral` (5).

## Specification

[`../specifications/dispute-case-support.feature`](../specifications/dispute-case-support.feature)

## Contract

[`../contracts/dispute-case-support.md`](../contracts/dispute-case-support.md) (draft). The context-map row for this capability is realized in [`../contracts/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support.md`](../contracts/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support.md) (draft).

## Evidence

The RAG holds no source on litigation, on the duty to preserve or produce records in a dispute, on who may give legal advice, or on whether legal analysis, advice or history passed between an outside service, a role that is not a lawyer, Disputes & claims and its outside counsel is protected from disclosure, in the US (federal law, Delaware or the states involved, which are not listed) or in Canada. This entry states no law.

## Open questions

1. *Closed by Risk & Compliance 15 (7 December 2026, Management Team):* once counsel is instructed the case rests on counsel's analysis, and the Legal domain supplies history and earlier advice, not the case analysis. Earlier text, kept for the record: the policy says the Legal domain's legal analysis comes from the third-party expert service; the Management context map says outside counsel gives "advice and representation back" to Disputes & claims. No source says whether both analyse the same case, whether the service's analysis goes to counsel, or whether this capability then supplies history only. Whether the service and an external law firm are the same party is itself open (policy, open question 1). Needs agreement from `mgmt-risk-compliance`.
2. Where earlier advice is kept: no capability keeps a record of advice Legal has given, apart from licence clearance (journey gap). Until one does, "earlier advice" can only be what is found.
3. Hand-overs with no context-map row: the opening of a dispute and what the case needs, in from Disputes & claims (the row runs out to the Management Team only); the signed contract in from Sales & customer contracts; anything passed directly to Disputes & claims' outside counsel (`bss:journey/dispute-case-support`, stage 5, names "Disputes & claims and its outside counsel").
4. Whether what is supplied is protected from disclosure, and what handling keeps it so (no source in the RAG; US federal and the states involved, then Canada).
5. A case may identify a person (an employee, a former employee, a customer who is a person, a named contact). Which subdomain holds that fact, and what may go to the outside service, is not recorded. Where the claim is by an employee or former employee, what Legal supplies beside Employment & separation is not recorded.
6. *Partly closed by Risk & Compliance 15:* at stage 2 of `mgmt:journey/lawsuit-defence`, intake runs beside the Legal domain's first reading. What the first reading contains is not recorded.
7. Who places the hold for a case: in `mgmt:journey/lawsuit-defence` Disputes & claims asks at stage 3; in `bss:journey/dispute-case-support` the Legal hold requester asks at stage 2. Both may ask; no source says which does for a given case, or how a double request is avoided.
8. What happens when the outside service cannot deliver, and whether any time limit applies. Court and limitation dates are not stated here.
9. Whether support goes on until the dispute is resolved, or ends at the first hand-over; and whether Legal learns the outcome.
10. Whether a dispute a Product Team has with its own vendor, before any referral, is supported here or advised under contract obligation advice (`pt:journey/team-vendor-dispute`, stage 3; that entry's open question 10).
