---
id: pt:catalog/contract/help-content-currency
status: accepted
steward: pt:role/education-content-author
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/help-content-currency
graph_nodes: [pt:capability/help-content-currency]
sources:
  - pt:catalog/capability/help-content-currency
  - pt:catalog/specification/help-content-currency
  - pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge
  - pt:catalog/contract/approved-knowledge-publishing
  - pt:catalog/contract/change-impact-tracing
  - pt:catalog/contract/user-guide-and-help-content-authoring
  - pt:catalog/policy/catalog-updated-before-behavior-changes
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 11)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations other 19)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 14)
---

# Help content currency: capability contract

Promises the Education content author, Customer support and, through them, the product's customers that guides, help content and training which lag the approved catalog are found, and that an update brings them in step only once the accountable role has approved it and only with meaning from the published language. It sits in **Customer onboarding & education** (Product Team, Customer Experience). Written for `pt:journey/catalog-first-behavior-change`, stage 8, and to hold for the capability's other journeys (entry, Used by). The grouping of inputs and outputs, and the terms "currency signal", "lagging content" and "content update", are *Proposed*. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The currency signal | That what customers learn from may no longer match the catalog or the product: a change of the published language, an impact report, a release, a gap support revealed, a corrected entry | See the rows below; *Proposed* grouping | no | always |
| That the published language has changed | A fact about the published language | Catalog stewardship & change control ([cross-domain contract](catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md), Exposed; `pt:catalog/contract/approved-knowledge-publishing`, guarantee 4) | no | when the signal is a catalog change |
| The published language | The approved catalog, as the product's language | Catalog stewardship & change control (same cross-domain contract) | no | always |
| *Proposed.* The impact report | The help content a change of meaning reaches | Change impact tracing, Catalog stewardship & change control (`pt:catalog/contract/change-impact-tracing`, guarantee 2, to the Education content author). Open: no context-map row is recorded as carrying it (that contract, open question 4) | no | when a change of meaning is traced; not a condition |
| A report of outdated or missing help content | A gap support revealed | Support specialist, Customer support (Customer Experience shared kernel; graph role edge) | *Proposed:* no, as *Proposed*: the report names content, not the customer who asked (open question 10) | when the signal is a support gap |
| *Proposed.* What a release changes | Notice of what the release changes | Product Development. Open: no context-map row (open question 3) | no | Open |
| The guides, help content and training held | The content as currently approved | Customer onboarding & education (User guide and help content authoring; Customer training delivery) | *Proposed:* no, as *Proposed* | always |
| The approval of the update | That the accountable role, having checked the update, approves or declines it | Education content author (`pt:role/education-content-author`) | no | always, before the update stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Lagging content | Which pieces of content the signal reaches, and why each lags | Education content author | no |
| The drafted content update | An update to lagging content, awaiting the accountable role's check | Education content author | *Proposed:* no, as *Proposed* |
| The approved content update | Content brought in step with the published language, approved by the accountable role | Customer onboarding & education (for publication by User guide and help content authoring; open question 1) | *Proposed:* no, as *Proposed* |

## Preconditions

1. A currency signal has been stated (scenarios "A change of the published language finds the help content that lags it" and "A gap support reveals is taken up as a currency signal", Given; entry, Starts when).
2. What an update says the product does is in the published language, that is, approved and published by Approved knowledge publishing (scenario "Help content is not brought ahead of the catalog"; cross-domain contract, Exposed; `pt:catalog/contract/approved-knowledge-publishing`, guarantee 1).
3. *Proposed.* Before an update stands: the Education content author has checked and approved it (scenarios "An approved update brings lagging content in step" and "An update that is not approved does not stand"; rests on the candidate mode).

## Guarantees

1. For a change of the published language, every piece of content that describes the changed meaning is identified as lagging, with why it lags ("A change of the published language finds the help content that lags it").
2. A gap the Support specialist reports is checked against the published language, and content found to lag is identified as lagging ("A gap support reveals is taken up as a currency signal").
3. An approved update brings the content in step, and it is no longer recorded as lagging ("An approved update brings lagging content in step").
4. *Proposed.* An update that is not approved, or is declined, does not stand; the content stays as it was and is still recorded as lagging ("An update that is not approved does not stand").
5. Content is never brought ahead of the catalog: an update uses only meaning from the approved catalog, describes no behaviour the catalog does not yet state, and changes the meaning of no entry ("Help content is not brought ahead of the catalog"; cross-domain contract, Permitted interactions; `pt:catalog/policy/catalog-updated-before-behavior-changes`, statement 1).
6. When the catalog changes ahead of behaviour, this capability finds the affected content and User guide and help content authoring rewrites it ("Affected content is found here and rewritten in authoring"; steward survey, Product Ontology 14).
7. A rewritten update is approved in step with the catalog and is published at release, not before ("A rewritten update is published at release"; Product Ontology 14).
8. On a rollback the content reverts; the catalog reverts only if the meaning is withdrawn, which Catalog stewardship & change control decides ("On a rollback the content reverts"; Product Ontology 14).

It promises nothing about publication or notice to support (User guide and help content authoring), the legal accessibility standard, the disclosure gate, or telling customers who relied on wrong content (entry, open questions 4 to 7).

## Error behaviour

Codes marked *new* are proposed in the notes for the team's `contracts/errors.md`; the others exist.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Content is to be checked and no currency signal has been stated | `pt.not-ready.currency-signal-not-stated` (*new*) | Nothing is checked | State the change, report or release that content may lag |
| *Proposed.* An update is to stand and the Education content author has not approved it | `pt.not-ready.content-update-not-approved` (*new*) | The update does not stand (guarantee 4) | Take the update to the accountable role's check |
| *Proposed.* The update is declined at the check | `pt.declined.content-update-not-accepted` (*new*) | The update does not stand; the content stays as it was and is still lagging (guarantee 4) | Change the update and propose it again |
| *Proposed.* An update or a lagging-content record is looked for and none exists | `pt.not-found.content-update-not-found` (*new*) | Nothing is returned | Check which content or signal is meant |
| A term or rule the update would use is not in the published language | `pt.not-found.published-language-entry-not-found` | The product is not described with it (guarantee 5) | Check whether the entry is approved |
| The update would rest on an entry not yet approved, or describe behaviour the catalog does not yet state | `pt.not-ready.entry-not-approved-for-publishing` | Nothing is written ahead of the catalog (guarantee 5) | Wait for the catalog to change |
| *Proposed.* An impact report is asked for and none exists for the change | `pt.not-found.impact-report-not-found` | Nothing is returned; the check can still run on the change of the published language | Check which change is meant, or have it traced |
| *Proposed.* Notice of what a release changes is to reach Customer onboarding & education and no context-map row carries it | `pt.undecided.release-notice-to-education-not-agreed` | Open | Stop and raise the open question (entry, open question 3) |
| *Proposed.* It must be known which legal accessibility standard updated content must meet | `pt.undecided.help-content-accessibility-check` | No update is presented as meeting a legal standard; the guidance itself comes from the Technical Team (steward survey, Customer Experience 11) | Stop and raise the open question (entry, open question 4) |
| *Proposed.* It must be known whether updated content passes Governance's disclosure gate | `pt.undecided.help-content-disclosure-gate` | Nothing is published as having passed the gate | Stop and raise the open question (entry, open question 6) |
| *Proposed.* Catalog content itself would be published outside the team in the update, and it is not decided where describing the product ends and publishing catalog content begins (narrowed to that boundary, open register 4, pt4-063; a publication of catalog content itself is the team's consensus decision, not this capability's) | `pt.undecided.publication-outside-the-team` | Nothing is published on a guess | Stop and raise the open question |
| *Proposed.* Customers who relied on content found wrong are to be told, and no rule says whether or how | `pt.undecided.customers-told-of-corrected-content` (*new*) | Nobody is told on a guess; the content is still brought in step | Stop and raise the open question (entry, open question 7) |

## Rules enforced

- Guarantee 5 rests on `pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge`, guidelines rule 2 (Established) and `pt:catalog/policy/catalog-updated-before-behavior-changes`, statement 1 (draft).
- Guarantees 3 and 4 rest on the graph's mode and mode reason (candidate), not on a catalog rule.
- Guidelines rule 15 (Established) is not applied beyond the error `pt.undecided.publication-outside-the-team`.
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company` is not applied: whether it reaches a Product Team's own messages to its customers is open.

## Related capabilities

Edges within `pt:journey/catalog-first-behavior-change` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/help-content-currency` | requires | `pt:capability/approved-knowledge-publishing` | Precondition 2: what an update says holds only because Approved knowledge publishing made the changed meaning part of the published language (its guarantees 1 and 4) |
| `pt:capability/change-impact-tracing` | precedes | `pt:capability/help-content-currency` | Order only: stage 2 before stage 8. The impact report reaches the Education content author (its guarantee 2) but is not a condition of the check |
| `pt:capability/feature-implementation` | precedes | `pt:capability/help-content-currency` | Order only: stage 7 before stage 8. Whether content waits for the release is open (entry, open question 2) |
| `pt:capability/change-impact-tracing` | triggers | `pt:capability/help-content-currency` | When the catalog changes ahead of behaviour, this capability finds the affected content (guarantee 6; steward survey, Product Ontology 14) |

## Links

- Capability entry: [`../capabilities/help-content-currency.md`](../capabilities/help-content-currency.md)
- Specification: [`../specifications/help-content-currency.feature`](../specifications/help-content-currency.feature)
- Rules: [`catalog-updated-before-behavior-changes`](../policies/catalog-updated-before-behavior-changes.md) (statement 1); [`disclosure-gate-for-what-leaves-the-company`](../../../management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md) (not applied; open); guidelines rules 2 and 15 (Established).
- Decisions: Product Team domain map, Decisions from review, "Who onboards customers and writes user guides and help content?".
- Cross-domain contracts it relies on: [`catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md`](catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md) (receiving side). It writes none: what it hands on stays inside Customer Experience.
- Neighbouring capability in the same subdomain: [`user-guide-and-help-content-authoring.md`](user-guide-and-help-content-authoring.md).

## Open questions

1. Settled (steward survey, Product Ontology 14): this capability finds affected content and User guide and help content authoring rewrites it. Still open: authoring is not used at stage 8 of `pt:journey/catalog-first-behavior-change` in the graph.
2. Settled (Product Ontology 14): an approved update is published at release; on a rollback the content reverts.
3. Whether notice of what a release changes reaches this subdomain, and how; no context-map row.
4. Partly settled (steward survey, Customer Experience 11): the Technical Team's accessibility practice guidance covers help content and training. Still open: the binding legal standard (US federal and state first, then Canada); not in the RAG.
5. Settled (Shared Operations other 19, answered by Customer Experience): from one source to the help centre and as in-product help. Still open: no context-map row from Customer onboarding & education to Customers.
6. Whether help content passes Governance's disclosure gate. Needs agreement from `mgmt-strategy-governance`.
7. Whether and how customers who relied on content later found wrong are told.
8. How a gap that needs meaning the catalog lacks is reported back to Catalog stewardship & change control; no row runs back.
9. Whether training (Customer training delivery) is brought in step by this capability's approval or by its own.
10. Whether a support report or the content may carry customer data or a person; the personal-data flags assume not.
