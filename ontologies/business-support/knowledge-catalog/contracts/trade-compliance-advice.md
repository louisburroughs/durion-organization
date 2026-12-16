---
id: bss:catalog/contract/trade-compliance-advice
status: accepted
steward: bss:role/regulatory-advisor
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/trade-compliance-advice
graph_nodes: [bss:capability/trade-compliance-advice]
sources: [bss:catalog/capability/trade-compliance-advice, bss:catalog/specification/trade-compliance-advice, bss:catalog/policy/legal-advice-from-third-party-expert-service, bss:catalog/contract/contract-drafting, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 2)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 15)"]
---

# Trade compliance advice: capability contract

Promises a Product Team, or the Management Team's Compliance, that asks which sanctions and export-control constraints apply advice from the third-party expert service, passed on only after the Regulatory advisor has approved it; and promises that the advice classifies no product, screens nobody and decides no deal. It sits in Regulatory & compliance advisory. It states no law: the RAG holds no source on sanctions or export controls. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The trade question | What is asked: about a product and its classification, a customer, a deal, a vendor or the programme | The one who asks: Product Development or Sales & customer contracts (Product Team), Compliance (Management Team) (graph, `relates_to`). In `bss:journey/contract-request-to-signature`: Open (entry, open question 8) | Open: yes where a customer or counterparty is a person (entry, open question 5) | always |
| The jurisdictions involved | Which countries the product, the customer or the deal touches | The one who asks | no | when known; where it is not, see guarantee 2 |
| The product's technical characteristics | What the team's classification rests on | Product Development (Product Team); the classification itself stays there | no | for a classification question |
| The outside service's advice | Which constraints apply and why, in the service's own terms | External party: the third-party expert service | Open, as the question | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The question as put to the outside service | The trade question, as needed for the advice | External party: the third-party expert service | Open, as the question |
| The approved trade-compliance advice | Which sanctions and export-control constraints apply, why, the jurisdiction of each, and any point left open | The one who asked. Open: no context-map row carries it (open question 1) | no |
| The trade-compliance terms for a contract | The terms a contract must carry | Contract support (context map, section 1, "regulatory terms") | no |
| *Proposed.* The record of the approval | That the Regulatory advisor approved the advice before it was passed on | Regulatory & compliance advisory | no |

## Preconditions

1. A Product Team or Compliance has asked a trade question and has said what it is about (entry, "Starts when"; scenario "A team is advised which sanctions and export-control constraints apply"). The request is theirs; this capability asks nothing of a team that has not asked.
2. The third-party expert service can be instructed (`bss:catalog/policy/legal-advice-from-third-party-expert-service`). Open: which capability puts the service in place.
3. Before any advice is passed on: the Regulatory advisor has approved it (scenario "Advice reaches the one who asked only after the Regulatory advisor has approved it").

## Guarantees

1. The one who asked is told which sanctions and export-control constraints apply, and why (scenario "A team is advised which sanctions and export-control constraints apply").
2. Each constraint names the jurisdiction it comes from. Where the answer depends on a US state or a country that is not recorded, the advice names that as an open point and none is chosen (same scenario; `CLAUDE.md`, Jurisdiction).
3. The constraints stated are those the third-party expert service gave, and no advice is passed on until the Regulatory advisor has approved it (scenario "Advice reaches the one who asked only after the Regulatory advisor has approved it").
4. It classifies no product: any member of a Product Team who asks how to classify has advice, naming the product and the programme version it was given against, and the classification stays the team's own, which Compliance records as given (Legal 15; scenario "The Product Team classifies its own product").
5. It screens nobody and decides no screening result: the programme and the screening stay with the Management Team's Compliance (scenario "The programme and the screening stay with Compliance").
6. It neither approves nor refuses a deal or a customer; it is advice (entry, Exceptions; context map, design principle 2; same scenario).
7. Where the approved advice names trade-compliance terms a contract must carry, Contract support knows which (scenario "The trade-compliance terms a contract must carry reach Contract support").
8. On a contract, trade advice is asked only where Contract support sees a trade question; it is not a condition of every contract's signature, and sanctions screening follows Compliance's programme (Legal 2; scenario "Trade advice on a contract is given only where Contract support sees a trade question").

## Error behaviour

Codes marked *new* are proposed in this run and are not in `errors.md` yet.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The question does not say what it is about clearly enough to put to the outside service | `bss.not-ready.trade-question-not-stated` (*new*) | Nothing is handed to the outside service. *Proposed shape:* no scenario covers it | States the product, customer or deal and what is asked, then asks again |
| Advice is asked for and the Regulatory advisor has approved none | `bss.not-ready.trade-advice-not-approved` (*new*) | Nothing has been passed on (guarantee 3) | Waits; asks the Regulatory advisor |
| *Proposed.* The Regulatory advisor does not accept what was prepared from the service's advice | `bss.declined.trade-advice-not-accepted` (*new*) | The advice does not stand and is not passed on. Open: what happens next | The Regulatory advisor has it prepared again or goes back to the service |
| This capability is asked to classify a product, to screen a customer or decide a screening result, or to approve or refuse a deal | `bss.declined.trade-advice-decides-nothing` (*new*) | Nothing is classified, screened, approved or refused here (guarantees 4 to 6) | Classification: the Product Team. Screening: the Management Team's Compliance. The deal: the team |
| *Proposed.* The outside service does not deliver its advice | `bss.provider-unavailable.legal-expert-service-not-delivered` | No advice is passed on, and none is given in its place (guarantee 3). Open: what happens next | Open (entry, open question 9) |
| *Proposed.* The question would carry a person's identity to the outside service | `bss.undecided.personal-data-to-legal-expert-service` | Nothing that identifies a person is handed over on an assumption | Stops and raises the open question (entry, open question 5) |
| *Proposed.* The advice is to pass to Compliance or a Product Team and no context-map row or cross-domain contract carries it | `bss.undecided.trade-advice-handover-message` (*new*) | Open | Stops and raises the open question (open question 1) |
| *Proposed.* The advice says a deal or a customer cannot go ahead, and it must be known what follows | `bss.undecided.trade-advice-against-a-deal` (*new*) | Nothing is assumed; the advice stands as advice | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: precondition 2, guarantee 3 and the provider-unavailable error.
- Business Support domain map, Decisions from review, "Who owns trade compliance (sanctions screening, export control, product classification)?": guarantees 4 and 5 and the declined error. A recorded decision; no catalog rule states it yet.
- Context map, design principle 2 ("Enable, don't gate"), and the Regulatory advisor's description ("without holding a veto"): guarantee 6. Not a catalog rule.
- Repository jurisdiction convention (`CLAUDE.md`): guarantee 2. Not a catalog rule.
- No external constraint is enforced: no law on sanctions or export controls is in the RAG.

## Related capabilities

Only edges to capabilities of `bss:journey/contract-request-to-signature`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/trade-compliance-advice` | precedes | `bss:capability/contract-drafting` | Stage 3, identification of the terms the contract must carry, before stage 4. Not `requires`: contract drafting's precondition 4 holds only "where the contract must carry regulatory terms", and it names Regulatory & compliance advisory, not this capability alone |

No edge is reported to the capabilities that share stage 3 (`bss:capability/legal-constraint-explanation`, `bss:capability/privacy-requirements-publication`, `bss:capability/vendor-security-requirements`): no source says whether they run together or in an order. None is reported to `bss:capability/contract-template-maintenance` (stage 2): in `bss:journey/trade-compliance-advice` the order is the reverse (advice at stage 2, templates at stage 5).

## Links

- Capability entry: [`../capabilities/trade-compliance-advice.md`](../capabilities/trade-compliance-advice.md)
- Specification: [`../specifications/trade-compliance-advice.feature`](../specifications/trade-compliance-advice.feature)
- Rules: [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md)
- Decisions: Business Support domain map, Decisions from review, "Who owns trade compliance (sanctions screening, export control, product classification)?"; "Is legal advice given in-house or by an outside expert service?"
- Cross-domain contracts it relies on: none exists. The rows "obligations" (two-way, with the Management Team's Compliance) and "compliant-path design" (two-way, with Product Teams) have no contract, and neither names trade-compliance advice.

## Open questions

1. No context-map row carries trade-compliance advice to Compliance or to a Product Team, so no cross-domain contract was written (entry, open question 1). Needs agreement from `mgmt-risk-compliance` and the Product Team's agents.
2. What follows when the advice says a deal cannot go ahead (entry, open question 3).
3. What the Regulatory advisor's approval covers (entry, open question 4); guarantee 3 says only that it comes first.
4. Personal data in a trade question, and what may go to the outside service (entry, open question 5).
5. *Closed by Legal 2:* in `bss:journey/contract-request-to-signature`, stage 3, Contract support asks only where it sees a trade question (guarantee 8).
6. Outside law on sanctions and export controls: no source in the RAG (US federal first, then Canada; other countries where Durion sells).
7. What happens when the service cannot deliver or the advice is not accepted; whether the advice is kept (entry, open questions 6 and 9).
