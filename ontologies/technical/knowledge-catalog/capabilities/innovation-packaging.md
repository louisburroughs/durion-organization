---
id: tech:catalog/capability/innovation-packaging
status: accepted
steward: tech:role/innovation-disseminator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/innovation-packaging]
sources:
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation, Packaging & dissemination; purpose "Practices and tooling, not execution" and "Demonstrate, don't police"; Decisions from review, "How many registers does the Technical Team keep of what it has recommended and who adopted it?")
  - ontologies/technical/domain-models/context-map.md (Generalization & validation to Packaging & dissemination, "validated innovations"; Packaging & dissemination to Reusable frameworks & components, "reusable components"; Shared semantic model registry to Packaging & dissemination, "shared models for reuse"; Product Teams, "Packaging & dissemination | packaged reusable assets | Out to the team")
  - ontologies/technical/domain-models/journey-map.md (Turning agent methods into reusable tooling, stage 5; Packaging and releasing a validated innovation, stage 1)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, roles and journeys)
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/cross-context-validation
  - tech:catalog/contract/packaging-dissemination-to-product-engineering-packaged-reusable-assets
  - tech:catalog/contract/component-intake
  - tech:catalog/contract/recommendation-and-adoption-register
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-046)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-045)
  - ontologies/management/domain-models/reviews/open-register-3/BOARD-ANSWERS.md (R-47, tech3-070)
---

# Innovation packaging

Turns a validated innovation into a packaged, reusable asset that other teams can pick up.

## Where it sits

Packaging & dissemination subdomain, Experimentation & Innovation domain, Technical Team: "Packaging validated innovations, documenting them and helping other teams adopt them" (Technical domain map). (A subdomain says where the responsibility lives; it does not act.) Documenting the package is Adoption documentation and helping a team adopt it is Adoption support, other candidate capabilities of the same subdomain. Taking a packaged asset into the maintained component set, and recording what the Technical Team recommends, sit in Architecture & Standards, in Reusable frameworks & components (context-map row "reusable components"; Decisions from review, "How many registers…"; [policy](../policies/one-register-of-recommendations-and-adoptions.md)).

## Roles

- Accountable: Innovation disseminator (`tech:role/innovation-disseminator`), who approves each package before release (graph mode reason).
- Contributing: Innovation generalizer (`tech:role/innovation-generalizer`), "Hand-over of the validated, generalized innovation" (graph); it also approves the withdrawal of a packaged innovation outside the maintained reusable set (The Board, R-47, 10 December 2026).
- Named with it in `tech:journey/domain-agent-tooling-release`, stage 5: the Component maintainer (`tech:role/component-maintainer`), for the register.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved (secondary: deterministic). Provider: in-house. Reason given in the graph: "AI can assemble the package and scripted builds can produce it; a role holder approves each package before release."

## Starts when

- In `tech:journey/domain-agent-tooling-release`, stage 5, "Packaging, documentation and registration of the recommendation": the Innovation generalizer has approved a validation result showing the agent tooling works beyond its originating team, and the tooling has passed to this subdomain as a validated innovation (stage 4; `tech:catalog/contract/cross-context-validation`, guarantee 1; row "validated innovations").
- Generally: an innovation is judged ready for reuse (`tech:journey/innovation-packaging-and-release`, trigger and stage 1). No readiness judgement is a stage of this journey (Open questions, 2).

## Ends when

The Innovation disseminator has approved the package and it is a packaged innovation, passed to Adoption documentation and to Reusable frameworks & components; or the assembled package has been declined and goes nowhere. *Proposed:* this entry calls the package awaiting approval "the assembled package". A packaged innovation reaches the Product Teams only once its adoption documentation is approved (`tech:catalog/contract/packaging-dissemination-to-product-engineering-packaged-reusable-assets`, Exposed).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Only validated innovations are packaged.** "Validated innovations are packaged for others" (context-map row "validated innovations"); an item without an approved validation result is not packaged.
- **An assembled package is not a release.** Nothing is released until a role holder approves the package (graph mode reason; candidate).
- **The register is kept elsewhere.** Packaging does not record a recommendation or an adoption; the one register is in Reusable frameworks & components ([policy](../policies/one-register-of-recommendations-and-adoptions.md), point 1).
- **A package binds no team and runs nowhere.** Teams adopt because it helps; only Standards-approved standards bind (Technical domain map, purpose). The Technical Team runs nothing in production or in a product ([policy](../policies/tools-development-sandboxes-are-non-production.md), point 1).
- **A package goes towards a standard only through the pattern catalog.** A packaged innovation reaches a standard proposal only through the pattern catalog (Reference architectures & patterns), once it is proven in use; packaging drafts no standard proposal and sends nothing straight to Technical standards (steward survey decision, Experimentation & Innovation 7).

- **A packaged innovation outside the maintained reusable set can be corrected and withdrawn here** (open register, tech-046). This capability has two further operations: correct a packaged innovation and withdraw it. A correction is approved by the Innovation disseminator (candidate). A withdrawal is proposed by the Innovation disseminator and approved by the Innovation generalizer, as a second check that the fault is real (The Board, R-47, tech3-070, 10 December 2026). They apply only to a packaged innovation outside the maintained reusable set; one inside it is corrected or withdrawn through `tech:capability/component-advisory-and-withdrawal`. The edge `tech:capability/adopter-fault-notification` `precedes` this capability is added for that case: a fault reported to adopters is followed by a correction or withdrawal here. No new capability is added.
- **A packaged innovation entering the maintained set needs a licence record** (open register, tech-045, Option A): a record in `tech:capability/licence-clearance-record-keeping`, like any other component (the licences of the third-party material in it and the licence it is released under). The obligation does not depend on advice.

Not settled; each is an open question:

- What a package holds (Open questions, 1).
- Where packaging falls relative to reuse readiness and the licence check (Open questions, 2 and 5). Agent tooling goes through both (AI & Agent Engineering 11); the decision does not place packaging among them.
- Whether packaged innovations other than agent tooling go to Component intake, and whether the Technical Team's own tooling counts as a recommendation the register holds (Open questions, 3 and 4).

Settled by the steward survey: agent tooling built from a domain agent method or from another team's process follows the full innovation path (reuse readiness, licence check, component intake, adoption documentation, and Component adoption support rather than Adoption support) (AI & Agent Engineering 11); pipeline tooling is not packaged here, as CI/CD practices & pipeline tooling releases it directly (Delivery Practices & Tooling 4).

## Rules it depends on

- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft): why packaging is not registering.
- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft): a package is provided, never run by the Technical Team in a product.
- Technical domain map, purpose, "Demonstrate, don't police" (no catalog entry).
- No law is stated. The RAG holds no source on duties attaching to packaging third-party or open-source components inside tooling other teams run (run notes, `evidence_needed`).

## Used by

- `tech:journey/domain-agent-tooling-release`, "Turning agent methods into reusable tooling", stage 5. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/innovation-packaging-and-release` (stage 1), `tech:journey/shared-component-lifecycle` (stage 1), `tech:journey/pipeline-tooling-development` (stage 5; to be removed, as pipeline tooling is released directly, Delivery Practices & Tooling 4), `tech:journey/ontology-method-development` (stage 6), `tech:journey/shared-model-registration` (stage 5), `tech:journey/technical-skills-framework-upkeep` (stage 2) and `bss:journey/ip-recording` (stage 1).

## Specification

[`../specifications/innovation-packaging.feature`](../specifications/innovation-packaging.feature)

## Contract

[`../contracts/innovation-packaging.md`](../contracts/innovation-packaging.md) (draft); cross-domain: [`../contracts/packaging-dissemination-to-reusable-frameworks-components-reusable-components.md`](../contracts/packaging-dissemination-to-reusable-frameworks-components-reusable-components.md) (draft).

## Personal data

None. A package is a reusable asset; it names no person. Whether agent tooling packaged here could carry sample material from a product ontology's sources is not described.

## Open questions

1. **What a package holds.** "What a package holds is not recorded" (Technical glossary, "Packaged innovation"). The mode reason has scripted builds produce it; what the Innovation disseminator checks before approving is not stated.
2. **Readiness before packaging.** *Packaging and releasing a validated innovation* starts when "an innovation is judged ready for reuse" (Reuse readiness assessment, *Generalizing and validating an innovation*, stage 4); in this journey Reuse readiness assessment shares stage 5 with packaging (AI & Agent Engineering 11); their order inside the stage is not recorded.
3. **To Component intake or only to the register.** The row "reusable components" says "Packaged assets become maintained components", and *Packaging and releasing a validated innovation* has take-on at stage 4; this journey has the register and Component intake at stage 5. Whether released agent tooling is taken into the maintained set is not recorded. **Settled for agent tooling** (AI & Agent Engineering 11): it goes through component intake. Open for other packaged innovations. Needs agreement from `tech-architecture-standards`.
4. **What the register holds.** Whether the Technical Team's own tooling is a recommendation the register holds is undecided (`tech.undecided.what-counts-as-a-recommendation`), and no context-map row is named for the recommendation itself; whether it crosses on "reusable components" is open (cross-domain contract, open question 2).
5. **Licence check.** *Packaging and releasing a validated innovation* has a licence and component check at stage 2; this journey has Vendor and licence assessment at stage 5, beside packaging; whether the check comes before packaging is not recorded. Whether tooling that embeds third-party or open-source components is checked before packaging is not recorded.
6. **Announcement.** "No capability names how a release is announced to the teams" (gap, `tech:journey/innovation-packaging-and-release`, stage 6).
7. **Role question, parked:** who holds the Innovation disseminator role belongs in the Management domain map's open questions.
