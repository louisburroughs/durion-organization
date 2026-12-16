---
id: tech:catalog/contract/innovation-adoption-register
status: accepted
steward: tech:role/innovation-disseminator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/innovation-adoption-register
graph_nodes: [tech:capability/innovation-adoption-register]
sources:
  - tech:catalog/capability/innovation-adoption-register
  - tech:catalog/specification/innovation-adoption-register
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/contract/recommendation-and-adoption-register
  - tech:catalog/contract/packaging-dissemination-to-reusable-frameworks-components-reusable-components
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 4)
---

# Innovation adoption reporting: capability contract

Promises Reusable frameworks & components, which keeps the one register, that each packaged innovation the Technical Team has recommended, and each team recorded as having adopted it, is passed to that register and to no other; and promises that passing them records nothing in the register itself, holds no shared semantic model and asks nothing of any team. Written for `tech:journey/ontology-quality-tool-release`, stage 6. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A recommended packaged innovation | That the Technical Team recommends a packaged innovation, and which one | Packaging & dissemination itself (Innovation packaging; Adoption documentation). Open: what makes it recommended and which role decides (entry, open question 2). Ontology quality tooling is a component in the one register (steward survey decision, Knowledge Engineering 4) | no | always, to report a recommendation |
| An adoption | That a team has adopted a recommended packaged innovation, and which team, as the team's own record shows it: each product's shipped-component record (Product engineering, `pt:capability/shipped-component-inventory`; Architecture & Standards 9) and, for ontology quality tooling, the team's own dependency record (in this journey, Shared asset dependency tracking; Knowledge Engineering 4). No report is asked of the team. *Proposed:* Open: no context-map row carries either record to this subdomain (entry, open question 4) | no | always, to report an adoption |
| The register's standing for an item | Whether the register shows the item as recommended | Reusable frameworks & components (`tech:catalog/contract/recommendation-and-adoption-register`, output "The register entry") | no | to report an adoption |
| *Proposed.* The origin team | Which Product Team the packaged innovation started in | Technology research & experiments (Product Team innovation intake, output "The received innovation"; same domain) | no | when the innovation started in a Product Team |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed:* A recommendation report | The recommended packaged innovation, for the register to enter (`tech:catalog/contract/recommendation-and-adoption-register`, input "A recommendation … Packaging & dissemination, for packaged innovations") | Reusable frameworks & components. *Proposed:* Open: no context-map row names it (entry, open question 3) | no |
| *Proposed:* An adoption report | The team that adopted a recommended packaged innovation, against that recommendation | Reusable frameworks & components. *Proposed:* Open: same row question | no |
| *Proposed.* The report status of an item | Whether its recommendation and which adoptions have been passed to the register | Packaging & dissemination; Innovation disseminator | no |
| An adoption report to the origin team | That the innovation the team shared was packaged and which teams adopted it | The origin team's Local innovation (Product Team), as an agreed message on the existing "innovations discovered locally" link (steward survey decision, Experimentation & Innovation 2), on the two-way row "innovations discovered locally; adoption report back to the team where the innovation started" (Technical context map, Product Teams) | no |

*Proposed:* "recommendation report" and "adoption report" are this entry's names for what is passed.

## Preconditions

1. To report a recommendation: the item is a packaged innovation and the Technical Team recommends it (first scenario, Given; graph description). Open: whether ontology quality and validation tooling counts, and what makes an item recommended (entry, open questions 1 and 2).
2. To report a recommendation: the item, and that the Technical Team recommends it, are stated (first scenario, Given).
3. To report an adoption: the register shows the item as recommended (second scenario, Given; third scenario).
4. To report an adoption: the team's own record shows that the team has adopted the item, and the team is stated (second scenario, Given; Architecture & Standards 9; Knowledge Engineering 4).
5. To send an adoption report to the origin team: the packaged innovation started in a Product Team, and that team is recorded as its origin (sixth scenario, Given; steward survey decision, Experimentation & Innovation 2).

## Guarantees

1. A recommended packaged innovation is passed to the one register in Reusable frameworks & components, and no register of recommendations is kept here ("A recommended packaged innovation is passed to the one register"; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 1).
2. Passing is not recording: the entry is made by the Recommendation and adoption register, and this capability writes nothing into the register itself (same scenario; `tech:catalog/contract/packaging-dissemination-to-reusable-frameworks-components-reusable-components`, Permitted interactions).
3. An adoption is passed against the recommendation it belongs to, naming the team ("A team's adoption is passed against the recommendation it belongs to").
4. No adoption is passed for an item the register does not show as recommended ("An adoption of an item the register does not show is not passed").
5. A shared semantic model, or its adoption, is never passed; it stays in the Shared semantic model registry ("A shared semantic model is not passed to the register"; policy, point 2).
6. Reporting a recommendation or an adoption requires nothing of any team and approves or changes nothing in any product ("Reporting an adoption asks nothing of any team"; Technical domain map, purpose, "Demonstrate, don't police").
7. What is passed names teams, never a person (second scenario; entry, Personal data).
8. Nothing a product ships is passed as an adoption: that record stays with the Product Team (policy, point 3). No scenario states it.
9. When an adoption of a packaged innovation that started in a Product Team is reported, the origin team is also sent an adoption report naming the adopting teams and no person; the report asks nothing of the origin team ("The team where an innovation started is told of its adoption"; steward survey decision, Experimentation & Innovation 2).

10. An adoption is counted only from the adopting team's own record (a product's shipped-component record, or for ontology quality tooling the team's own dependency record), and no report of its adoption is asked of the team ("An adoption is counted from the team's own record"; steward survey decisions, Architecture & Standards 9 and Knowledge Engineering 4).

It promises nothing about whether every adoption is reported: no context-map row yet carries the teams' records to this subdomain (entry, open question 4).

## Error behaviour

Codes marked *new* are proposed in this run's notes; the others exist in `contracts/errors.md`. No scenario covers the `not-ready`, `provider-unavailable` and `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A recommendation is to be reported and the item, or that the Technical Team recommends it, is not stated | `tech.not-ready.recommendation-not-stated` | Nothing is passed (precondition 2) | States the item and the recommendation |
| *Proposed.* An adoption is to be reported and the team, or the item, is not stated | `tech.not-ready.adoption-report-incomplete` | Nothing is passed (precondition 4) | States the team and the item |
| An adoption is to be reported for an item the register does not show | `tech.not-found.recommendation-not-in-register` | No adoption is passed (precondition 3; guarantee 4) | Has the recommendation reported first, if the Technical Team recommends the item |
| An adoption of a shared semantic model is put forward | `tech.declined.shared-semantic-models-are-registered-separately` | Nothing is passed (guarantee 5) | The Shared semantic model registry |
| What a product ships is put forward as an adoption | `tech.declined.register-is-not-the-shipped-component-record` | Nothing is passed (guarantee 8) | The Product Team's own record of what its product ships |
| This capability is asked to make the entry in the register itself, or to keep its own register | `tech.declined.packaging-is-not-registering` | Nothing is recorded here as a register (guarantees 1 and 2) | Has the entry made by the Recommendation and adoption register |
| A report is asked to require a team to adopt the item | `tech.declined.recommendation-is-not-a-requirement` | Nothing is required of any team (guarantee 6) | A requirement on every team comes only from a standard approved in Standards |
| *Proposed.* The register cannot take the report | `tech.provider-unavailable.adoption-register-unavailable` (*new*) | Nothing is counted as passed (guarantee 2) | Reports again when the register can take it |
| *Proposed.* It is needed whether an item other than ontology quality tooling, not packaged here, is a recommendation the register holds | `tech.undecided.what-counts-as-a-recommendation` | Nothing is passed on an assumption | Stops and raises the open question (entry, open question 1) |
| *Proposed.* It is needed whether a packaged innovation is recommended, and which role decides it | `tech.undecided.innovation-recommendation-decision-not-defined` (*new*) | No recommendation is passed on an assumption | Stops and raises the open question (entry, open question 2) |

## Rules enforced

- [tech:catalog/policy/one-register-of-recommendations-and-adoptions](../policies/one-register-of-recommendations-and-adoptions.md): guarantees 1 and 2 (point 1), guarantee 5 (point 2), guarantee 8 (point 3), and the matching declined errors.
- The Technical domain map's purpose rule "Demonstrate, don't police": guarantee 6. A domain-map statement, not yet a catalog rule.

## Related capabilities

Edges to other capabilities of `tech:journey/ontology-quality-tool-release`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Innovation adoption reporting | triggers | Recommendation and adoption register (`tech:capability/recommendation-and-adoption-register`) | What is passed is what the register enters (graph description, "to the one register"; register contract, input "A recommendation … Packaging & dissemination, for packaged innovations"; `tech:journey/recommendation-register-upkeep` "Comes from" this capability) |
| Shared asset dependency tracking (`pt:capability/shared-asset-dependency-tracking`) | precedes | Innovation adoption reporting | Teams adopt and record the tooling at stage 5 before adopters are reported at stage 6. Knowledge Engineering 4 makes the team's own dependency record what shows an adoption of ontology quality tooling (precondition 4), so a `requires` edge is now supported; the graph keeps `precedes` until it is changed (survey knock-on notes) |
| Cross-context validation (`tech:capability/cross-context-validation`) | precedes | Innovation adoption reporting | Order only: stage 3 before stage 6. Whether a validated item counts as a recommendation is open (entry, open question 1) |

No `requires` edge is reported: no precondition here is shown by a source to hold only because another capability of this journey produced it. Precondition 3 rests on the register, which in this journey sits in the same stage.

## Links

- Capability entry: [`../capabilities/innovation-adoption-register.md`](../capabilities/innovation-adoption-register.md)
- Specification: [`../specifications/innovation-adoption-register.feature`](../specifications/innovation-adoption-register.feature)
- Rules: [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, Decisions from review, "How many registers does the Technical Team keep of what it has recommended and who adopted it?", "Who records the third-party and open-source components products ship?"
- Cross-domain contracts it relies on: none. [`packaging-dissemination-to-reusable-frameworks-components-reusable-components.md`](packaging-dissemination-to-reusable-frameworks-components-reusable-components.md) carries packaged innovations, not recommendations or adoption reports (its open question 2).

## Open questions

1. Settled for ontology quality tooling (Knowledge Engineering 4): a component in the one register. Other items not packaged here stay open (entry, open question 1). Needs agreement from `tech-architecture-standards`.
2. What makes a packaged innovation recommended, and which role decides (entry, open question 2).
3. Which context-map row, if any, carries recommendation and adoption reports to Reusable frameworks & components (entry, open question 3).
4. Settled (Architecture & Standards 9; Knowledge Engineering 4): the team's own record shows an adoption. How that record reaches Packaging & dissemination has no context-map row, and which record governs when a team has both a shipped-component record and a dependency record is not said (entry, open question 4).
5. Whether changes and withdrawals of a recommendation pass through here (entry, open question 5).
6. The adoption report to the origin team travels on the "innovations discovered locally" link (Experimentation & Innovation 2), which the Technical context map now names, two-way; no cross-domain contract carries it (entry, open question 6).
