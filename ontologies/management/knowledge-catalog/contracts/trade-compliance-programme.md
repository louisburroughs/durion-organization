---
id: mgmt:catalog/contract/trade-compliance-programme
status: accepted
steward: mgmt:role/trade-compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/trade-compliance-programme
graph_nodes: [mgmt:capability/trade-compliance-programme]
sources:
  - mgmt:catalog/capability/trade-compliance-programme
  - mgmt:catalog/specification/trade-compliance-programme
  - mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance
  - mgmt:catalog/contract/sanctions-and-export-screening
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 15)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-049)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-015, mgmt5-016)
---

# Trade-compliance programme: capability contract

Promises every Product Team a published programme and the guidance it needs to classify its own product, resting on outside counsel's identification of how the rules apply and decided by a person in Compliance; and promises that Compliance holds each team's classification for screening and never classifies a product itself. It states no law: the RAG holds no source on sanctions or export controls. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The question of how a rule applies | Which sanctions or export rule is in question, and about what (a product kind, a destination, a kind of party) | Trade compliance officer | no | when the programme is set or changed |
| *Proposed.* Counsel's identification | Outside counsel's answer to whether and how a sanctions or export rule binds the corporation (Management glossary) | External party: external legal counsel (Management context map, Regulatory advice) | no | always, before a version is published |
| The obligations register | Published obligations with their required controls (Management glossary) | Compliance (`mgmt:capability/obligations-register-publication`) | no | *Proposed:* Open: how the programme relates to it (entry, open question 6) |
| Trade-compliance advice | Advice on which constraints apply and why (Business Support glossary) | Regulatory & compliance advisory (Business Support Team). *Proposed:* Open: no context-map row carries it to Compliance | no | when the Trade compliance officer asks for it |
| The product's classification | How a Product Team has classified its own product, naming the product and the programme version it was made under (steward survey, Business Support, Legal 15) | Product engineering (Product Team) (`pt:capability/product-trade-classification`), handed back by a team member | no | when a team hands one over |
| A reserved sanctions or export-control matter a team referred | A sanctions or export-control matter a team referred to Compliance as reserved, passed on inside Compliance from `mgmt:capability/obligations-register-publication`, which receives every reserved matter (fourth open register, bss4-049; same subdomain, no new row). It is taken in by its own recording step, not by the hand-over to counsel (fifth open register, mgmt5-016) | Compliance (`mgmt:capability/obligations-register-publication`) | no | when a team refers one |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The published programme | Which parties and transactions are screened, against which restrictions, as decided by the Trade compliance officer | Every Product Team (Product engineering); Compliance, for screening | no |
| The classification guidance | What a team needs to classify its own product under the programme. *Proposed:* Open: its content (entry, open question 3) | Every Product Team (Product engineering) | no |
| *Proposed.* The question as put to outside counsel | The question of how a rule applies | External party: external legal counsel | no |
| The classification held | Each product's classification, recorded as the team handed it over, with the product and the programme version | Compliance (`mgmt:capability/sanctions-and-export-screening`) | no |

## Preconditions

1. *Proposed.* Outside counsel can be asked for its identification: the provider link is the Management context map row "External legal counsel | Compliance | Regulatory advice" (graph provider, candidate). Open: how counsel is engaged for this work (entry, open question 4).
2. Before a version is published: *Proposed:* counsel's identification for what the version states is recorded, and the Trade compliance officer has decided the version (scenarios "How sanctions and export rules apply to the corporation comes from outside counsel" and "The Trade compliance officer decides every version of the programme").
3. Before a classification is held: the Product Team has classified its own product under a published version and handed it over (`pt:capability/product-trade-classification`; policy point 2; scenario "A team's classification is held in Compliance for screening").

## Guarantees

1. Once a version is published, every Product Team can read the programme and its classification guidance, and the programme says which parties and transactions are screened and against which restrictions (scenario "Product Teams have what they need to classify their own product"; screening contract, precondition 2).
2. *Proposed.* The programme states how the rules apply only as outside counsel has identified it, and counsel's identification is recorded in Compliance (scenario "How sanctions and export rules apply to the corporation comes from outside counsel").
3. *Proposed.* No version is published that the Trade compliance officer has not decided; AI helps draft and analyse and decides nothing (scenario "The Trade compliance officer decides every version of the programme"; graph mode, candidate).
4. Compliance classifies no product: a team that asks has the guidance and may ask Business Support for advice, and the classification stays its own (scenario "Compliance does not classify a team's product"; policy points 2 and 3).
5. A classification a team member hands over is recorded in Compliance as given, without review, naming the product and the programme version it was made under, and is available to sanctions and export screening (scenarios "A team's classification is held in Compliance for screening" and "A classification is recorded as given"; `pt:journey/product-trade-classification`, outcome; steward survey, Business Support, Legal 15). A team member's question about classification enters advice at stage 1 of `bss:journey/trade-compliance-advice`, not here.
6. Advice informs the programme and does not decide it (policy point 3; `bss:catalog/contract/trade-compliance-advice`, guarantee 5).
7. A reserved sanctions or export-control matter a team referred is recorded in Compliance for the Trade compliance officer, who then decides whether a question goes to outside counsel; recording it approves or stops nothing the team does (fifth open register, mgmt5-016, consent; draft; no scenario yet).

## Error behaviour

All codes are new in this run and are reported for `errors.md`, except where marked.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The programme has not said what is screened, or against which restrictions | `mgmt.undecided.screening-scope-not-defined` (existing) | Nothing is published as the programme's scope on an assumption | Stops and raises the open question (entry, open question 1) |
| *Proposed.* Outside counsel does not deliver its identification, is late, or cannot say how a rule applies | `mgmt.provider-unavailable.trade-counsel-identification-not-delivered` | Nothing is published from it (guarantee 2). Open: what happens meanwhile | Asks counsel again; Open (entry, open question 4) |
| *Proposed.* A drafted version is to be published and the Trade compliance officer has not decided it | `mgmt.not-ready.trade-programme-version-not-decided` | The version is not published (guarantee 3) | Takes the draft to the Trade compliance officer |
| *Proposed.* The programme or the classification guidance is asked for and no version is published | `mgmt.not-ready.trade-programme-not-published` | Nothing is returned as the programme. *Proposed shape:* no scenario covers it | Waits for a published version; raises it with Compliance |
| Compliance is asked to classify a team's product | `mgmt.declined.product-classified-by-its-team` | Nothing is classified in Compliance (guarantee 4) | The team classifies its own product, with the guidance and, if it wishes, Business Support's advice |
| A classification is handed over without naming the product or the programme version, or not under a published version | `mgmt.not-ready.classification-not-identified` | Nothing is held (guarantee 5) | Completes the hand-over and hands it over again |
| *Proposed.* Trade-compliance advice is to reach Compliance and no context-map row or cross-domain contract carries it | `mgmt.undecided.trade-advice-route-to-compliance` | Nothing is assumed | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- `mgmt:catalog/policy/trade-compliance-programme-and-screening-sit-in-compliance`: guarantees 4 and 6, precondition 3 and the declined error.
- Graph mode and provider (AI-assisted, third-party; "legal judgement from outside counsel"; candidate): preconditions 1 and 2, guarantees 2 and 3. Not a catalog rule.
- No external constraint is enforced: no law on sanctions or export controls is in the RAG.

## Related capabilities

Only edges to capabilities of `bss:journey/trade-compliance-advice`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Sanctions and export screening (`mgmt:capability/sanctions-and-export-screening`) | requires | Trade-compliance programme | The screening's precondition 2 holds only because the programme says what is screened and against which restrictions (screening contract; guarantee 1 here) |
| Product trade classification (`pt:capability/product-trade-classification`) | requires | Trade-compliance programme | A team classifies "under the programme" (policy point 2), with the guidance this capability publishes (`pt:journey/product-trade-classification`, stage 1 before stage 4; guarantee 1 here) |

No edge is reported to `bss:capability/trade-compliance-advice`: in this journey advice comes before the programme (stage 2, stage 4), and in `pt:journey/product-trade-classification` after it (stage 3, stage 1), so no order holds. None is reported to contract drafting or template maintenance: no source joins them to the programme. Holding a classification depends on the team's hand-over (precondition 3), but the classification itself requires the programme, so the hand-back is not reported as a second `requires`.

## Links

- Capability entry: [`../capabilities/trade-compliance-programme.md`](../capabilities/trade-compliance-programme.md)
- Specification: [`../specifications/trade-compliance-programme.feature`](../specifications/trade-compliance-programme.feature)
- Rules: [`../policies/trade-compliance-programme-and-screening-sit-in-compliance.md`](../policies/trade-compliance-programme-and-screening-sit-in-compliance.md)
- Decisions: Management domain map, Decisions from review, "Who owns trade compliance (sanctions screening, export control, product classification)?"
- Cross-domain contracts it relies on: [`compliance-to-product-engineering-trade-compliance-programme-and-classification`](compliance-to-product-engineering-trade-compliance-programme-and-classification.md) (draft; the programme and classification half of the row); [`compliance-to-sales-customer-contracts-trade-screening`](compliance-to-sales-customer-contracts-trade-screening.md) (draft; the screening referrals and results, on the row Compliance to Sales & customer contracts, Q-032).

## Open questions

1. What the programme covers (entry, open question 1); until then guarantee 1 cannot be met in full and screening cannot clear anyone.
2. *Decided 7 December 2026 (steward survey, Business Support, Legal 15):* Compliance records a classification as given, naming the product and the programme version (guarantee 5). `mgmt.undecided.classification-review-by-compliance` is no longer raised here.
3. The content of the classification guidance (entry, open question 3).
4. How outside counsel is engaged, and what happens when it does not deliver (entry, open question 4).
5. The route for Business Support's advice to Compliance (entry, open question 5).
6. The relation of the programme to the obligations register (entry, open question 6).
7. Whether a programme change obliges reclassification, and whether a classification made under an earlier version still holds (entry, open questions 7 and 8).
