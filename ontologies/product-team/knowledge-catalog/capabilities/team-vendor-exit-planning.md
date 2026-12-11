---
id: pt:catalog/capability/team-vendor-exit-planning
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/team-vendor-exit-planning]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/capability/team-vendor-management
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - bss:catalog/policy/procurement-advice-is-advisory
  - bss:catalog/contract/contract-ending-and-transfer-support
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 15)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance other 18)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 2)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L3)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-005)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-051)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-26)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-061, Q-062)
---

# Team vendor exit planning

Assessing how far the product depends on each of the team's own vendors and preparing how to replace one, including a second source and the return of data. In the journey "Financial wind-down of a retired, sold or transferred product" it is used at the stage where the product's suppliers are settled and cards withdrawn.

This is a candidate capability (`props.status: candidate`, `props.basis: proposal` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Purchasing & outside services**, in the Product Team's **Finance** domain (`pt:subdomain/purchasing-outside-services`). The domain map: "Buying for the product and managing the team's own vendors within its limits, with Business Support's sourcing and vendor advice. The Management Team's Payables pays."

The graph relates the capability to five subdomains outside its own. Two of these edges are to be removed (open register 2, Q-061 option A and Q-062, second confirmation cycle, 10 December 2026): the edge to **Procurement**, since the boundary stays in precondition 2, guarantees 3 and 7 and the `governed_by` edge to `mgmt:catalog/policy/corporate-buying-sits-in-procurement`, and the edge to **Enterprise risk**, since a team vendor's risk reaches it only inside the team's one risk report (L3). Both bullets are kept below for the record until the graph changes. The graph also gains `pt:capability/vendor-data-recovery` `requires` this capability (The Board's answer C-26, item 4).

- **Vendor management** (Business Support Team): vendor-management advice, over the context-map row "Purchasing & outside services | sourcing and vendor advice | Into the Product Team".
- **Procurement** (Management Team): "the vendors every product depends on, with their supplier risk and exit planning". The context-map row "Purchasing & outside services | Contracts with vendors every product depends on | Into the Product Team" carries the contracts; no row carries supplier risk or exit plans either way (open question 4). For a team's own vendor nothing goes to Procurement: decided 10 December 2026 (pt2-005), stage 5 of `pt:journey/team-vendor-exit` no longer uses `mgmt:capability/supplier-risk-and-exit-planning`; it becomes "Input to the team's risk report" and uses `pt:capability/team-risk-reporting` only, and the journey hands to "Management: Enterprise risk, through pt:capability/team-risk-reporting".
- **SRE** (Product Team, Product Development domain): "source of which vendor services the product's reliability depends on". No context-map row carries it (open question 4).
- **Enterprise risk** (Management Team): "destination of supplier risk the team reports". Decided 9 December 2026 (open point 2): a team vendor's risk reaches Enterprise risk through the team's own risk report; the team makes and keeps its own supplier risk result, with Procurement Advisory's guidance and checklist on request, and nobody outside the team approves it. Decided 9 December 2026 (L3): the dependency and second-source view is an input to the team's one risk report (`pt:capability/team-risk-reporting`, Project management), which sends it to Enterprise risk; the vendor risk is not sent by a route of its own. The Product Team context map's row from Purchasing & outside services to the Management Team becomes an internal input (the cartographer's change).
- **Automation & agent tooling** (Technical Team): "watch on AI model providers; notice to the team when a model changes or is ending" (domain map, Decisions from review, "Who watches the risk from AI agents and from the AI model providers they depend on?"). The notice goes to Product engineering, which passes it to Purchasing & outside services and to SRE inside the team; each Product Team records the AI models it depends on with the components it ships (steward survey, Finance other 18). No context-map row inside the team yet carries the notice from Product engineering to this subdomain (open question 4).

The vendors themselves are external parties ("Outside service providers | Purchasing & outside services | services within limits | Two-way"), met through an anti-corruption layer.

*Proposed:* this entry calls what the capability produces, for one team vendor, the **vendor dependency assessment** (how far the product depends on the vendor) and the **vendor exit plan** (how the vendor would be replaced, with a second source and the return of data). The names are shape only; no source names them.

## Roles

Candidates from the graph. None is agreed.

- **Accountable:** Team purchasing coordinator (`pt:role/team-purchasing-coordinator`).
- **Contributing:** Team finance steward (`pt:role/team-finance-steward`): "Cost of a second source or replacement vendor".
- **In "Financial wind-down of a retired, sold or transferred product", stage 3:** Team purchasing coordinator, beside the Payables specialist (Management Team).

## How it is done

Candidate, from the graph:

- **Mode:** AI-led and human-approved.
- **Provider:** in-house.
- **Reason given in the graph:** "AI can assess dependency and draft exit plans from contracts and usage; the team approves which risks to accept."

The reason says "the team approves"; the accountable role in the graph is the Team purchasing coordinator. This capability drafts and approves the team's own dependency assessment and exit plan; Business Support hands over advice only (Finance 15). Changed by The Board's role answer R-37 (third open register, 10 December 2026): the exit plan is approved by the team's consensus, as are a renegotiation and an exit; the Team purchasing coordinator prepares the plan and the Consensus facilitator records the decision (R-34). This replaces the reading of Finance 7 (plans stand on the accountable role's approval) for exit plans, The Board confirmed on 10 December 2026 that R-37 governs: a vendor exit plan, renegotiation and exit rest on the team's consensus (K-14).

## Starts when

- A vendor contract approaches renewal or a periodic vendor review is due, and dependency and cost are to be assessed (Product Team journey map, "Reviewing and renewing a team vendor", stage 2).
- A team vendor fails, announces the end of a service or model, or the team decides not to renew, and the exit plan is to be activated (Product Team journey map, "Exiting or replacing a team vendor", stage 2).
- The Management Team has decided to retire, sell or spin off the product, and its vendor contracts are to be ended and its suppliers settled (Product Team journey map, "Retiring a product", stage 5; Management journey map, "Financial wind-down of a retired, sold or transferred product", stage 3).
- The team prepares for the loss of a critical vendor with Business Support's advice (Business Support journey map; `bss:journey/vendor-dependency-preparation`, stages 1 and 5).

## Ends when

- The vendor dependency assessment and the vendor exit plan for the team vendor stand, on the team's consensus (R-37).
- For a product that ends: not specified here. The graph description speaks of replacing a vendor; what the plan holds when no vendor is replaced, and what it passes to Payables and to Company card administration at stage 3 of the wind-down, is not recorded (question 2).

## Exceptions

- **The vendor is one every product depends on.** Its contract, the relationship, supplier risk and exit planning sit in Procurement (Management Team); it is not planned here (Management domain map, Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?": "Procurement, including supplier risk and exit planning"; [`corporate-buying-sits-in-procurement`](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md)). Procurement prepares its risk assessment and exit plan with the CTO's agreement, the Management Team decides an exit by consensus, and a product's end leaves shared vendors untouched (Finance 13).
- **Advice differs from the team's view.** Vendor dependency advice and renewal and exit advice are advice only; Business Support drafts no plan for the team, and the team drafts and approves its own (Finance 15; [`procurement-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/procurement-advice-is-advisory.md)). For a vendor already failing, Renewal and exit advice covers the way out (Finance 15).
- **The drafted plan is not approved.** It does not stand (graph mode; candidate).
- **The plan is taken as the exit itself.** A plan ends no contract, gives no notice and pays no supplier: notices and terminations are prepared in Contract support (Business Support Team) "for the Product Team or the Management Team to carry out" (graph description of `bss:capability/contract-ending-and-transfer-support`), and the Management Team's Payables pays (domain map).
- **The provider is not a team vendor.** A provider is a team vendor only once its signed contract is filed ([Team vendor management](team-vendor-management.md)); whether a plan may be prepared for a provider not yet in the team vendor record is not recorded (question 6).

## Rules it depends on

- [Buying for the corporation sits in Procurement](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md) (`mgmt`, policy), point 2: Product Teams manage their own vendors within their limits, with Business Support's advice.
- [Procurement advice is advisory: the team buys](../../../business-support/knowledge-catalog/policies/procurement-advice-is-advisory.md) (`bss`, policy).

Recorded statements with no rule entry of their own:

- "Who places a team's orders and manages its vendors? The Product Team itself, within its limits, with Business Support's advice. The Management Team's Payables pays." (Product Team domain map, Decisions from review).
- Supplier risk and exit planning for a vendor every product depends on sit in Procurement (Management domain map, Decisions from review).
- The Technical Team's Automation & agent tooling watches model providers and tells the teams when a model changes or is ending (Product Team domain map, Decisions from review).

No legal point is stated. What a vendor must return or delete when a contract ends, and what Durion must do with data a vendor holds, depend on the contract and on law (US federal and the states involved, which are not listed; Canada); the RAG holds no source for it.

## Used by

| Journey | Stage |
| --- | --- |
| `mgmt:journey/product-financial-wind-down`, Financial wind-down of a retired, sold or transferred product | 3, Settlement of the product's suppliers and withdrawal of cards |
| `pt:journey/team-vendor-review-and-renewal`, Reviewing and renewing a team vendor | 2, Assessment of dependency and cost |
| `pt:journey/team-vendor-exit`, Exiting or replacing a team vendor | 2, Activation of the exit plan and choice of replacement |
| `pt:journey/product-retirement`, Retiring a product | 5, Ending of vendor contracts |
| `bss:journey/vendor-dependency-preparation` | 1, Identification of critical vendors; 5, Team decision on what to prepare |
| `bss:journey/recruiting-partner-exit` | 1, Exit planning with the team |

## Specification

[`../specifications/team-vendor-exit-planning.feature`](../specifications/team-vendor-exit-planning.feature)

## Contract

[`../contracts/team-vendor-exit-planning.md`](../contracts/team-vendor-exit-planning.md) (draft)

## Open questions

For the steward:

1. Settled (Finance 15; R-37, third open register, 10 December 2026): the plan is drafted in this capability and approved by the team's consensus; Business Support hands over advice only. `bss:journey/vendor-dependency-preparation`, stage 5, still uses Consensus decision-making; that journey is Business Support's.
2. **What the capability does when the product ends.** The description is about replacing a vendor. At stage 3 of the wind-down nothing is replaced: suppliers are settled and cards withdrawn. A product's end leaves shared vendors untouched (Finance 13). Whether ending every team vendor at a product's end is this capability, Team vendor management or Product retirement execution, and what it hands to Payables and Company card administration, is not recorded.
3. **Who carries out the exit** (gives notice, ends the contract, sees the data returned). Contract support prepares documents "for the Product Team or the Management Team to carry out"; no source says which, or where in the Product Team. Settled in part (pt2-051, 10 December 2026): the return of data at stage 4 of `pt:journey/team-vendor-exit` ("Return of data and closure of the contract") sits in `pt:capability/vendor-data-recovery` (DevOps), alongside `bss:capability/contract-ending-and-transfer-support`, which passes it what the vendor contract obliges on data return. Who decides renewals and exits inside Purchasing & outside services stays a role question (register row pt2-071).

Parked:

4. **Four hand-overs with no context-map row**: from SRE (which vendor services reliability depends on); to Enterprise risk (supplier risk the team reports; settled by L3: it goes inside the team's risk report); to and from Procurement (supplier risk and exit plans for shared vendors); from Product engineering (the model change or end notice it passes on, Finance other 18) to this subdomain.
5. **What a dependency assessment tests, and when a vendor counts as one the product depends on**, is not recorded; Business Support's vendor dependency advice is advice.
6. **Whether a plan may be prepared before the provider is a team vendor** (before its contract is signed and filed).
7. **Whether the assessment and the plan are part of the team vendor record**, and so follow the retention schedule and legal holds.
8. **Personal data.** A plan names the kinds of data a vendor holds, which may include customers' personal data, and may name a vendor's contact. Which facts are held is not recorded.
9. **Sale, spin-off or transfer.** Whether vendor arrangements pass with the product is open (`pt.undecided.product-handover-scope`); the plan for a vendor whose contract is assigned and not ended is not described.
