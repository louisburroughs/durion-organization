---
id: tech:catalog/capability/adoption-documentation
status: accepted
steward: tech:role/innovation-disseminator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/adoption-documentation]
sources:
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation, Packaging & dissemination; purpose "Demonstrate, don't police"; Decisions from review, "Who owns the end of a customer subscription (off-boarding)?", "Which subdomains hold customer off-boarding in each team?" and "How many registers does the Technical Team keep of what it has recommended and who adopted it?")
  - ontologies/technical/domain-models/context-map.md (Generalization & validation to Packaging & dissemination, "validated innovations"; Packaging & dissemination to Reusable frameworks & components, "reusable components"; Product Teams, "Packaging & dissemination | packaged reusable assets | Out to the team"; Experimentation & Innovation to Product Teams, open host service)
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Product engineering | packaged reusable assets | Into the Product Team")
  - ontologies/technical/domain-models/journey-map.md (Building customer off-boarding automation, stage 5; Packaging and releasing an innovation, stage 3)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, roles and journeys)
  - tech:catalog/contract/customer-off-boarding-automation-tooling
  - tech:catalog/contract/automation-agent-tooling-to-customer-success-accounts-tools-that-automate-customer-off-boarding
  - pt:catalog/policy/team-carries-out-customer-off-boarding
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
---

# Adoption documentation

Documents packaged innovations so that a team can understand and adopt them without the originators.

## Where it sits

Packaging & dissemination subdomain, Experimentation & Innovation domain, Technical Team: "Packaging validated innovations, documenting them and helping other teams adopt them" (Technical domain map). (A subdomain says where the responsibility lives; it does not act.) Packaging the innovation is Innovation packaging and helping a team adopt it is Adoption support, other candidate capabilities of the same subdomain. Recording what was recommended and who adopted it is in Reusable frameworks & components (Decisions from review, "How many registers…"; [policy](../policies/one-register-of-recommendations-and-adoptions.md)).

## Roles

- Accountable: Innovation disseminator (`tech:role/innovation-disseminator`), who checks each document is accurate and sufficient (graph mode reason).
- Contributing: Innovation generalizer (`tech:role/innovation-generalizer`): "Validation evidence and limits of the innovation for the documentation" (graph).
- Named with it in `tech:journey/off-boarding-automation-release`, stage 5: the Component maintainer (`tech:role/component-maintainer`), for the release.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: "AI can draft documentation from the package and experiment records; a role holder checks each document is accurate and sufficient."

## Starts when

- An innovation has been packaged and is to be documented (`tech:journey/innovation-packaging-and-release`, stage 3, after Innovation packaging at stage 1).
- In `tech:journey/off-boarding-automation-release`, stage 5, "Release and documentation for Product Teams": the off-boarding tools have been approved by the Off-boarding automation engineer (`tech:catalog/contract/customer-off-boarding-automation-tooling`, guarantee 3) and are to be documented for the Product Teams, alongside their release (Component maintenance and release, same stage). How the approved tools pass from Automation & agent tooling to this subdomain is not recorded (Open questions, 2).

## Ends when

The Innovation disseminator has approved the documentation as accurate and sufficient and it is available to teams, so that a team can understand and adopt the item without its originators; or the draft has been declined and reaches no team. *Proposed:* this entry calls the result "the approved adoption documentation". Fitting the tools into a product's off-boarding steps is the Product Team's (stage 6).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Documentation binds no team.** "Adoption is driven by demonstrated value. Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose, "Demonstrate, don't police"); the interface to Product Teams is an open host service (Technical context map, domain coupling).
- **A draft is not documentation.** No draft reaches a team until a role holder has checked it (graph mode reason; candidate).
- **Off-boarding tools are documented as built, not redefined.** The tools follow the process Contract support supplied; the documentation develops no off-boarding process and sets no data rule (Decisions from review, "Who owns the end of a customer subscription (off-boarding)?"; `pt:catalog/policy/team-carries-out-customer-off-boarding`; tooling contract, guarantee 6). Only approved tools are available to a team (tooling contract, guarantee 2).
- **The register is kept elsewhere.** Documenting an item does not record it in the recommendation and adoption register ([policy](../policies/one-register-of-recommendations-and-adoptions.md)).

Not settled; each is an open question:

- What makes a document "sufficient" for a team to adopt without the originators (Open questions, 1).
- How the approved off-boarding tools reach this subdomain, and how the documentation reaches Customer success & accounts (Open questions, 2 and 3).
- Whether the privacy check of stage 4 is a condition of documenting the tools (Open questions, 4).

## Rules it depends on

- [The team carries out customer off-boarding](../../../product-team/knowledge-catalog/policies/team-carries-out-customer-off-boarding.md) (Product Team, draft): the documentation describes tools the team runs on its own product, to the process Business Support supplies.
- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft): why documenting is not registering.
- Approved standards and Business Support's security and privacy policies bind the Technical Team (Technical context map, design principle 2). Which of them documentation must meet is not recorded.
- No law is stated here. The RAG holds no source on accessibility or other legal duties for documentation offered to teams (run notes, `evidence_needed`).

## Used by

- `tech:journey/off-boarding-automation-release`, "Building customer off-boarding automation", stage 5, "Release and documentation for Product Teams". The specification and contract are written for this journey.
- Also, in the graph, not taken through phase 5 here: `tech:journey/innovation-packaging-and-release` (stage 3), `tech:journey/domain-agent-method-release` (stage 6), `tech:journey/domain-agent-tooling-release` (stage 5), `tech:journey/agent-framework-recommendation` (stage 6), `tech:journey/pipeline-tooling-development` (stage 5), `tech:journey/documentation-and-permissions-check-rollout` (stage 4), `tech:journey/incident-practice-learning` (stage 5), `tech:journey/migration-method-development` (stage 6), `tech:journey/mandatory-change-method-supply` (stage 5), `tech:journey/ontology-method-development` (stage 6), `tech:journey/shared-model-registration` (stage 5) and `tech:journey/practitioner-research-method-release` (stage 5).

## Specification

[`../specifications/adoption-documentation.feature`](../specifications/adoption-documentation.feature)

## Contract

[`../contracts/adoption-documentation.md`](../contracts/adoption-documentation.md) (draft)

## Personal data

None. Documentation describes a packaged item, its use and its limits; it holds no customer's or team member's data. Experiment records it is drafted from are not described anywhere; whether they could hold personal data is not recorded.

## Open questions

1. **Sufficiency.** The mode reason has a role holder check that each document is "accurate and sufficient"; no source says what sufficient means (for example what a document must cover).
2. **From Automation & agent tooling to Packaging & dissemination.** The off-boarding journey documents the tools here, and the only context-map row from Automation & agent tooling to Packaging & dissemination carries "recommendation for demonstration and adoption help" (AI & Agent Engineering 9); no row carries approved off-boarding tools for documentation (also tooling entry, open question 5; error `tech.undecided.off-boarding-tools-release-and-fault-route`). The graph description speaks of "packaged innovations"; whether tools built to another team's process are documented here at all is not decided. Needs agreement from `tech-ai-agent-engineering`.
3. **To the Product Teams.** The recorded row from this subdomain carries "packaged reusable assets" to Product engineering; the off-boarding tools go to Customer success & accounts on Automation & agent tooling's own row. No row carries documentation from Packaging & dissemination to Customer success & accounts (run notes, `handovers_without_row`). No cross-domain contract was written for the "packaged reusable assets" row: in this journey nothing crosses on it.
4. **Order with the privacy check.** Stage 4 (Business Support's privacy requirements for data return and deletion) comes before stage 5; whether documentation waits for it, and whether it must state those requirements, is not recorded. "Which US state privacy laws apply to a customer's data depends on where the customer is; not recorded" (stage 4, gap). Needs agreement from `bss-data-management-security`.
5. **Revisions.** How documentation is updated when the tools are revised, and how a team on an older version learns of it, is open (`tech:journey/off-boarding-automation-revision`; tooling entry, open question 6).
6. **Division with Component maintenance and release.** Both are in stage 5; whether documentation is part of a release, or published on its own, is not recorded. Needs agreement from `tech-architecture-standards`.
7. **Role question, parked:** who holds the Innovation disseminator role belongs in the Management domain map's open questions.
