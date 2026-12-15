---
id: bss:catalog/capability/off-boarding-process-development
status: accepted
steward: bss:role/contract-counsel
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/off-boarding-process-development]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/context-map.md, ontologies/product-team/knowledge-graph/graph.yaml, ontologies/technical/knowledge-graph/graph.yaml, pt:catalog/policy/team-carries-out-customer-off-boarding, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything, bss:catalog/capability/subscription-end-data-handling, bss:catalog/capability/contract-obligation-advice, pt:catalog/contract/customer-off-boarding, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 9)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 13)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 15)"]
---

# Off-boarding process development

Develops and maintains the customer off-boarding process that Product Teams carry out when a subscription ends, in step with what the customer contract provides for its ending.

The capability comes from the domain map (graph, `basis: map`): Contract support is "also developing the customer off-boarding process that Product Teams carry out, with Records management & retention supplying the data rules".

## Where it sits

Contract support, in the Legal domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.)

The graph relates it to:

- Customer success & accounts (Product Team): "carrying out of the off-boarding for its customer; feedback on how the process works in use".
- Records management & retention (Business Support): "source of the data rules: what is returned, kept as a record and deleted".
- Automation & agent tooling (Technical Team): "building of the tools that automate the process".
- DevOps (Product Team): "closing of the customer's environment as a step of the process".
- Pricing & subscriptions (Product Team): "ending of the subscription as a step of the process".
- Sales & customer contracts (Product Team): "the register of signed customer contracts whose ending terms the process follows".

## Roles

- Accountable: Contract counsel (`bss:role/contract-counsel`).
- Contributing: Regulatory advisor (`bss:role/regulatory-advisor`), "Legal constraints on the ending of a subscription".
- Named beside it by the journeys, not roles of this capability in the graph: Records manager and Privacy officer (`bss:journey/subscription-end-data-disposition`, stage 1); Account executive (`bss:journey/customer-off-boarding-process-development`, stage 1); Service catalog owner (same journey, stage 4); Customer success partner (stage 6); Off-boarding automation engineer (stage 5).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **AI-assisted**, **in-house**. "Not legal advice: process design agreed with Product Teams and Records management; a person leads, AI drafts, contract questions go to the provider." The provider meant is the third-party expert service ([policy](../policies/legal-advice-from-third-party-expert-service.md)).

## Starts when

- "The need for a standard off-boarding process, a change in contract terms or data rules, or feedback from teams that carried it out" (`bss:journey/customer-off-boarding-process-development`, trigger).
- In `bss:journey/subscription-end-data-disposition` it is used at stage 1, "Supply of the data rules for off-boarding", beside retention schedule management and subscription-end data handling: the process the team follows is the one this capability keeps current, and its data steps follow the data rules supplied there. At each ending, stage 1 only reads the published process; it is not developed again for each ending (decided 7 December 2026, Legal 13).

## Ends when

"A current off-boarding process is published, the Technical Team has what it needs to automate it, and Product Teams carry it out" (`bss:journey/customer-off-boarding-process-development`, outcome). Carrying it out, and building the tools, are not part of this capability.

## Exceptions

Settled by a recorded source:

- **Developing is not carrying out.** "Business Support develops the process, the Product Team carries it out, and the Technical Team builds the tools that automate it" (domain map, Decisions from review, "Who owns the end of a customer subscription (off-boarding)?"). Customer success & accounts carries it out, DevOps closes the customer's environment and Pricing & subscriptions ends the subscription ("Which subdomains hold customer off-boarding in each team?"; [Product Team policy](../../../product-team/knowledge-catalog/policies/team-carries-out-customer-off-boarding.md)).
- **The data rules are supplied, not set here.** Records management & retention supplies them (same decision); they are drafted and approved in [subscription-end data handling](subscription-end-data-handling.md), and a legal hold or a published retention period is not shortened by the process ([policy](../policies/retention-schedule-and-legal-holds-reach-everything.md)).
- **Designing the process is not legal advice.** A question of what a contract obliges, or which legal constraint applies to an ending, goes to the third-party expert service (graph, mode reason; [policy](../policies/legal-advice-from-third-party-expert-service.md); [contract obligation advice](contract-obligation-advice.md)).
- **A person leads.** AI drafts; a person holding the Contract counsel role leads the design (graph, mode reason; candidate).
- **The process approves no off-boarding.** Interfaces to Product Teams are "services or published constraints with help to meet them, never routine approval gates" (context-map design rules).
- **The tools are the Technical Team's to build, and it runs nothing**: the team runs them on its own product ([Product Team policy](../../../product-team/knowledge-catalog/policies/team-carries-out-customer-off-boarding.md), statement 4).
- **Only part of the process binds** (Legal 13). The data rules, legal holds and contract obligations inside the published process bind a Product Team; the rest of the process is a service the team may depart from, with a recorded reason.
- **A customer non-renewal enters the process** (Legal 9): it is recorded in Sales & customer contracts' register and goes to off-boarding; a written notice is prepared only where the contract requires one.
- **The process and the data rules are drafted in parallel** (Data Management & Security 15): only the process's data steps wait for approved rules, and the rules and the privacy check reach Automation & agent tooling inside the process Contract support supplies.

Not settled; each is an open question:

- A customer contract's ending terms and a data rule differ.
- Customer contracts differ from each other in what they provide for their ending.
- A product is retired and every subscription ends at once.
- A subscription stopped for non-payment passes to off-boarding.
- The process is revised while an off-boarding is under way.
- Where a team's recorded reason for departing from the process is kept.

## Rules it depends on

- [The team carries out customer off-boarding, by the process Business Support develops and with the tools the Technical Team builds](../../../product-team/knowledge-catalog/policies/team-carries-out-customer-off-boarding.md) (Product Team, draft). It states the same decision this team's domain map records; no Business Support policy restates it.
- [Legal advice comes from a third-party expert service](../policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft).
- [The retention schedule and legal holds reach everything Durion holds](../policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- Context map, design principle 2, "Enable, don't gate". Not a catalog rule.

No external constraint is linked: see Evidence.

## Used by

- Business Support: `bss:journey/subscription-end-data-disposition` (stage 1, "Supply of the data rules for off-boarding"); `bss:journey/customer-off-boarding-process-development` (stage 3, "Design of the process steps across the Product Team", and stage 4, "Publication of the process to Product Teams").
- Product Team: `pt:journey/customer-off-boarding` (stage 2).
- Technical Team: `tech:journey/off-boarding-automation-release` (stage 1), `tech:journey/off-boarding-automation-revision` (stage 1).

## Specification

[`../specifications/off-boarding-process-development.feature`](../specifications/off-boarding-process-development.feature)

## Contract

[`../contracts/off-boarding-process-development.md`](../contracts/off-boarding-process-development.md) (draft). The two context-map rows for this capability are realized in [`../contracts/contract-support-to-customer-success-accounts-customer-off-boarding-process.md`](../contracts/contract-support-to-customer-success-accounts-customer-off-boarding-process.md) and [`../contracts/contract-support-to-automation-agent-tooling-customer-off-boarding-process.md`](../contracts/contract-support-to-automation-agent-tooling-customer-off-boarding-process.md) (both draft).

## Evidence

The RAG holds no source on the ending of a subscription, on cancellation or renewal terms, on notice owed to a customer, or on the return and deletion of a customer's data, in the US (Delaware, federal law or the states involved, which are not listed) or in Canada. This entry states no law. The content of the off-boarding process is not in the repository.

## Open questions

1. *Closed by Legal 13:* the data rules, legal holds and contract obligations inside the process bind; the rest is a service a team may depart from with a recorded reason. The Product Team's off-boarding contract ("follows the process supplied from Contract support, and no other") now states an old position (listed for `pt-customer-experience`). Where the reason is recorded is open.
2. Is there one process for every product, or one per product or per contract form? The journey speaks of "a standard off-boarding process"; customer contracts may differ.
3. *Closed by Data Management & Security 15 (7 December 2026):* the process and the data rules are drafted in parallel, and only the data steps wait for approved rules.
4. Which prevails where a customer contract's ending terms and a data rule differ (the same question as subscription-end data handling, contract open question 3).
5. Hand-overs with no context-map row: the contract ending terms in from Sales & customer contracts; the data rules in from Records management & retention; feedback in from Customer success & accounts (the row runs out to the team only); the process to DevOps and Pricing & subscriptions, whose steps it holds; publication through the service catalog (`bss:journey/customer-off-boarding-process-development`, stage 4, uses service catalog publication).
6. Who, if anyone, releases the process besides the Contract counsel, for example the Records manager or the Privacy officer for its data steps, or the Product Teams it was "agreed with" (graph, mode reason). What "agreed with Product Teams" requires is not recorded.
7. How the process covers a product's retirement, where every subscription ends at once and notices are prepared in contract ending and transfer support (that entry's open question 7).
8. Whether a subscription stopped for non-payment enters the process, and when (gap in `mgmt:journey/non-payment-stop-and-resume`, stage 5).
9. What happens to an off-boarding under way when the process is revised.
10. What the law requires of the ending of a subscription and of the return and deletion of a customer's data (US federal and the states involved, not listed; Canada after): no source in the RAG.
11. Whether customer user accounts inside a product are removed under Identity & access management or by the Product Team alone (gap in `bss:journey/subscription-end-data-disposition`, stage 5); the process cannot name where that step sits until it is decided.
