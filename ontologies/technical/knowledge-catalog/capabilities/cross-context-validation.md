---
id: tech:catalog/capability/cross-context-validation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/cross-context-validation]
sources:
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation, Generalization & validation; purpose "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Production operations"; Decisions from review, "Lab environments")
  - ontologies/technical/domain-models/context-map.md (Generalization & validation to Packaging & dissemination, "validated innovations"; Tools-development sandboxes to Technology research & experiments, "sandboxes for experiments"; design principles 1 and 3; Experimentation & Innovation shared kernel)
  - ontologies/technical/domain-models/journey-map.md (Turning agent methods into reusable tooling, stage 4; Generalizing and validating an innovation, stage 3 and its gap)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, roles and journeys; none agreed)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/sandbox-provisioning
  - tech:catalog/contract/non-production-isolation
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 15)
  - guidelines/product-ontology/README.md (rule 5, "Domain agents propose; human stewards decide meaning")
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 14)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-70, P-77, P-78; tech3-021, tech3-034)
  - "ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-21; tech5-067: public data that relates to a person stays out of a sandbox)"
---

# Cross-context validation

Tests that a generalized innovation works beyond the team and product where it started.

## Where it sits

Generalization & validation subdomain, Experimentation & Innovation domain, Technical Team: "Turning a team-specific innovation into something general, and testing that it works beyond its origin" (Technical domain map). (A subdomain says where the responsibility lives; it does not act.) Restating an innovation in general terms is Innovation generalization, and judging from the evidence whether it is ready to be packaged is Reuse readiness assessment, other candidate capabilities of the same subdomain. The test environments come from Tools-development sandboxes, in the same domain (graph: `relates_to` "source of the non-production test environments"; the domain shares one model, Technical context map, section 2).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Innovation generalizer (`tech:role/innovation-generalizer`), who approves each validation result (graph mode reason).
- Contributing: Sandbox steward (`tech:role/sandbox-steward`), "Non-production test environments for validation runs"; Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`), "Validation tooling for innovations that touch product ontologies" (graph).
- Named with it in `tech:journey/domain-agent-tooling-release`, stage 4: the Agent tooling engineer (`tech:role/agent-tooling-engineer`).

## How it is done

Candidate. Mode: AI-led and human-approved (secondary: deterministic). Provider: in-house. Reason given in the graph: "AI can set up and run trials in other contexts with automated tests; a role holder approves each validation result."

## Starts when

- In `tech:journey/domain-agent-tooling-release`, stage 4, "Validation beyond the originating team": agent tooling implementing a published domain agent method has been built and tested in a tools-development sandbox (stage 3, Agent tooling from methods, Sandbox provisioning, Non-production isolation) and is to be shown to work beyond the team it was built for. How the tooling passes from Automation & agent tooling to this subdomain is not recorded (Open questions, 1).
- Generally: a generalized innovation is to be tested beyond its origin (`tech:journey/innovation-generalization-and-validation`, stage 3, after generalization at stage 1 and sandbox preparation at stage 2).

## Ends when

The Innovation generalizer has approved a validation result stating where the item was shown to work beyond its origin and where it was not, and an item shown to work passes to Packaging & dissemination as a validated innovation (context-map row "validated innovations"); or the prepared result has been declined and stands for nothing. *Proposed:* this entry calls the prepared result "the validation result" and the approved one "the approved validation result".

## Exceptions

Settled by a recorded decision or a catalog rule:

- **In the Technical Team's tools-development sandboxes, or in a willing Product Team's own sandbox at its choice.** The Technical Team's validation runs in non-production sandboxes kept separate from production and from Product Teams' sandboxes; nothing is validated in production (`tech:catalog/policy/tools-development-sandboxes-are-non-production`; scope decision "Production operations"; `tech:catalog/contract/non-production-isolation`, guarantees 1, 2 and 4). A validation run may also take place in a willing Product Team's own product-development sandbox, at that team's choice and with no gate: the Product Team runs it there, Generalization & validation supplies the item and the checks, data there is governed by Product Development 15 (Product Team) and customer data is used only as Business Support's privacy rules allow; the run does not pass through the team's local innovation trials and adds no step before its innovation sharing. A team that does not offer its sandbox is simply not a validation context (Q-126; Experimentation & Innovation 14 covers only the Technical Team's experiments, K-16, so the Product Team's own rule, P-66, governs what happens in its sandbox; confirmed by The Board on 10 December 2026).
- **A prepared result is not a validation.** No result stands until a role holder approves it (graph mode reason; candidate).
- **Only what holds up passes on.** Only validated innovations are packaged for others (context-map row "validated innovations", "Validated innovations are packaged for others"); an item not shown to work beyond its origin is not handed on as one.
- **Validation binds no team.** Adoption is driven by demonstrated value; only Standards-approved standards bind (Technical domain map, purpose).
- **Agent tooling leaves meaning to human stewards.** When the item is agent tooling, one of the checks beyond its origin context is that the tooling still leaves meaning to human stewards in other teams' contexts (steward survey decision, Experimentation & Innovation 15; product ontology guidelines, rule 5, "Domain agents propose; human stewards decide meaning", Established). Needs agreement from `tech-ai-agent-engineering`.
- **Agent tooling follows the full innovation path.** Tooling built from a domain agent method or from another team's process is validated in use beyond its origin team, in at least one product; tooling not shown to work is returned to Automation & agent tooling; tooling that holds up goes on to Reuse readiness assessment (steward survey decision, AI & Agent Engineering 11, as amended in review). Use beyond the origin team means at least one Product Team other than the origin team (The Board, P-77, tech3-060, 10 December 2026).
- **Beyond the origin means two other products.** An item counts as working beyond its origin only where it passed in at least two products other than the origin team's, each with its own ontology, at least one of them a real Product Team's product (The Board, P-70, tech3-053, 10 December 2026).
- **Pipeline tooling is not validated here.** CI/CD practices & pipeline tooling releases it directly to the Product Teams (steward survey decision, Delivery Practices & Tooling 4).
- **No customer or personal data in a Technical Team sandbox.** Only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts (steward survey decision, AI & Agent Engineering 12; The Board, P-78, tech3-061, 10 December 2026). A run in a Product Team's own sandbox follows that team's data rule.

Not settled; each is an open question:

- What happens to an item other than agent tooling that is not shown to work (Open questions, 4).

## Rules it depends on

- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft): where validation runs.
- Technical domain map, purpose, "Demonstrate, don't police" (no catalog entry): a validation result obliges no team.
- No law is stated. The RAG holds no source on the use of real or practitioner data in non-production testing (run notes, `evidence_needed`).

## Used by

- `tech:journey/domain-agent-tooling-release`, "Turning agent methods into reusable tooling", stage 4, "Validation beyond the originating team". The specification and contract are written for this journey.
- Also, in the graph, not taken through phase 5 here: `tech:journey/innovation-generalization-and-validation` (stage 3), `tech:journey/mcp-generator-release` (stage 4), `tech:journey/agent-tooling-fault-correction` (stage 1), `tech:journey/pipeline-tooling-development` (stage 4; to be removed, as pipeline tooling is released directly, Delivery Practices & Tooling 4), `tech:journey/adopter-fault-notification` (stage 2), `tech:journey/ontology-method-development` (stage 5), `tech:journey/ontology-quality-tool-release` (stage 3) and `tech:journey/ontology-quality-tool-fault` (stage 1).

## Specification

[`../specifications/cross-context-validation.feature`](../specifications/cross-context-validation.feature)

## Contract

[`../contracts/cross-context-validation.md`](../contracts/cross-context-validation.md) (draft)

## Personal data

None is described. A validation result describes an item and where it works; it names teams and products, not people. Domain agent tooling works on a product ontology's sources, which can include practitioner research material; no customer or personal data enters a Technical Team sandbox (The Board, P-78), so no validation run there is promised on real data; a product's own ontology may enter where it is a Durion non-personal artifact or public data (The Board, K-21, 10 December 2026); customer or personal data may not.

## Open questions

1. **From Automation & agent tooling to Generalization & validation.** No context-map row carries agent tooling from Automation & agent tooling (AI & Agent Engineering) to this subdomain; the only rows into it are "promising results" from Technology research & experiments. The tooling is not shown to pass through Innovation generalization in this journey. Needs agreement from `tech-ai-agent-engineering` (run notes, `handovers_without_row`).
2. **What "beyond its origin" means here. Decided** (The Board, P-70, tech3-053, 10 December 2026): products other than the origin team's, each with its own ontology; at least two, one of them a real Product Team's product. For agent tooling also (AI & Agent Engineering 11; The Board, P-77): in use by at least one Product Team other than the origin team. Which record shows the use is not said.
3. **Product Teams' sandboxes. Decided** (Q-126, confirmed by The Board on 10 December 2026): allowed at a willing Product Team's choice, on the Product Team's own terms (Experimentation & Innovation 14 covers only the Technical Team's experiments, K-16; P-66 governs a Product Team's trials) (Exceptions above; contract guarantee 10); `tech.undecided.validation-in-product-team-sandbox` retires with no replacement, and the stage 3 gap of `tech:journey/innovation-generalization-and-validation` goes (tech3-021, third open register; The Board confirmed the stage change, K-25). *Decided* (tech3-034, round 3): the two-way row Generalization & validation to a willing Product Team's SRE (Sandbox environment provisioning) carries the item and its checks out and the run's outcome back.
4. **An item that does not hold up. Settled for agent tooling** (AI & Agent Engineering 11): it returns to Automation & agent tooling. For other items, whether it returns, ends or is recorded somewhere is not recorded.
5. **Data in validation runs. Decided** (AI & Agent Engineering 12; The Board, P-78, 10 December 2026; `bss-data-management-security`'s answer governs, FINAL-SET A6): synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts in a Technical Team sandbox; never customer or personal data (The Board, K-21, 10 December 2026), which settles A6 against P-78). A real product's context for P-70 may be tried in a Technical Team sandbox where it is such an artifact, or in that Product Team's own sandbox at its choice.
6. **Readiness before packaging. Settled for agent tooling** (AI & Agent Engineering 11): Reuse readiness assessment follows validation. The journey's stages still need the change (graph changes listed by `tech-ai-agent-engineering`).
7. **Ontology validation tooling.** The graph has the Ontology quality toolsmith contribute validation tooling for innovations that touch product ontologies, as domain agent tooling does; no context-map row links Ontology quality & validation tooling to Generalization & validation. Needs agreement from `tech-knowledge-engineering`.
8. **Role question, parked:** who holds the Innovation generalizer role belongs in the Management domain map's open questions.
