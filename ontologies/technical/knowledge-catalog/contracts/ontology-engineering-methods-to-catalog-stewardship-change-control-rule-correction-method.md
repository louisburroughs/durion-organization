---
id: tech:catalog/contract/ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method
status: accepted
steward: tech:role/ontology-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/ontology-engineering-methods
  to: pt:subdomain/catalog-stewardship-change-control
  carries: "The method for correcting a wrong catalog entry"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/ontology-engineering-methods, pt:subdomain/catalog-stewardship-change-control]
sources: [tech:catalog/capability/ontology-rule-correction-method, tech:catalog/contract/ontology-rule-correction-method, tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies, pt:catalog/capability/catalog-error-correction, tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching, ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 12), "ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-126, confirmed in BOARD-ANSWERS.md)", "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-036, R3-W3, R3-W7)"]
---

# Ontology engineering methods to Catalog stewardship & change control, the method for correcting a wrong catalog entry: cross-domain contract

Promises every Product Team the approved method for correcting an accepted catalog or graph entry found wrong and tracing what was built on it, offered after the team's rule correctness review, for the team to use by choice; and promises that nothing on this link confirms, approves or corrects anything in a team's catalog, or requires a team to use the method.

## Context-map link realized

Decided 10 December 2026 (third open register, tech3-036, agreed by `pt-product-ontology`; `FINAL-SET.md` section 3 and work points R3-W3 and R3-W7). The rows are drawn:

- Technical Team context map, section 4, Product Teams: "Ontology engineering methods | The method for correcting a wrong catalog entry (approved versions, including revised or withdrawn ones), offered after the team's rule correctness review; using it is optional | Out to the team".
- Product Team context map, Technical Team: "Catalog stewardship & change control | The method for correcting a wrong catalog entry | Into the Product Team".

The existing contract for "ontology methods, coaching" ([`ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching`](ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching.md)) is not widened.

## Owner

Ontology engineering methods (Technical Team, Knowledge Engineering) owns the meaning of the method. Catalog stewardship & change control (Product Team, Product Ontology) is its customer: it confirms the error, approves the corrected meaning and corrects its own catalog. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/ontology-rule-correction-method`. Receiving capability: `pt:capability/catalog-error-correction`, which uses the method at stage 5 of `pt:journey/catalog-error-correction` as optional coaching (decided 9 December 2026, `FINAL-SET.md` pt-007; Product Ontology 12).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The approved correction method | *Proposed:* How to correct an accepted catalog or graph entry found wrong by a new version, keep the wrong version, and trace what was built on it, with its version | no | Once the Ontology methodologist has approved the version (`tech:catalog/contract/ontology-rule-correction-method`, precondition 1, guarantee 1) |
| That the method was revised or withdrawn | The event `tech:event/ontology-rule-correction-method/method-version-approved`, emitted when a version is approved. A withdrawal is a version that withdraws the method. The notice binds no team (second confirmation cycle, 10 December 2026, Q-126) | no | When the version is approved |

## Required

Nothing. The link is "Out to the team" in the Technical map and "Into the Product Team" in the Product Team map. A team needs no request to read or use the method. No part of a team's catalog, and none of its evidence, crosses back on this link; a case a team chooses to share has no route yet (`tech:catalog/contract/ontology-rule-correction-method`, open question 4).

## Permitted interactions

Kind of interface: an **open host service** ("Knowledge Engineering → Product Teams | Open host service | Methods, templates and coaching. Each team stays accountable for its own ontology", Technical context map, section 2). It is never an approval gate (context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Ontology engineering methods | Make approved versions of the method available; announce a new or withdrawing version by the event | Confirm an error, approve or write a correction, or trace anything in a team's catalog; require a team to use the method; *Proposed:* offer a draft as the method |
| Catalog stewardship & change control | Use the method during a correction, or not, and record that it did not (Product Ontology 12) | Treat the method as a binding standard: only a standard approved in Standards binds (Technical context map, design principle 2) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Method revision | Technical Team | |
| Ontology rule correction method | none | Name of the capability; no glossary entry |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The method is asked for and no version has been approved | `tech.not-ready.rule-correction-method-not-approved` | Corrects with guide 3's change control meanwhile; waits for, or asks for, an approved version |
| The Technical Team is asked through this link to confirm an error, approve or write a correction, trace or notify in a team's catalog, or to require the method | `tech.declined.outside-ontology-rule-correction-method` | Acts in its own catalog stewardship; whether a rule is right goes to the rule correctness review method |

## Links

- Capability contracts on each side: [`ontology-rule-correction-method.md`](ontology-rule-correction-method.md); Product Team: [`catalog-error-correction.md`](../../../product-team/knowledge-catalog/contracts/catalog-error-correction.md) (draft).
- Specification: [`../specifications/ontology-rule-correction-method.feature`](../specifications/ontology-rule-correction-method.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)

## Open questions

1. Needs agreement from `pt-product-ontology` on the receiving side's `consumes` entry: the Product Team's tool design for catalog error correction does not yet consume the event.
