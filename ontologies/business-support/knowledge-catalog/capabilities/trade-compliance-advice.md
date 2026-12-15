---
id: bss:catalog/capability/trade-compliance-advice
status: accepted
steward: bss:role/regulatory-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/trade-compliance-advice]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/knowledge-graph/graph.yaml, ontologies/product-team/domain-models/context-map.md, ontologies/product-team/knowledge-graph/graph.yaml, bss:catalog/policy/legal-advice-from-third-party-expert-service, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 2)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 15)"]
---

# Trade compliance advice

Advises the Management Team's compliance owner and Product Teams on the sanctions and export-control constraints that apply, including how a team classifies its own product.

## Where it sits

Regulatory & compliance advisory, in the Legal domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.) The graph relates it to the Management Team's Compliance ("the trade-compliance programme and the screening; destination of the advice"), the Product Team's Product Development ("classification of its own product; requests for advice on the classification"), the Product Team's Sales & customer contracts ("questions on what the constraints mean for a customer or deal") and Contract support ("carrying of the trade-compliance terms into contracts").

## Roles

- Accountable: Regulatory advisor (`bss:role/regulatory-advisor`), "explaining the legal constraints that apply to a team's work and designing compliant alternatives with the team, without holding a veto".
- Contributing: Contract counsel (`bss:role/contract-counsel`), "Trade-compliance terms in contracts".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-led and human-approved**, **third-party**. "Sanctions and export-control analysis is specialist legal advice from the outside service; a role holder approves each piece because errors carry serious liability." The provider follows the decision that legal advice is given by a third-party expert service ([policy](../policies/legal-advice-from-third-party-expert-service.md)).

## Starts when

- In `bss:journey/contract-request-to-signature`, stage 3, "Identification of the regulatory, trade and privacy terms the contract must carry": a contract is to be drafted and it must be known which trade terms it carries.
- In `bss:journey/trade-compliance-advice`: "A team classifies its product, meets a customer or deal with a trade question, or Compliance asks for advice".

## Ends when

The one who asked (a Product Team or the Management Team's Compliance) has advice on the sanctions and export-control constraints that apply, given by the third-party expert service and approved by the Regulatory advisor; and, where a contract must carry trade-compliance terms, Contract support knows which.

## Exceptions

Settled by a recorded source:

- **Legal advises; it owns neither the programme nor the screening.** "Compliance owns the programme and the screening; each Product Team classifies its own product. Business Support's Legal domain advises." (domain map, Decisions from review, "Who owns trade compliance ...?"; the Management and Product Team domain maps record the same decision).
- **The Product Team classifies its own product.** Advice on how to classify is not the classification (same decision; `pt:capability/product-trade-classification`).
- **The advice is the outside service's**, and a Business Support role approves it before it is passed on ([policy](../policies/legal-advice-from-third-party-expert-service.md)).
- **The Regulatory advisor holds no veto** (graph, role description); interfaces carry advice, and the only things a team must accept as they are are non-negotiable legal constraints, which come with an explanation and help to meet them (context map, design principle 2).
- **Trade-compliance terms reach contracts through Contract support** (context map, section 1, "regulatory terms": "Contracts carry the legal constraints"; graph).
- **Each constraint names its jurisdiction, and a US state or country that is not known stays an open point** (`CLAUDE.md`, Jurisdiction). Not a catalog rule.

Not settled; each is an open question:

- The outside service cannot deliver, or delivers late.
- The Regulatory advisor does not accept the advice.
- The advice says a deal or a customer cannot go ahead: what the team and Compliance then do, and who decides.
- A question names a customer or a counterparty who is a person.
- The advice and the result of Compliance's screening differ.

## Rules it depends on

- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft).
- The decision on who owns trade compliance (Business Support, Management and Product Team domain maps, Decisions from review). Recorded as a decision; no catalog entry in Business Support states it as a rule, and the programme's own rule would be the Management Team's Compliance to write (open question 2).
- "Enable, don't gate" (context map, design principles). Recorded, but no catalog entry states it as a rule.

No external constraint is linked: the RAG holds no source on sanctions or export-control law.

## Used by

- Business Support: `bss:journey/contract-request-to-signature` (stage 3), `bss:journey/trade-compliance-advice` (2), `bss:journey/contract-template-upkeep` (3), `bss:journey/vendor-selection-advice` (5)
- Management: `mgmt:journey/sanctions-screening` (3)
- Product Team: `pt:journey/lead-to-signed-contract` (2), `pt:journey/product-trade-classification` (3)

## Specification

[`../specifications/trade-compliance-advice.feature`](../specifications/trade-compliance-advice.feature)

## Contract

[`../contracts/trade-compliance-advice.md`](../contracts/trade-compliance-advice.md) (draft). No cross-domain contract was written: no context-map row carries trade-compliance advice (open question 1).

## Evidence

The RAG holds no source on sanctions or export-control law: none for the US (federal), none for Canada, none for any other country. This entry states no law, names no list, no regulation and no classification scheme, and says nothing about which customers, countries or products are restricted. Where Durion goes beyond the US and Canada the constraints change; nothing here covers that.

## Open questions

1. **No context-map row carries trade-compliance advice.** The rows that touch it are "obligations", two-way, between Regulatory & compliance advisory and the Management Team's Compliance; "compliant-path design", two-way, with Product Teams; and the Management Team's own row "Trade-compliance programme and screening out; each product's classification back" with Product Teams. Whether "obligations" and "compliant-path design" also carry this advice is not stated.
2. No catalog entry states the trade-compliance decision as a rule. If one is written, it belongs with the Management Team's Compliance, which owns the programme.
3. What the team and Compliance do when the advice says a deal cannot go ahead, and who decides. The advice decides nothing; Compliance's screening is a separate capability.
4. What the Regulatory advisor's approval covers (that the advice answers the question asked and names its jurisdictions, or also its legal soundness).
5. A trade question may name a customer or counterparty who is a person. Which subdomain holds that fact, and what may go to the outside service, is not recorded.
6. Whether the advice is kept, where and for how long, and whether it is evidence the compliance programme relies on.
7. Whether the third-party expert service is the context map's "External law firms" party, and whether sanctions and export-control advice needs a specialist firm through Outside counsel engagement.
8. *Closed by Legal 2 (7 December 2026):* trade advice is used in `bss:journey/contract-request-to-signature` only where Contract support sees a trade question; not every contract passes through it. Sanctions screening follows Compliance's programme.
11. *Decided by Legal 15:* any team member's classification question enters advice at stage 1 of `bss:journey/trade-compliance-advice`, and Compliance records a Product Team's classification as given, naming the product and the programme version. What the advice hands back to the team should therefore name the product and the programme version it was given against; who in the team asks is a role question.
9. What happens when the service cannot deliver or the advice is not accepted, and whether any time limit applies. A deal may be waiting.
10. Which countries Durion's customers and vendors are in, beyond "US to start, possibly Canada next", is not recorded; the advice depends on it.
