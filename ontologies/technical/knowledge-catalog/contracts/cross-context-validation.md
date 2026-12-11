---
id: tech:catalog/contract/cross-context-validation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/cross-context-validation
graph_nodes: [tech:capability/cross-context-validation]
sources:
  - tech:catalog/capability/cross-context-validation
  - tech:catalog/specification/cross-context-validation
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/sandbox-provisioning
  - tech:catalog/contract/non-production-isolation
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 15)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 4)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-034)
  - ontologies/management/domain-models/reviews/open-register-2/register-technical.md (tech2-035)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 15)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-70, P-77, P-78; tech3-034)
  - "ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-21; tech5-067: public data that relates to a person stays out of a sandbox)"
---

# Cross-context validation: capability contract

Promises Packaging & dissemination, and the teams that may later pick an item up, that an item is a validated innovation only once the Innovation generalizer has approved a validation result showing it works beyond its origin, and that validation runs only in the Technical Team's isolated tools-development sandboxes, never in production. Written for `tech:journey/domain-agent-tooling-release`, stage 4. The names "validation result" and "approved validation result", and the grouping of inputs and outputs, are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The item to validate | In this journey, agent tooling implementing a published domain agent method, built and tested in a sandbox; generally, a generalized innovation | Automation & agent tooling (Agent tooling from methods; Agent tooling engineer). Open: no context-map row (entry, open question 1). Otherwise Generalization & validation itself (Innovation generalization) | no | always |
| The origin of the item | Which team and product the item was built for or discovered in, so that "beyond its origin" can be judged. For agent tooling, the team whose method or process it was built from (steward survey decision, AI & Agent Engineering 11) | Innovation generalizer; Agent tooling engineer | no | always |
| Use beyond the origin team | That agent tooling is in use beyond its origin team, in at least one product (AI & Agent Engineering 11, "as in Experimentation & Innovation 10"): at least one Product Team other than the origin team (The Board, P-77, tech3-060, 10 December 2026). Open: which record shows it | Open | no | for agent tooling built from a domain agent method or from another team's process |
| A validation sandbox | A tools-development sandbox provisioned for the validation and kept isolated | Tools-development sandboxes (Sandbox provisioning, guarantee 1; Non-production isolation, guarantees 1 and 2); Sandbox steward | no | for a run in the Technical Team's own sandboxes |
| A Product Team's choice to host a validation run | That a willing Product Team has chosen to run the validation in its own product-development sandbox, and what that run showed | The Product Team's SRE (`pt:subdomain/sre`; Sandbox environment provisioning, its own product-development sandbox; Q-126, on the Product Team's own terms (Experimentation & Innovation 14 covers only the Technical Team's experiments, K-16; P-66 governs a Product Team's trials)), on the two-way row Generalization & validation to a willing Product Team's SRE: the item to validate and its checks out, the outcome of the run back (tech3-034, settled in round 3 of the third open register; to be drawn by the cartographer) | no | for a run in a Product Team's own sandbox |
| Ontology validation tooling | Tooling to check an item that touches product ontologies | Ontology quality toolsmith (graph). Open: no context-map row from Ontology quality & validation tooling (entry, open question 7) | no | when the item touches product ontologies |
| The approval | Approved or declined, as a true account of the trials | Innovation generalizer (`tech:role/innovation-generalizer`) | no | before any result stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The validation result, awaiting approval | The trials run, the contexts tried, and where the item worked and where it did not | Innovation generalizer | no |
| The approved validation result | Where the item was shown to work beyond its origin and where it was not | Packaging & dissemination, with the item, as a validated innovation when it was shown to work (row "validated innovations"); Innovation disseminator. Open: whether the Agent tooling engineer is told (entry, open question 4) | no |
| That the validation result was declined | That the prepared result does not stand | Innovation generalizer; whoever prepared it | no |
| Agent tooling returned on failure | That agent tooling was not shown to work beyond its origin and goes back for change | Automation & agent tooling (Agent tooling engineer) (AI & Agent Engineering 11, "return on failure"). Open: no context-map row (entry, open question 1) | no |

## Preconditions

1. An item to validate has been handed over: in this journey, agent tooling built and tested in a tools-development sandbox (journey stage 3; specification, first scenario, Given). Open: by which route (entry, open question 1).
2. For a run in the Technical Team's own sandboxes: a tools-development sandbox has been provisioned for the validation (`tech:catalog/contract/sandbox-provisioning`, precondition 1 lists "a validation" as a need, guarantee 1; graph `relates_to` Tools-development sandboxes). For a run in a Product Team's own product-development sandbox: that team has chosen to host it (guarantee 10).
3. A tools-development sandbox used for it is kept separate from production and from Product Teams' sandboxes (`tech:catalog/contract/non-production-isolation`, guarantees 1 and 2; third scenario).
4. For a result to stand: a validation result has been prepared from trials in other contexts (graph mode reason; first and second scenarios). For the result to show the item working beyond its origin, it passed in at least two products other than the origin team's, each with its own ontology, and at least one of them is a real Product Team's product (The Board, P-70, tech3-053, 10 December 2026).
5. For a result to stand: the Innovation generalizer has approved it (graph mode reason; first and second scenarios).
6. For a result on agent tooling built from a domain agent method or from another team's process to show it working beyond its origin: the tooling is in use beyond its origin team, in at least one product ("Agent tooling counts as working beyond its origin only in use beyond its origin team"; steward survey decision, AI & Agent Engineering 11). The Technical Team's own trials still run only in its sandboxes (guarantee 3); the use in a product is the Product Team's own.

## Guarantees

1. An approved validation result states where the item was shown to work beyond its origin and where it was not, and an item shown to work passes to Packaging & dissemination as a validated innovation ("An approved validation result passes a validated innovation on for packaging"; context-map row "validated innovations").
2. A prepared result that the Innovation generalizer has not approved, or has declined, makes no item a validated innovation, and nothing passes on it ("A prepared validation result is not a validation until the Innovation generalizer approves it").
3. The Technical Team's validation runs only in a tools-development sandbox kept separate from production and from Product Teams' sandboxes; nothing is validated in production or in a product's production environment ("The Technical Team validates only in its isolated tools-development sandboxes, never in production"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1). The one other place a run may take place is a willing Product Team's own product-development sandbox, on guarantee 10.
4. An item the approved result does not show working beyond its origin is not handed to Packaging & dissemination as a validated innovation ("An item not shown to work beyond its origin is not handed on").
5. A validation result obliges no team to adopt the item and approves nothing in any product (Technical domain map, purpose, "Demonstrate, don't police"). No scenario states it.
6. When the item is agent tooling, the validation checks, as one of its checks beyond the origin context, that the tooling still leaves meaning to human stewards in other teams' contexts; an approved result states whether it does, and tooling shown to decide meaning itself in another team's context is not shown to work there ("Agent tooling is checked for leaving meaning to human stewards in other teams' contexts"; steward survey decision, Experimentation & Innovation 15; product ontology guidelines, rule 5).

7. Agent tooling built from a domain agent method or from another team's process follows the full innovation path: an approved result showing it working beyond its origin passes on to Reuse readiness assessment, and tooling not shown to work is returned to Automation & agent tooling ("Agent tooling not shown to work beyond its origin is returned"; steward survey decision, AI & Agent Engineering 11).
8. Pipeline tooling is not validated here: CI/CD practices & pipeline tooling releases it directly to the Product Teams (steward survey decision, Delivery Practices & Tooling 4). No scenario states it.
9. No customer or personal data is used in a validation run in the Technical Team's sandboxes: only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts (steward survey decision, AI & Agent Engineering 12; The Board, P-78, tech3-061, 10 December 2026; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, points 3 and 4). A run in a Product Team's own sandbox follows that team's data rule (guarantee 10).
10. A validation run takes place in a Product Team's own product-development sandbox only at that team's choice, never as a gate or a request it must grant: the Product Team runs it there, Generalization & validation supplies the item and the checks, data in that sandbox is governed by the Product Team's own rule (Product Team decision Product Development 15) and customer data is used only as Business Support's privacy rules allow; the run does not pass through the Product Team's local innovation trials and adds no step before its innovation sharing. A team that does not offer its sandbox is simply not a validation context ("A validation run takes place in a Product Team's own sandbox only at that team's choice"; Q-126, on the Product Team's own terms (Experimentation & Innovation 14 covers only the Technical Team's experiments, K-16; P-66 governs a Product Team's trials); `pt-product-development` and `pt-product-evolution` can live with it).
11. An approved result shows an item working beyond its origin only where it passed in at least two products other than the origin team's, each with its own ontology, at least one of them a real Product Team's product ("An item counts as working beyond its origin only in two other products"; The Board, P-70, tech3-053, 10 December 2026).

Not promised, because nothing recorded supports it: what happens to an item other than agent tooling that does not hold up (open question 4).

## Error behaviour

`tech.undecided.sandbox-data-rules-not-stated` (retired by K-21; settled by `tech.declined.data-not-allowed-in-sandbox`) exists (raised by Sandbox provisioning; narrowed by P-78); `tech.declined.data-not-allowed-in-sandbox` and `tech.not-ready.validation-contexts-too-few` are new with the third open register (notes `open-register-3/apply-3/tech-experimentation-innovation.md`); the other codes are new and are reported in the run notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Validation is asked for and no item has been handed over | `tech.not-ready.nothing-to-validate` | Nothing is run (precondition 1) | Hands the built and tested tooling, or the generalized innovation, over first |
| Validation is to run and no isolated tools-development sandbox is ready for it | `tech.not-ready.validation-sandbox-not-ready` | Nothing is run anywhere else (preconditions 2 and 3; guarantee 3) | Asks the Sandbox steward for a sandbox, then tries again |
| A validation result is to be approved or declined and none has been prepared | `tech.not-ready.validation-result-not-prepared` | Nothing is approved (precondition 4) | Has the trials run and the result prepared first |
| The Innovation generalizer declines the validation result | `tech.declined.validation-result-not-accepted` | The item is not a validated innovation; nothing passes on (guarantee 2) | Has the trials rerun or the result corrected, and proposes it again |
| A validation result is asked for an item and none has been approved | `tech.not-found.validation-result-not-found` | Nothing is returned; no prepared result is returned in its place | Checks whether the item has been validated |
| A validation run is asked for in production or in a product's environment | `tech.declined.validation-in-production` | Nothing runs there (guarantee 3) | Validates in a tools-development sandbox |
| A result is to show an item working beyond its origin and it did not pass in at least two products other than the origin team's, each with its own ontology, at least one a real Product Team's product | `tech.not-ready.validation-contexts-too-few` (new; replaces `tech.undecided.validation-contexts-not-defined`, P-70) | The item is not shown to work beyond its origin (guarantee 11) | Runs further trials in other products, or approves a result that shows the item not working beyond its origin |
| A result is to show agent tooling working beyond its origin and the tooling is not in use beyond its origin team in at least one product | `tech.not-ready.agent-tooling-not-used-beyond-origin` (new; **Proposal** wording of `tech-ai-agent-engineering`, open register 2, FINAL-SET tech2-034) | The tooling is not shown to work beyond its origin (precondition 6) | Waits for use beyond the origin team, or approves a result that shows it not working there, and the tooling is returned |
| The built tooling is to come to this subdomain from Automation & agent tooling, and no agreed link carries it | `tech.undecided.agent-tooling-to-validation-route` | Nothing is taken in on an unrecorded link | Stops and raises the open question (entry, open question 1) |
| A validation run in a Technical Team sandbox needs customer, personal or practitioner data, or any data other than synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts | `tech.declined.data-not-allowed-in-sandbox` (new, P-78) | No such data is used (guarantee 9) | Runs on synthetic data, or offers the run to a willing Product Team's own sandbox under its data rule (guarantee 10) |
| Data other than synthetic data, the team's own test accounts, public data that relates to no person or Durion's own non-personal artifacts is to go into the sandbox (customer or personal data never does; K-21, The Board, 10 December 2026; replaces the earlier open question) | `tech.declined.data-not-allowed-in-sandbox` | That data does not enter; the rest of the work goes on without it | Declines that data and says which kinds are allowed |
| A validation result for agent tooling is to be approved and it does not state whether the tooling leaves meaning to human stewards in other teams' contexts | `tech.not-ready.steward-meaning-check-missing` | Nothing is approved (guarantee 6) | Runs the check and states its result, then proposes the result again |

## Rules enforced

- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (point 1): precondition 3, guarantee 3, `tech.declined.validation-in-production`.
- Technical domain map, purpose, "Demonstrate, don't police" (no catalog entry): guarantee 5.
- Product ontology guidelines, rule 5, "Domain agents propose; human stewards decide meaning" (Established; [`guidelines/product-ontology/README.md`](../../../../guidelines/product-ontology/README.md); no catalog entry): guarantee 6, as checked by Experimentation & Innovation 15.
- The capability's candidate mode (graph: "a role holder approves each validation result"): preconditions 4 and 5, guarantees 1 and 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `tech:journey/domain-agent-tooling-release` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Agent tooling from methods (`tech:capability/agent-tooling-from-methods`) | precedes | Cross-context validation | Stage 3 before stage 4; the tooling validated is what stage 3 builds (precondition 1). Not `requires`: no agreed link brings the tooling to this subdomain (entry, open question 1) |
| Cross-context validation | requires | Sandbox provisioning (`tech:capability/sandbox-provisioning`) | Precondition 2 holds only because Sandbox provisioning set the sandbox up (its guarantee 1; its precondition 1 names "a validation" as a need) |
| Cross-context validation | requires | Non-production isolation (`tech:capability/non-production-isolation`) | Precondition 3 holds only because Non-production isolation keeps the sandbox separate (its guarantees 1 and 2) |
| Cross-context validation | precedes | Reuse readiness assessment (`tech:capability/reuse-readiness-assessment`) | For agent tooling, the full innovation path puts reuse readiness after validation (guarantee 7; AI & Agent Engineering 11). Not in the graph's stages for this journey yet |

The edge from Innovation packaging, which requires this capability's guarantee 1, is reported in that contract.

## Links

- Capability entry: [`../capabilities/cross-context-validation.md`](../capabilities/cross-context-validation.md)
- Specification: [`../specifications/cross-context-validation.feature`](../specifications/cross-context-validation.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); scope decision "Production operations"; Decisions from review, "Lab environments".
- Cross-domain contracts it relies on: none. The validated innovation goes to Packaging & dissemination inside the same domain (shared kernel); the tooling comes from Automation & agent tooling on no recorded row.

## Open questions

1. How the built tooling reaches Generalization & validation (entry, open question 1): precondition 1 names the fact, not an agreed route.
2. *Decided* (The Board, P-70, tech3-053, 10 December 2026): beyond the origin means products other than the origin team's, each with its own ontology; at least two, one of them a real Product Team's product (precondition 4, guarantee 11); `tech.undecided.validation-contexts-not-defined` is replaced by `tech.not-ready.validation-contexts-too-few`. For agent tooling, use beyond the origin team (AI & Agent Engineering 11) means at least one Product Team other than the origin team (The Board, P-77, tech3-060). Which record shows the use is not said.
3. *Decided* (Q-126, confirmed by The Board on 10 December 2026): a validation run may take place in a willing Product Team's own product-development sandbox, at that team's choice (guarantee 10); `tech.undecided.validation-in-product-team-sandbox` retires with no replacement. *Decided* (tech3-034, third open register, round 3): the two-way row Generalization & validation to a willing Product Team's SRE (Sandbox environment provisioning) carries the item to validate and its checks out and the outcome of the run back, at that team's choice; the cartographer draws it in both maps. No cross-domain contract is written for it yet.
4. Settled for agent tooling (AI & Agent Engineering 11): it is returned to Automation & agent tooling on failure (guarantee 7). For other items, what happens is still open (entry, open question 4).
5. Which data may be used in a validation run (entry, open question 5): *decided* (The Board, P-78): only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts in a Technical Team sandbox. Public data and Durion's own non-personal artifacts were confirmed by The Board (K-21), so a real product's ontology may be used in a Technical Team sandbox for P-70. A copy of a product's own application enters only on the four conditions of P-21 (code, configuration and schema only; secrets, keys and production addresses removed; no customer or personal data; the owning Product Team agreed), and product material only with its personal data masked first (C-05; fourth open register). A run in a willing Product Team's own sandbox stays open to it (guarantee 10).
6. Settled for agent tooling (AI & Agent Engineering 11): Reuse readiness assessment follows validation (guarantee 7). The journey's stages still go straight to packaging (survey knock-on notes, graph changes listed by `tech-ai-agent-engineering`).
7. How ontology validation tooling reaches this subdomain (entry, open question 7).
8. The secondary mode is deterministic; whether automated tests alone may produce a result in some runs is not recorded. Every result here needs approval.
