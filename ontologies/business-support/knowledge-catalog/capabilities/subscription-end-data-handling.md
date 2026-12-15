---
id: bss:catalog/capability/subscription-end-data-handling
status: accepted
steward: bss:role/records-manager
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/subscription-end-data-handling]
sources:
  - ontologies/business-support/domain-models/domain-map.md (Legal, Contract support; Data Management & Security, Records management & retention; Decisions from review, who owns the end of a customer subscription, which subdomains hold customer off-boarding, and how far legal holds and the retention schedule reach)
  - ontologies/business-support/domain-models/context-map.md (Product Teams, Records management & retention, Data rules for customer off-boarding; section 1, Privacy & data protection to Records management & retention, retention rules)
  - ontologies/product-team/domain-models/context-map.md (Business Support Team, Customer success & accounts, Data rules for customer off-boarding)
  - ontologies/management/domain-models/journey-map.md (Deciding the succession, transfer or retirement of a product, stage 3)
  - ontologies/business-support/domain-models/journey-map.md (Settling a customer's data when a subscription ends or a product is retired)
  - ontologies/business-support/knowledge-graph/graph.yaml
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/privacy-requirements-published-once-for-every-team
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - pt:catalog/contract/product-retirement-execution
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 15)
---

# Subscription-end data handling

Supplies the data rules for the customer off-boarding process developed in Contract support: what is returned to the customer, what is kept as a company record and what is deleted, with evidence, when a subscription ends or a product is retired.

This entry is written for one journey only: deciding the succession, transfer or retirement of a product (`mgmt:journey/product-succession-or-retirement`, stage 3, "Contract, data and customer obligations check"). There the data rules are those for the customers of a product the Management Team has decided on. The end of a single customer's subscription and the other journeys that use the capability are not covered here.

## Where it sits

Records management & retention subdomain, Data Management & Security domain, Business Support Team. The Business Support domain map, Decisions from review: "Business Support: **Contract support** develops the process, with Records management & retention supplying the data rules." (A subdomain says where the responsibility lives; it does not act.)

The data rules are supplied; the data is handled elsewhere. The same decision places the carrying out in the Product Team's Customer success & accounts, "with DevOps closing the customer's environment", and the tools in the Technical Team's Automation & agent tooling. The graph names Product succession & continuity (Product Team) for "carrying out of data return or deletion when a product is retired". No customer data is returned, kept or deleted in Records management & retention.

## Roles

- Accountable: Records manager (`bss:role/records-manager`).
- Contributing: Privacy officer (`bss:role/privacy-officer`), "Privacy requirements for return and deletion of personal data"; Data steward (`bss:role/data-steward`), "Identification of the customer data in scope".
- This journey's stage 3 names the Records manager and, for Contract ending and transfer support at the same stage, the Contract counsel (`bss:role/contract-counsel`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with deterministic as a secondary mode. Provider: in-house. Reason given in the graph: AI can draft return, keep and delete rules per product; a role approves them, after which execution and evidence follow rules.

## Starts when

In general: a customer subscription ends, or a product is retired (trigger of `bss:journey/subscription-end-data-disposition`), or the off-boarding process is developed or revised and needs the data rules (`bss:journey/customer-off-boarding-process-development`, stage 2).

For this journey: the Management Team has decided on the succession, transfer or retirement of a product (stage 2), and the contract, data and customer obligations are checked (stage 3). Open: what "check" means for a decision already made, and what applies when the decision is a succession or a transfer and not a retirement (Open questions 1 and 2).

## Ends when

The data rules for the product, approved by the Records manager, are available to those who carry out the off-boarding of its customers. The capability's description adds "with evidence"; what the evidence is and where it is kept are not recorded (Open question 6).

## Exceptions

Settled by a recorded decision, a context map or a catalog rule:

- The data rules are supplied to a Product Team as a published constraint with help to meet it. They are not an approval of the retirement or of an off-boarding: interfaces to Product Teams are "never routine approval gates" (context-map design rules), and the decision on a product's succession or retirement is the Management Team's ([policy](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md)).
- No data rule is supplied until the Records manager has approved it (graph mode reason, candidate).
- Customer data a legal hold covers is not deleted while the hold applies, and customer data is kept for the period the retention schedule sets: both reach "customer data inside a product", and whoever holds the data carries the rule out ([policy](../policies/retention-schedule-and-legal-holds-reach-everything.md)).
- The privacy requirements for returning and deleting personal data come from Privacy & data protection and are not restated or changed here ([policy](../policies/privacy-requirements-published-once-for-every-team.md); graph edge).
- **The off-boarding process and the data rules are drafted in parallel; only the process's data steps wait for approved rules** (decided 7 December 2026, Business Support decisions from the steward survey, Data Management & Security 15). Drafting the rules does not hold up the rest of the process, and no data step runs on an unapproved rule.
- **The rules and the privacy check reach Automation & agent tooling inside the process Contract support supplies** (Data Management & Security 15; needs agreement from `bss-legal` and `tech-ai-agent-engineering`). Records management & retention does not send the rules to the Technical Team separately.

Not settled; each is an open question:

- What the data rules contain. None is written and no retention period for customer data is set; the privacy requirements govern off-boarding directly (privacy policy, point 7).
- What happens where the customer contract's data-return and deletion terms and a data rule differ.
- What applies to customer data when a product is succeeded or transferred to another team.
- How the rules reach Product succession & continuity and Contract support: no context-map row carries them there.
- What evidence is kept, by whom, and whether it is checked.
- What the law requires on the return and deletion of customer data: no source is in the RAG.

## Rules it depends on

- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- [Privacy requirements are published once, for every team](../policies/privacy-requirements-published-once-for-every-team.md) (Business Support Team, draft).
- [Product succession and retirement are reserved to the Management Team](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md) (Management Team, draft).
- The decisions "Who owns the end of a customer subscription (off-boarding)?" and "Which subdomains hold customer off-boarding in each team?" (Business Support, Management, Product Team and Technical domain maps, Decisions from review). Not yet a catalog entry (Open question 9).

## Used by

- `mgmt:journey/product-succession-or-retirement`, stage 3, "Contract, data and customer obligations check", beside Contract ending and transfer support (`bss:capability/contract-ending-and-transfer-support`).
- Also, per the graphs and not covered by this entry: `bss:journey/subscription-end-data-disposition` (stages 1, 4 and 6), `bss:journey/customer-off-boarding-process-development` (stage 2), `pt:journey/product-retirement` (stage 4) and `tech:journey/off-boarding-automation-release` (stage 1).

## Specification

[`../specifications/subscription-end-data-handling.feature`](../specifications/subscription-end-data-handling.feature)

## Contract

[`../contracts/subscription-end-data-handling.md`](../contracts/subscription-end-data-handling.md) (draft). Cross-domain contract for the context-map row to the Product Team: [`../contracts/records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding.md`](../contracts/records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding.md) (draft).

## Open questions

1. **What stage 3 uses this capability for.** The stage comes after the decision (stage 2) and is called a "check". Whether it only makes the approved data rules available for the execution (stage 4), or whether its result can send the decision back, is not recorded. The second would change the journey's stages.
2. **Succession and transfer.** The description covers the end of a subscription and the retirement of a product. The journey also covers a product succeeded or transferred to another team. Whether any customer data is returned, kept or deleted then, and under which rules, is not recorded.
3. **The data rules do not exist.** No rule, no retention period for customer data and no privacy requirement specific to return or deletion is written (point 7 governs off-boarding in general). Whether the rules are written once for every product or per product (the graph mode reason says "per product") is not decided.
4. **Contract terms against data rules.** The graph names Contract support as "source of the data-return and deletion terms the customer contract carries". Which prevails where a signed contract and a data rule differ is not recorded. Needs agreement from `bss-legal`.
5. **Hand-overs with no context-map row.** The only row carries the data rules to Customer success & accounts. None carries them to Product succession & continuity (which the graph names for a retirement), to Contract support (whose process they feed; decided, Data Management & Security 15, that they reach Automation & agent tooling inside that process, so the row needed is to Contract support) or to Product portfolio management. None carries the list of customer data in scope in, or evidence back. Needs agreement from `pt-product-evolution`, `bss-legal`, `tech-ai-agent-engineering`.
6. **Evidence.** What evidence of return, keeping and deletion is, who keeps it and for how long, and whether Records management & retention checks it, are not recorded (see also Records disposal, open question on evidence from a holder).
7. **"Kept as a company record."** Which customer data becomes a company record, and where it is held once the product that held it is switched off, is not recorded. "Company record" is used in the domain map and defined nowhere.
8. **What the law requires.** Which US federal and state laws (the states are not listed) and, later, Canadian federal or provincial laws govern the return and deletion of a customer's data, including personal data, at the end of a service is not in the RAG. No legal rule is stated here.
9. **No policy entry states the off-boarding decision.** The two "Decisions from review" rows are cited directly. Whether a policy is written, and in which domain's name (Legal's Contract support develops the process), is not decided.
10. **Customer accounts inside a product.** Settled (pt4-060; L4-23): a customer's own accounts inside a product are made and removed in the Product Team's DevOps; Identity & access management covers only Durion's people, services and AI agents.
