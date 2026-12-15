---
id: pt:catalog/capability/ontology-bundle-setup
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/ontology-bundle-setup]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/01-structure.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - guidelines/product-ontology/08-how-to-build.md
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 15)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-080)
---

# Ontology bundle setup

The team can set up its product's ontology as one bundle: its name and permanent prefix, its root index with a routing description, its licence, the record of each domain's steward and of the team's decision rights, and the status of each layer (graph description, meaning unchanged).

## Where it sits

Catalog stewardship & change control subdomain, Product Ontology domain, Product Team ("The authoritative catalog: approving meaning, updating it before behavior changes, and tracing the impact", Product Team domain map). (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to four other subdomains:

- **Consensus decisions & escalation** (Product Team, Management domain): "The team's consensus decision on name, prefix and decision rights". No context-map row carries that decision into Product Ontology (Open questions, 4).
- **Responsibilities & TMLUs** (Product Team, Management domain): "Allocation of the stewardship responsibilities the bundle records". No context-map row carries it (Open questions, 4).
- **Ontology engineering methods** (Technical Team): "Source of the bundle layout, identifier and front-matter conventions". The rows from the Technical Team land in Domain modeling & context mapping ("ontology methods, coaching") and in this subdomain ("specification & contract templates", "ontology validation tooling"); none names the layout conventions (Open questions, 5).
- **Intellectual property support** (Business Support Team): "Advice on the bundle's licence and recording of the ontology as an IP asset". The two-way row "Catalog stewardship & change control | The approved inventory, for recording the bundle as Durion IP by notice" is widened with "licence advice for the bundle, on the team's request" (second confirmation cycle, 10 December 2026, Q-129; Open questions, 3).

## Roles

- Accountable: Catalog steward (`pt:role/catalog-steward`).
- Contributing: Domain modeler (`pt:role/domain-modeler`; "Domain list the stewardship follows"); Contract and tool curator (`pt:role/contract-and-tool-curator`; "Use of the prefix in contracts, tools and graph ids"); Consensus facilitator (`pt:role/consensus-facilitator`; "runs the consensus on the bundle setup (R-15)"); TMLU steward (`pt:role/tmlu-steward`; "allocates each domain's stewardship (R-15)").

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: "Name, permanent prefix, licence, stewards and decision rights are one-time team decisions; AI and templates produce the bundle files around them."

## Starts when

The team has decided by consensus to build its product's ontology and planned the work (stages 1 and 2 of `pt:journey/existing-product-ontology-build`); setup is stage 4, "Setup of the bundle, its prefix and its stewards". The same stage is stage 3 of the journey *Establishing a new product's ontology*.

## Ends when

The bundle exists and records its name, its permanent prefix, a root index with a routing description, its licence, each domain's steward, the team's decision rights for substantive changes and the status of each layer (graph description). *Proposed:* the layer statuses `empty`, `draft` and `in use`, and the bundle-root front matter, follow guide 8, step 2 (*Proposed*).

## Exceptions

Settled by the graph, a catalog rule or an *Established* guideline:

- The name, the prefix and the decision rights are the team's decision, reached by consensus; a vote or a tie-breaker sets none of them (graph relation to Consensus decisions & escalation; [Consensus, not voting](../invariants/consensus-not-voting.md); guide 3, "Substantive changes need approval under the team's agreed decision rights, which are reached by consensus, never by voting", *Established*).
- The prefix is permanent once set (graph description, "permanent prefix"; guide 8, step 2, and guide 1, "Ids are stable", both *Proposed*).
- The curated catalog is treated as proprietary intellectual capital by default, subject to rights, licensing and explicit publication decisions (guide 3, Intellectual capital, and guidelines rule 15, *Established*).
- Setting the bundle's licence assigns no intellectual property and licenses nothing to others: assigning IP is reserved to the Management Team ([IP assignment reserved to the Management Team](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md), points 4 and 5).

- The decision rights the bundle records are agreed once, by consensus, here; under them the first model, the context map and agent tool exposures need the team's consensus, and ordinary entries are approved in Catalog stewardship & change control (steward survey, Product Ontology 1, decided 7 December 2026).
- The bundle is recorded as Durion IP by notice after the existing knowledge inventory, not at setup, and the notice is updated when its origin changes; reuse of a registered model inside Durion is authorized by the governing team, with Business Support's Intellectual property support advising (Product Ontology 15; needs agreement from `bss-legal`). Setup itself records no IP notice.

- Licence advice for the bundle is sought only on the team's request, never as a step of setup; the licence stays proprietary by default (second confirmation cycle, 10 December 2026, Q-129).

- Each domain's steward is recorded as a role id, never a named member; who holds the role stays in the team's own records. A prefix is checked against the shared model registry before setup records it: the team checks it itself and records the new prefix there, and the registry approves nothing. Publishing part of the curated catalog is the team's consensus decision; licensing to others stays reserved outside the team (open register 3, pt3-045 oq 2, 6, 7 and conflict A4).

- The prefix check and the new prefix entry travel on a two-way row with the shared model registry (fourth open register, pt4-064). The Catalog steward prepares and records the setup; the team approves it by consensus, recorded as "the team" with the decision record id (fourth open register, R-15).

## Rules it depends on

- [Consensus, not voting](../invariants/consensus-not-voting.md) (Product Team, draft): the name, the prefix and the decision rights.
- [IP assignment reserved to the Management Team](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md) (Management Team, draft): the licence assigns nothing.
- [Product Teams stay accountable for their own ontologies](../../../technical/knowledge-catalog/policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft): the Technical Team's layout conventions are offered, not imposed.
- Product ontology guidelines, rule 15 (*Established*): the curated catalog is proprietary by default. No catalog entry states it; whether one should is an open question.

## Used by

- `pt:journey/existing-product-ontology-build`, stage 4, "Setup of the bundle, its prefix and its stewards" (written for this journey).
- Also *Establishing a new product's ontology* (Product Team), stage 3. Not examined here.

## Specification

[`../specifications/ontology-bundle-setup.feature`](../specifications/ontology-bundle-setup.feature)

## Contract

[`../contracts/ontology-bundle-setup.md`](../contracts/ontology-bundle-setup.md) (draft)

## Open questions

1. *Decided 7 December 2026 (steward survey, Product Ontology 1):* the team agrees its decision rights once by consensus here; the first model, the context map and agent tool exposures need team consensus; ordinary entries are approved under those rights. The bundle records them.
2. *Decided (open register 3, pt3-045 oq 2, conflict A4):* each steward is recorded as a role id, never a named member. Guide 8, step 2 (*Proposed*) still names "a steward for each domain as an OKF actor (`human:<id>`)"; its revision needs Standards' approval.
3. No context-map row links Catalog stewardship & change control and Business Support's Intellectual property support, although the graph relates them. *Decided in part (Product Ontology 15):* the bundle is recorded as Durion IP by notice after the inventory (so IP recording moves from stage 4 to after stage 5) and the notice is updated when origin changes. *Decided 9 December 2026 (open register pt-080):* in `pt:journey/existing-product-ontology-build` the use of `bss:capability/ip-recording` moves from stage 4 to stage 6, "Marking of historical and superseded material", after the inventory at stage 5, with no new stage. *Decided 10 December 2026 (second confirmation cycle, Q-129):* licence advice is sought only on the team's request, never as a step of setup, on the existing two-way row with Intellectual property support, widened with "licence advice for the bundle, on the team's request"; `pt.undecided.bundle-licence-advice` is retired with no replacement.
4. *Decided (pt3-045 oq 4):* the consensus decision travels on row 130; the stewardship allocation on a new row from Responsibilities & TMLUs to Catalog stewardship & change control, by role (now drawn; cross-domain contract written in the fourth open register, pt4-035).
5. *Decided (pt3-045 oq 5):* the conventions travel on the existing row 366, an input the team adopts.
6. *Decided (pt3-045 oq 6):* the prefix is checked against the shared model registry, where the team records it. *Decided (fourth open register, pt4-064):* a two-way row with the Technical Team's Shared semantic model registry carries the prefix check and the new prefix entry; the registry approves nothing. *Settled (fifth open register, tech5-059):* the entry is received by `tech:operation/semantic-model-registration/record-prefix-entry` (Proposal), under the cross-domain contract `tech:catalog/contract/shared-semantic-model-registry-to-catalog-stewardship-change-control-prefix-entry`, owned by the registry.
7. Where an existing product's bundle lives and what happens to it when the product is handed over (not examined).
8. *Decided (fourth open register, R-15, pt4-089; The Board, 11 December 2026):* at stage 4 the Catalog steward (`pt:role/catalog-steward`) is accountable: it prepares the setup and records the outcome. The approval is the team's consensus decision, recorded in the catalog version history as "the team" with the decision record id (R-39). The Consensus facilitator and the TMLU steward contribute. The stage's gap is removed (contract guarantee 12).
