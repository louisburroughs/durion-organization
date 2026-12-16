---
id: pt:catalog/contract/approved-knowledge-publishing
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/approved-knowledge-publishing
graph_nodes: [pt:capability/approved-knowledge-publishing]
sources:
  - pt:catalog/capability/approved-knowledge-publishing
  - pt:catalog/specification/approved-knowledge-publishing
  - pt:catalog/capability/catalog-version-history
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 16)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-063)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-043.3)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-045)
---

# Approved knowledge publishing: capability contract

Promises Customer support, Marketing and Customer onboarding & education that the published language they work from is the approved catalog, unchanged, and nothing else. It promises the team that publishing approves, adds and corrects no meaning. It sits in **Catalog stewardship & change control** (Product Team, Product Ontology domain). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The approved entries of the catalog | Terms, policies, invariants, state models and specifications whose meaning has been approved | Catalog stewardship & change control (Meaning approval, `pt:capability/meaning-approval`) | *Proposed:* no (Open: nothing states that the catalog holds none; open question 4) | always |
| The recorded version of each approved entry | Which version of the entry is the approved one | Catalog stewardship & change control (Catalog version history, `pt:capability/catalog-version-history`) | no | always |
| *Proposed.* That approved meaning has changed | A fact about the catalog | Catalog stewardship & change control (Catalog change control, `pt:capability/catalog-change-control`) | no | when an entry already published is changed |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The published language | The approved catalog, as the product's language | Customer support ("grounded answers"), Marketing ("accurate positioning") and Customer onboarding & education ("approved knowledge"): the three context-map rows | no |
| *Proposed.* That the published language has changed | A fact about the published language, with the catalog version it was published from (*Proposed* shape) | The same three subdomains; Catalog steward | no |

## Preconditions

1. The entry's meaning has been approved in the catalog (scenarios "An approved entry becomes part of the published language" and "An entry that is not approved is not published"; guidelines rule 2).
2. The version of the approved entry has been recorded in the catalog version history at approval, before publishing, in every journey (scenario "An approved entry becomes part of the published language"; `pt:journey/meaning-approval`, stage 5 before stage 6; Product Evolution 16).

## Guarantees

1. Every approved entry whose version is recorded is part of the published language, and the published language is available to Customer support, Marketing and Customer onboarding & education (scenario "An approved entry becomes part of the published language").
2. Nothing that is not approved is published: no evidence, proposal or draft (scenario "An entry that is not approved is not published").
3. The published language states the approved meaning unchanged; publishing approves, adds and corrects nothing (scenario "Publishing adds no meaning").
4. *Proposed.* When approved meaning changes, the published language states the changed meaning, and the three subdomains can tell that it has changed (scenario "The published language follows a change of approved meaning").
5. It makes the catalog available to the three subdomains of the team only. It is not a decision to publish catalog content outside the team: such a decision is the team's consensus decision under its decision rights, on row 130, and licensing catalog content to others stays reserved outside the team (capability entry, Exceptions; guidelines rule 15; third open register, pt3-045 open question 7; fourth open register, pt4-063; no scenario).
6. Publishing does not put a change of meaning in force: a changed entry is in force from release, and the published language shows the version recorded at approval (scenario "Published meaning is in force from release"; Product Evolution 16).
7. In a product transfer the capability does nothing of its own: the published language stays published as it is, the bundle passes by Product handover, and the complete version history with its holds passes on the row Catalog stewardship & change control to Product succession & continuity (third open register, pt3-043.3, 10 December 2026; Product Evolution 14 and 15). No scenario.

## Error behaviour

Every code is defined in the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An entry is to be published and its meaning has not been approved | `pt.not-ready.entry-not-approved-for-publishing` | The entry is not published (guarantee 2) | Take the entry to Meaning approval, or leave it as evidence or a proposal |
| An approved entry is to be published and its version has not been recorded | `pt.not-ready.catalog-version-not-recorded` | The entry is not published (precondition 2) | Have the version recorded in the catalog version history |
| Publishing is asked to add to, reword or correct the meaning of an entry | `pt.not-permitted.publishing-changes-no-meaning` | The published language is unchanged (guarantee 3) | Take the change to Catalog change control, or the error to Catalog error correction |
| *Proposed.* A term or rule is looked for in the published language and it is not there | `pt.not-found.published-language-entry-not-found` | Nothing is changed | Check whether the entry is approved; if not, it is evidence or a proposal and no answer may rest on it as a rule |
| Catalog content is to be published outside the team and no team consensus decision to publish it is recorded | `pt.not-ready.publication-not-decided-by-team` (fourth open register, pt4-063) | Nothing is published outside the team (guarantee 5) | Take the publication to the team's consensus decision on row 130 |
| Catalog content is to be licensed to another party | `pt.not-permitted.catalog-licensing-reserved` (fourth open register, pt4-063) | Nothing is licensed (guarantee 5) | The matter stays reserved outside the team (pt3-045, open question 7) |

## Rules enforced

No policy or invariant in a catalog governs this capability. The contract rests on, and adds nothing to:

- Product ontology guidelines, rule 2 (Established): precondition 1 and guarantee 2.
- Product ontology guidelines, rule 3 (Established): guarantees 3 and 4.
- Product ontology guidelines, rule 15 (Established): guarantee 5.
- Steward survey, Product Evolution 16: precondition 2 and guarantee 6.

## Related capabilities

Edges to capabilities of `pt:journey/product-transfer` only, as in the Product Team graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/approved-knowledge-publishing` | requires | `pt:capability/catalog-version-history` | Precondition 2: the recorded version of an approved entry is produced by Catalog version history. The version is recorded at approval, before publishing, in every journey (Product Evolution 16) |
| `pt:capability/approved-knowledge-publishing` | parallel_with | `pt:capability/product-handover` | Both at stage 2 of `pt:journey/product-transfer`, Transfer of the ontology and product knowledge; no source states an order or a dependency |

## Links

- Capability entry: [`../capabilities/approved-knowledge-publishing.md`](../capabilities/approved-knowledge-publishing.md)
- Specification: [`../specifications/approved-knowledge-publishing.feature`](../specifications/approved-knowledge-publishing.feature)
- Rules: none in a catalog.
- Decisions: steward survey, Product Evolution 16 (`ontologies/product-team/domain-models/decisions-steward-survey.md`): the version is recorded at approval, before publishing, in every journey; the journeys whose stages do not yet show that order (for example `pt:journey/product-transfer`, stage 2) are listed in the survey knock-on notes. Third open register, pt3-043.3, 10 December 2026: nothing of its own at stage 2 of `pt:journey/product-transfer` (guarantee 7); `pt.undecided.published-language-in-product-transfer` retires with no replacement, and the gap on that stage can be removed in the graph. Third open register, pt3-045 (`ontology-bundle-setup` open question 7, 10 December 2026): a decision to publish part of the curated catalog outside the team is the team's consensus decision under its decision rights (row 130), and licensing to others stays reserved outside the team. Fourth open register, pt4-063, 11 December 2026: this capability keeps no separate undecided case; `pt.undecided.publication-outside-the-team` is replaced here by `pt.not-ready.publication-not-decided-by-team`, with `pt.not-permitted.catalog-licensing-reserved` for licensing. The old code stays, narrowed, only in other domains' files that ask where describing the product ends and publishing catalog content begins.
- Cross-domain contracts it relies on: [`catalog-stewardship-change-control-to-customer-support-grounded-answers.md`](catalog-stewardship-change-control-to-customer-support-grounded-answers.md), [`catalog-stewardship-change-control-to-marketing-accurate-positioning.md`](catalog-stewardship-change-control-to-marketing-accurate-positioning.md), [`catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md`](catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md) (all draft, owned by Catalog stewardship & change control).

## Open questions

1. For what content the team may decide to publish outside the team (guidelines rule 15; the operating model lists publication boundaries among the decisions to ratify). Who decides is settled (pt3-045, pt4-063; Links, Decisions).
2. What becomes of answers, marketing material and guides already written from an entry that is later corrected or retired.
3. Whether the product's own AI agent reads the published language unattended when it answers customers; not examined.
4. Whether the approved catalog may hold personal data. Nothing in the repository states a rule; no legal point is stated here.
5. Note: guarantee 5 has no scenario; it rests on pt3-045 and pt4-063.
