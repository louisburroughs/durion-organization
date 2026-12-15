---
id: pt:catalog/capability/bundle-indexing-and-competency-testing
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/bundle-indexing-and-competency-testing]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/context-map.md
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/06-quality.md
  - guidelines/product-ontology/08-how-to-build.md
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling
  - tech:catalog/contract/pipeline-ontology-checks
  - pt:catalog/contract/catalog-change-control
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 9)
---

# Bundle indexing and competency testing

Generating the bundle's indexes, running its format and ontology checks on every change and on a schedule, and writing and testing each domain's competency questions before a release.

## Where it sits

Subdomain **Catalog stewardship & change control**, in the Product Team's **Product Ontology** domain (`pt:subdomain/catalog-stewardship-change-control`). The domain map gives the subdomain "The authoritative catalog: approving meaning, updating it before behavior changes, and tracing the impact." (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to four other subdomains:

- **Ontology quality & validation tooling** (Technical Team): "Source of consistency, coverage and freshness tooling". Both context maps carry the row "ontology validation tooling" into Catalog stewardship & change control; its cross-domain contract is [`tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling`](../../../technical/knowledge-catalog/contracts/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling.md) (open host service; nothing on it approves, stops or requires anything).
- **CI/CD practices & pipeline tooling** (Technical Team): "Source of the packaged pipeline checks". Its row "pipeline tooling, CI checks" lands in DevOps, not here.
- **DevOps** (Product Team, Product Development): "Running of the checks in the product's own pipelines". No context-map row runs between Catalog stewardship & change control and DevOps (open question 3).
- **Customer support** (Product Team, Customer Experience): "Source of unanswered questions as competency questions". The only row between them runs the other way ("grounded answers"; open question 4).

## Roles

Candidates from the graph. None is agreed.

- **Accountable:** Catalog steward (`pt:role/catalog-steward`).
- **Contributing:** Domain modeler (`pt:role/domain-modeler`): "Competency questions per domain". Product engineer (`pt:role/product-engineer`): "Checks in the delivery pipeline". Contract and tool curator (`pt:role/contract-and-tool-curator`): "Checks on contracts, permissions and generated tools".
- **In the journeys:** the Delivery engineer (`pt:role/delivery-engineer`; existing build, stage 22; pre-release check, stages 2 and 6), the Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`; pre-release check, stage 2) and the Support specialist (`pt:role/support-specialist`; pre-release check, stage 5). None has an edge to this capability (open question 6).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** deterministic, with AI-led and human-approved as secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "Index generation and checks run as code on every change; competency questions are AI-drafted and approved by a role holder."

Guide 8, step 20: generate `index.md` in each folder ("Curate the concepts, never the indexes"); validate format conformance and the ontology rules; run the checks in guide 6; "Write competency questions per domain ... and test against them before a release". Guide 6 lists the checks and when each runs (graph validation, tool permission validation, catalog consistency and coverage, generated indexes and views current, competency questions "Before a release"); it is tagged *Proposed* unless marked otherwise. Guide 8, step 21, point 6: "A question that support, sales or an agent could not answer is a gap: add it to the domain's open questions and the competency questions."

## Starts when

The bundle changes (every change), a scheduled check is due, or a release of the product is being prepared (trigger of `pt:journey/pre-release-ontology-check`). In `pt:journey/existing-product-ontology-build` it is stage 22, "Indexing and checking of the bundle", once the bundle's layers have been written.

## Ends when

The bundle's indexes are current, its checks have run with their findings recorded, and, before a release, each domain's approved competency questions have been tested with a result for each. Findings and gaps are available to the team for its release decision (`pt:journey/pre-release-ontology-check`, stage 6) and to the domains' open questions.

Correcting what a check finds is not this capability: a correction is a catalog update through Catalog change control. Supplying the tooling is the Technical Team's (Ontology quality & validation tooling; Pipeline ontology checks). Running the product's pipeline is Delivery pipeline operation (`pt:capability/delivery-pipeline-operation`, DevOps).

## Exceptions

Settled by the sources:

- **A check finds faults.** The findings are reported; the bundle is not reported as passing (pre-release check, stage 6, "Report of findings for the team's release decision"). A check approves nothing and corrects nothing (Product Team glossary, "Validation tooling"; [tech policy](../../../technical/knowledge-catalog/policies/product-teams-stay-accountable-for-their-ontologies.md), point 3).
- **The tooling cannot be run.** No result is given as a pass.
- **An index is edited by hand.** Indexes are generated, never curated (guide 8, step 20; guidelines rule 22, *Proposed*).
- **An AI-drafted competency question is used before approval.** It is not a competency question of the domain until a role holder approves it (graph, mode reason).
- **A competency question cannot be answered.** It is a gap: it goes to the domain's open questions (guide 6; guide 8, step 21).

Decided 7 December 2026 (steward survey):

- A first build must pass its competency tests before the bundle becomes the product's working source; other failed checks and unanswered questions are findings for the team's release decision, weighed under its decision rights, blocking only under an approved standard or a check the team adopted into its own pipeline (Product Ontology 10).
- The findings go to Catalog change control, which gathers them into one pre-release report for Release planning (Product Ontology 11).
- The team's quality results and its experience with the methods feed the Technical Team's practice assessment only when the team chooses to share them, on the "ontology validation tooling" row (Knowledge Engineering 9, Technical Team).

Not settled; each is an open question:

- The schedule of the scheduled checks (open question 2).
- Whether an unanswered support question may carry a customer's details into a competency question (open question 4).

## Rules it depends on

- [Product Teams stay accountable for their own ontologies; Knowledge Engineering supplies methods and tooling](../../../technical/knowledge-catalog/policies/product-teams-stay-accountable-for-their-ontologies.md) (`tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`, application policy, draft): the team runs the tooling and decides on its findings; a check binds the team only where an approved standard says so.

It also rests on [guide 6](../../../../guidelines/product-ontology/06-quality.md) (*Proposed* unless marked) and [guide 8](../../../../guidelines/product-ontology/08-how-to-build.md), steps 20 and 21; guidelines rules 14 and 22 are *Proposed*. It adds no rule.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/existing-product-ontology-build`, Building the ontology of an existing product | 22, Indexing and checking of the bundle |
| `pt:journey/initial-ontology-establishment`, Establishing a new product's ontology | 19, Indexing and checking of the bundle |
| `pt:journey/pre-release-ontology-check`, Checking the ontology before a release | 1, Regeneration of the bundle's indexes; 2, Format and ontology rule checks; 5, Testing of competency questions |

This entry was written for the first journey; the third describes the stages in most detail and was drawn on.

## Specification

[`../specifications/bundle-indexing-and-competency-testing.feature`](../specifications/bundle-indexing-and-competency-testing.feature)

## Contract

[`../contracts/bundle-indexing-and-competency-testing.md`](../contracts/bundle-indexing-and-competency-testing.md) (draft). Cross-domain contract it receives under: the Technical Team's "ontology validation tooling" contract (linked above).

## Open questions

1. **How a failed check bears on the team's release decision.** *Decided* (Product Ontology 10 and 11); see Exceptions.
2. **The schedule.** The graph says checks run "on a schedule"; guide 8 asks for freshness checks on a schedule; no period is set.
3. **Running the checks in the pipeline.** The graph relates the capability to DevOps for running the checks, and the packaged checks reach DevOps on the Technical Team's row; no context-map row runs between Catalog stewardship & change control and DevOps.
4. **Unanswered support questions.** The graph makes Customer support the source of unanswered questions; no row runs from Customer support to Catalog stewardship & change control, and whether such a question may carry a customer's details is not recorded.
5. **Who approves a competency question.** The mode reason says "a role holder"; the entry takes the Catalog steward (accountable), while the Domain modeler contributes the questions per domain.
6. **Roles named in the journeys** (Delivery engineer, Ontology quality toolsmith, Support specialist) have no edge to the capability.
7. **The roles are candidates.** Parked in the Management domain map's open questions.
