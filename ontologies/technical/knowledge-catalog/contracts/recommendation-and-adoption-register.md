---
id: tech:catalog/contract/recommendation-and-adoption-register
status: accepted
steward: tech:role/component-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/recommendation-and-adoption-register
graph_nodes: [tech:capability/recommendation-and-adoption-register]
sources:
  - tech:catalog/capability/recommendation-and-adoption-register
  - tech:catalog/specification/recommendation-and-adoption-register
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - tech:catalog/policy/one-standard-billing-service-for-every-product
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 10)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 4)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 17)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-085)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-050)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-018)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L4)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-28)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-048, mgmt4-055, pt4-061)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-040, tech5-033)
---

# Recommendation and adoption register: capability contract

Promises the Technical Team, and whoever must reach the teams that adopted something it recommended, that one register shows what the Technical Team has recommended and which teams adopted each item, counted from each product's shipped-component record; and promises that the register is not a product's record of what it ships, holds no shared semantic model and no product's AI model dependencies, marks the standard billing integration "required by policy", and asks nothing of any team beyond the shipped-component record it already keeps (fourth open register, tech4-048). Written for `tech:journey/billing-service-sourcing-and-integration`, stage 7. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A recommendation | That the Technical Team recommends a component, a framework or a packaged innovation, and which one | Component sourcing (build or buy), Sourcing analyst (graph: "Sourcing recommendations for entry in the register"); Packaging & dissemination, for packaged innovations; Reusable frameworks & components itself | no | always, to enter an item |
| A change to a recommendation | That a recommendation is confirmed, changed or withdrawn, and why (`tech:journey/recommended-component-watch`, outcome); or, for a vendor every product depends on, that it stands as "returned: checks failed" with the failed check named, until Build-or-buy evaluation confirms the same vendor or approves a changed recommendation (L4, 9 December 2026) | Component sourcing (build or buy); Reusable frameworks & components | no | when a recommendation changes |
| A product's shipped-component record | Which recommended items a product embeds, and so which team adopted them (steward survey, Architecture & Standards 9); for ontology quality tooling, the team's own dependency record (Knowledge Engineering 4) | Product engineering, Product Team (`pt:capability/shipped-component-inventory`), on the row Product engineering to Reusable frameworks & components, "Shipped-component records, read for adoption; component adoptions recorded in the recommendation and adoption register by the adopting team's Product engineer (R-28)" (Technical context map; widened, fourth open register, pt4-061: one row carries both records), under the cross-domain contract [`pt:catalog/contract/product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions`](../../../product-team/knowledge-catalog/contracts/product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions.md) (pt5-027, tech5-033 A); a team's own purchase of a recommended component reaches the register on this row too, and on no other (open register 2, pt2-018) | no | always, to record a Product Team's adoption. The adopting team's Product engineer records it from this record (The Board, R-28; fourth open register, tech4-048) |
| A corporate adoption of a recommended item | That the corporation has adopted a recommended item | Workplace technology & support, Management Team, on the row Workplace technology & support to Reusable frameworks & components, "Corporate adoption of a recommended item, recorded in the register (R-28)" (fourth open register, mgmt4-055), sent by `mgmt:capability/workplace-technology-planning` from `approve-system-requirements` (fifth open register, mgmt5-040), under the cross-domain contract [`mgmt:catalog/contract/workplace-technology-support-to-reusable-frameworks-components-corporate-adoption`](../../../management/knowledge-catalog/contracts/workplace-technology-support-to-reusable-frameworks-components-corporate-adoption.md) (mgmt5-080, tech5-033 A); entered directly by the Workplace technology administrator (`mgmt:role/workplace-technology-administrator`), because a corporate adoption has no shipped-component record (The Board, R-28; tech4-048) | no | for a corporate adoption |
| A released version | A version of an item released through Component maintenance and release, or by the domain that builds it (steward survey, Architecture & Standards 10) | Reusable frameworks & components; the releasing domain | no | when a version is released |
| *Proposed.* The retention and legal-hold rules | How long an entry is kept; that a legal hold covers entries, or no longer does | Records management & retention, Business Support (no context-map row; entry, open question 5) | no | Open: no period is set |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The register entry | What is recommended, the standing of the recommendation, and the teams recorded as having adopted it | Reusable frameworks & components; Component sourcing (build or buy) | no |
| The adopting teams of an item | Which teams the register shows as having adopted a recommended item | Reusable frameworks & components (Component advisory and withdrawal, to reach them; `tech:journey/component-fault-advisory`, stage 2). *Proposed:* Open: readers in other teams (entry, open question 4) | no |
| *Proposed.* That an entry has been disposed of | That the retention rules were carried out | Reusable frameworks & components. Open: whether Records management & retention is told | no |

The register names teams, never a person.

## Preconditions

1. To enter a recommendation: the Technical Team recommends the item, and it is a component, a framework or a packaged innovation (specification, first scenario, Given; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 1).
2. To record an adoption: the register shows the recommended item (second scenario, Given).
3. To record an adoption: the product's shipped-component record shows that it embeds the item (second scenario, Given; steward survey, Architecture & Standards 9); for a corporate adoption, the Workplace technology administrator states it. The adopting team's role records it: the Product engineer in a Product Team, the Workplace technology administrator for the corporation (The Board, R-28, third open register, 10 December 2026).
4. To dispose of an entry: the retention schedule allows it and no legal hold covers the entry (fifth scenario; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`, point 2). Open: no period is set.

## Guarantees

1. What the Technical Team recommends is shown in the one register, and no other register of its recommendations or their adoptions is kept ("What the Technical Team recommends is entered in the one register").
2. An adoption is recorded against the recommendation it belongs to, and the register shows the team among the teams that adopted the item ("A team's adoption is recorded against the recommendation").
3. For a recommended item, the teams the register shows as having adopted it can be given to whoever must reach them (same scenario; `tech:journey/component-fault-advisory`, stage 2).
4. A shared semantic model is never entered; it stays in the Shared semantic model registry, governed by the team that built it ("A shared semantic model is not entered in the register").
5. The register never stands in for a product's own record of the components it ships; that record stays with the Product Team ("The register does not stand in for a product's own record of what it ships").
6. An entry under a legal hold is not disposed of ("An entry under a legal hold is not disposed of").
7. Recording a recommendation or an adoption requires nothing of any team and approves nothing in any product (entry, Exceptions, "A recommendation is not a requirement"; Technical domain map, "Demonstrate, don't police"). No scenario states it.
8. The register names no person (entry, Personal data; graph description, "which teams adopted each one"). No scenario states it.
9. An adoption is recorded from the product's shipped-component record, by the adopting team's Product engineer, and no separate report is asked of the team ("A team's adoption is recorded from its product's shipped-component record"; steward survey, Architecture & Standards 9; The Board, R-28; fourth open register, tech4-048). A corporate adoption, which has no such record, is entered directly by the Workplace technology administrator.
10. The standard billing integration is shown marked "required by policy", and guarantee 7's non-binding rule is not shown as applying to it ("The standard billing integration is entered marked \"required by policy\""; same decision; `tech:catalog/policy/one-standard-billing-service-for-every-product`).
11. A product's AI model dependencies are never entered; Model provider watch reads them from the shipped-component records ("A product's AI model dependencies are not kept in the register"; same decision).
12. Every released version of an MCP generator, agent framework, automation tool or model integration is entered, with the teams that adopted it ("Every released version of an AI & Agent Engineering item is entered"; steward survey, Architecture & Standards 10, citing AI & Agent Engineering 1).
13. Ontology quality tooling is entered as a component, and its adoption is shown by the adopting team's own dependency record, with no report asked of the team ("Ontology quality tooling is entered as a component"; Technical steward-survey decisions, Knowledge Engineering 4).
14. The register owns only what the Technical Team recommended and who adopted it. It refers to, and does not own, a product's shipped-component record, a shared semantic model or a data asset; for a vulnerability, Vulnerability tracking finds adopters from each team's shipped-component inventory, not from the register (Business Support steward-survey decisions, Data Management & Security 6 and 17). No scenario states it.
15. A team's own purchase of a component Durion has recommended is recorded in the register as an adoption, as for any adopter; ordering under a shared vendor's contract through Procurement adds no approval gate on the team's purchase ("A team's own purchase of a recommended component is recorded as an adoption"; pt-085, 9 December 2026). The adoption is read from the product's shipped-component record on the row "Shipped-component records, read for adoption"; the team's purchase order sends no adoption to Component sourcing, and no row from Purchasing & outside services carries one, so an adoption is never counted twice (open register 2, pt2-018).

It promises nothing about whether the register is complete: when the register is reconciled with what products ship is open (open question 3).

## Error behaviour

All codes are new and are proposed in this run's notes. No scenario covers the `undecided`, `not-ready` and `not-found` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A recommendation is to be entered and the item, or that the Technical Team recommends it, is not stated | `tech.not-ready.recommendation-not-stated` | Nothing is entered (precondition 1) | States the item and the recommendation |
| An adoption is to be recorded and the team, or the item, is not stated | `tech.not-ready.adoption-report-incomplete` | Nothing is recorded (preconditions 2 and 3) | States the team and the item |
| An adoption, a change or a reading is asked for an item the register does not show | `tech.not-found.recommendation-not-in-register` | Nothing is recorded or returned (precondition 2) | Has the recommendation entered first, if the Technical Team recommends the item |
| A shared semantic model is put forward for the register | `tech.declined.shared-semantic-models-are-registered-separately` | It is not entered (guarantee 4) | The Shared semantic model registry |
| The register is asked to hold, or to answer for, what a product ships | `tech.declined.register-is-not-the-shipped-component-record` | It holds no such record (guarantee 5) | The Product Team's own record of what its product ships |
| A second register of recommendations or adoptions is asked for, or an entry is to be kept apart from the register | `tech.declined.one-register-only` | No second register is kept (guarantee 1) | Has the recommendation or adoption entered in the one register |
| The register is asked to require a team to adopt something, or to treat a recommendation as binding | `tech.declined.recommendation-is-not-a-requirement` | Nothing is required of any team (guarantee 7) | A requirement on every team comes only from a standard approved in Standards |
| An entry is to be disposed of and a legal hold covers it | `tech.declined.register-entry-under-legal-hold` | The entry is kept (guarantee 6) | Waits until the hold is lifted |
| *Proposed.* An entry is to be disposed of and it is needed how long the register's entries are kept | `tech.undecided.register-retention-period` | Nothing is disposed of on an assumption | Stops and raises the open question (entry, open question 6) |
| *Proposed.* It is needed whether something is a recommendation the register holds (a release of a component, a reference architecture, a design system, the Technical Team's own tooling) | `tech.undecided.what-counts-as-a-recommendation` | Nothing is entered on an assumption | Stops and raises the open question (entry, open question 1) |
| An adoption is to be recorded and no shipped-component record shows it | `tech.not-ready.adoption-report-incomplete` | Nothing is recorded (precondition 3; guarantee 9) | Waits for the product's shipped-component record to show the item |
| A product's AI model dependencies are put forward for the register | `tech.declined.register-is-not-the-shipped-component-record` | They are not entered (guarantee 11) | Model provider watch reads them from the shipped-component record |
| *Proposed.* It is needed when, or against what, the register is reconciled with what products ship | `tech.undecided.register-reconciliation` | The register is not treated as complete | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A reading is asked from outside the Technical Team and it is needed whether that team may read the register | `tech.undecided.register-access-from-other-teams` | Nothing is given on an assumption | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- [tech:catalog/policy/one-register-of-recommendations-and-adoptions](../policies/one-register-of-recommendations-and-adoptions.md): guarantee 1 (point 1), guarantee 4 (point 2), guarantee 5 (point 3), and the three matching declined errors.
- [bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (point 2): precondition 4, guarantee 6.
- The Technical domain map's purpose rule "Demonstrate, don't police": guarantee 7. A domain-map statement, not yet a catalog rule.

## Related capabilities

Edges to other capabilities of `tech:journey/billing-service-sourcing-and-integration`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Shipped-component inventory (`pt:capability/shipped-component-inventory`) | precedes | Recommendation and adoption register | Adoption counts from the product's shipped-component record (steward survey, Architecture & Standards 9). Stage 7 of this journey would use it beside Billing integration operation |
| Recommendation and adoption register | parallel_with | Billing integration operation (`pt:capability/billing-integration-operation`) | Same stage (7); the embedding reaches the register through the shipped-component record, not by a report |
| Standard billing integration (`tech:capability/standard-billing-integration`) | precedes | Recommendation and adoption register | Order only: stage 5 before stage 7 |

The order-only edge from Component maintenance and release is reported in that contract. No `requires` edge is reported: no precondition here is shown by a source to hold only because another capability of this journey produced it.

## Links

- Capability entry: [`../capabilities/recommendation-and-adoption-register.md`](../capabilities/recommendation-and-adoption-register.md)
- Specification: [`../specifications/recommendation-and-adoption-register.feature`](../specifications/recommendation-and-adoption-register.feature)
- Rules: [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [retention schedule and legal holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support)
- Decisions: Technical domain map, Decisions from review, "How many registers does the Technical Team keep of what it has recommended and who adopted it?", "Who records the third-party and open-source components products ship?", "How far do legal holds and the retention schedule reach?"; steward survey, Architecture & Standards 9 and 10.
- Cross-domain contracts it relies on: [`mgmt:catalog/contract/workplace-technology-support-to-reusable-frameworks-components-corporate-adoption`](../../../management/knowledge-catalog/contracts/workplace-technology-support-to-reusable-frameworks-components-corporate-adoption.md) (corporate adoption, row mgmt4-055; mgmt5-040, mgmt5-080) and [`pt:catalog/contract/product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions`](../../../product-team/knowledge-catalog/contracts/product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions.md) (shipped-component records and Product Team adoptions, row widened under pt4-061; pt5-027). Both written by the sending side (fifth open register, tech5-033 A, 11 December 2026). No row carries the register out to another team or the retention rules to it.

## Open questions

1. What counts as a recommendation (entry, open question 1).
2. Decided: adoption counts from shipped-component records, and no team is asked to report (Architecture & Standards 9). The records come in on the row "Shipped-component records, read for adoption" (Technical context map; open register 2, pt2-018), so precondition 3 can be checked by rule. Settled with R-28 (fourth open register, tech4-048 (a), 11 December 2026): the adopting team's Product engineer records the adoption from that record, and nothing else is asked of the team; a corporate adoption is entered directly by the Workplace technology administrator on the mgmt4-055 row.
3. When and against what the register is reconciled (entry, open question 3).
4. Who outside the Technical Team may read the register (entry, open question 4).
5. The hand-overs with no context-map row (entry, open question 5). Settled for the two adoption rows (pt4-061, mgmt4-055; fifth open register, tech5-033 A, 11 December 2026): each now has a cross-domain contract written by the sending side, [`mgmt:catalog/contract/workplace-technology-support-to-reusable-frameworks-components-corporate-adoption`](../../../management/knowledge-catalog/contracts/workplace-technology-support-to-reusable-frameworks-components-corporate-adoption.md) (mgmt5-080) and [`pt:catalog/contract/product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions`](../../../product-team/knowledge-catalog/contracts/product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions.md) (pt5-027).
6. No retention period is set, and how a legal hold reaches the team is not recorded (entry, open question 6).
7. No law is stated. Whether any law or customer contract requires a record of the software components a product ships or depends on (US: federal and the states involved, not listed; Canada differs federally and by province) has no source in the RAG.
