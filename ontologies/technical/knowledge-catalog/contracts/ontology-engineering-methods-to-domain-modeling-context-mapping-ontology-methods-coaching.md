---
id: tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching
status: accepted
steward: tech:role/ontology-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/ontology-engineering-methods
  to: pt:subdomain/domain-modeling-context-mapping
  carries: "ontology methods, coaching"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/ontology-engineering-methods, pt:subdomain/domain-modeling-context-mapping]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, tech:catalog/capability/domain-modeling-and-context-mapping-method, tech:catalog/contract/domain-modeling-and-context-mapping-method, tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies, pt:catalog/contract/strategic-domain-modeling, tech:catalog/capability/knowledge-graph-and-catalog-method, tech:catalog/contract/knowledge-graph-and-catalog-method, tech:catalog/capability/ontology-method-coaching, "ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-126, confirmed in BOARD-ANSWERS.md)", pt:catalog/contract/glossary-drafting, pt:catalog/contract/knowledge-graph-authoring, pt:catalog/contract/ontology-bundle-setup, pt:catalog/contract/model-decision-record, "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-045)"]
---

# Ontology engineering methods to Domain modeling & context mapping, ontology methods and coaching: cross-domain contract

Promises every Product Team the Technical Team's ontology methods, and coaching in using them, made available once and taken up by the team for its own ontology; and promises that nothing on this link models a team's domain, approves or changes a team's maps, or requires a team to adopt a method.

## Context-map link realized

- Technical Team context map, section 4, Product Teams: "Ontology engineering methods | ontology methods, coaching | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Technical Team: "Domain modeling & context mapping | ontology methods, coaching | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word what crosses identically and agree on its direction. The Technical map names no Product Team subdomain; the receiving subdomain is taken from the Product Team map.

## Owner

Ontology engineering methods (Technical Team, Knowledge Engineering) owns the meaning of the methods. Domain modeling & context mapping (Product Team, Product Ontology) is its customer: it models the product's domains and keeps its own maps. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability written so far: `tech:capability/domain-modeling-and-context-mapping-method`. The row also carries the coaching (`tech:capability/ontology-method-coaching`), the knowledge graph and catalog method (`tech:capability/knowledge-graph-and-catalog-method`) and the method for reverse engineering an existing product (`tech:capability/reverse-engineer-existing-product`, "through the existing ontology-methods link", Technical domain map, Decisions from review), whose capability contracts are written by other runs or not yet. The receiving Product Team capabilities written are Strategic domain modeling, Glossary drafting, Knowledge graph authoring, Ontology bundle setup (layout conventions, pt3-045) and Model decision record (DDR practice, pt3-045); Strategic domain modeling (`pt:capability/strategic-domain-modeling`) names "Ontology methods and coaching" as an input whose standing as a condition is open.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The domain modeling and context mapping method | How to model a product's domains, decompose them into subdomains and map the contexts between them | no | Once the Ontology methodologist has set it (capability contract, precondition 1) |
| The knowledge graph and catalog method | How agreed meaning moves from a domain model into the knowledge graph and the catalog, with its version | no | Once the Ontology methodologist has approved the version (`tech:catalog/contract/knowledge-graph-and-catalog-method`, precondition 1 and guarantee 1) |
| The reverse engineering method and tooling | How to turn an existing product's code, decision records, stories and business-rule documents into ontology drafts the team reviews and agrees, and the tooling the team runs to do it | no | *Proposed:* Once the Ontology methodologist has approved the version (`tech:catalog/contract/reverse-engineer-existing-product`, precondition 1) |
| That a method was revised or withdrawn | The method events emitted when a version is set or approved: `tech:event/domain-modeling-and-context-mapping-method/ontology-method-set`, `tech:event/knowledge-graph-and-catalog-method/method-version-approved`, `tech:event/reverse-engineer-existing-product/method-version-approved`. A withdrawal is a version that withdraws the method. The notice binds no team (second confirmation cycle, 10 December 2026, Q-126; Knowledge Engineering 1) | no | When the version is set or approved |
| Coaching in using the methods | Help for the team to apply an approved method to its own ontology, the team's people doing the work (`tech:catalog/contract/ontology-method-coaching`) | no | When the team asks. *Proposed:* Open: how a request is taken in (Technical journey map, *Coaching a Product Team on its ontology*, stage 1, gap) |

## Required

For the methods, nothing. The link is "Out to the team" in the Technical map and "Into the Product Team" in the Product Team map. A team needs no request to take up a method. No part of a team's ontology crosses back on this link.

*Proposed:* For coaching, a **coaching request** (*Proposed* name, added by the coaching run): which method, and on what problem in the team's ontology, from the team (Domain modeler, `pt:role/domain-modeler`, or Catalog steward, `pt:role/catalog-steward`). It holds no personal data. What the coach sees of the team's ontology is what the team chooses to show; whether method lessons may carry any of it back is open (open question 4).

## Permitted interactions

Kind of interface: an **open host service** ("Knowledge Engineering → Product Teams | Open host service | Methods, templates and coaching. Each team stays accountable for its own ontology", Technical context map, section 2). It is never an approval gate (context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Ontology engineering methods | Make set methods available; coach a team that asks | Model a team's domain; approve, change or reject a team's domain map or context map; require a team to adopt a method; *Proposed:* offer a draft as a method |
| Domain modeling & context mapping | Take up the methods, or not; model its own domains and agree its own maps | Treat a method as a binding standard: only a standard approved in Standards binds (Technical context map, design principle 2) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Ontology methods and coaching | Product Team | The row's own wording, defined there |
| *Proposed.* Domain modeling and context mapping method | none | Proposed in this run's notes for the Technical glossary |
| Product ontology | Technical Team | |
| *Proposed.* Method revision | Technical Team | Proposed term in the glossary |
| *Proposed.* Coaching request | Technical Team | Proposed term in the glossary |
| *Proposed.* Ontology draft | Technical Team | Proposed term in the glossary (from the reverse engineering method) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A team relies on a drafted method that the methodologist has not set | `tech.not-ready.ontology-method-not-set` | Uses the method set; waits for the revision |
| *Proposed.* A team asks for the method and none has been set | `tech.not-found.ontology-method-not-found` | Models with its own practice and the guidelines |
| The Technical Team is asked through this link to model a team's domain, approve or change its maps, or require a method | `tech.declined.outside-domain-modeling-method` | Models and agrees its maps itself; Standards for anything binding |
| *Proposed.* The knowledge graph and catalog method is asked for and no version has been approved | `tech.not-ready.graph-and-catalog-method-not-approved` | Waits for, or asks for, an approved version |
| *Proposed.* The reverse engineering method or tooling is asked for and no version has been approved | `tech.not-ready.reverse-engineering-method-not-approved` | Waits for, or asks for, an approved version |
| Coaching is asked on a method that has no approved version | `tech.not-ready.ontology-method-not-offered` | Waits, or asks for coaching on an approved method |
| The coach is asked to decide, approve, change or build the team's ontology, or to require something of the team | `tech.declined.outside-ontology-method-coaching` | Decides in its own decision rights and catalog stewardship |
| *Proposed.* A coaching request is to be taken in and no intake is defined | `tech.undecided.coaching-request-intake-not-defined` | Raises the open question; may still ask the Ontology methodologist directly |
| *Proposed.* Method lessons are to carry the team's ontology content back to the Technical Team | `tech.undecided.coaching-lessons-content-not-agreed` | Keeps its content; raises the open question |

## Links

- Capability contracts on each side: [`domain-modeling-and-context-mapping-method.md`](domain-modeling-and-context-mapping-method.md); Product Team: [`strategic-domain-modeling.md`](../../../product-team/knowledge-catalog/contracts/strategic-domain-modeling.md), [`glossary-drafting.md`](../../../product-team/knowledge-catalog/contracts/glossary-drafting.md), [`knowledge-graph-authoring.md`](../../../product-team/knowledge-catalog/contracts/knowledge-graph-authoring.md), [`ontology-bundle-setup.md`](../../../product-team/knowledge-catalog/contracts/ontology-bundle-setup.md), [`model-decision-record.md`](../../../product-team/knowledge-catalog/contracts/model-decision-record.md).
- Specifications: [`../specifications/domain-modeling-and-context-mapping-method.feature`](../specifications/domain-modeling-and-context-mapping-method.feature)
- Added by the run for coaching, the knowledge graph and catalog method and reverse engineering: capability contracts [`knowledge-graph-and-catalog-method.md`](knowledge-graph-and-catalog-method.md), [`ontology-method-coaching.md`](ontology-method-coaching.md), [`reverse-engineer-existing-product.md`](reverse-engineer-existing-product.md); specifications [`../specifications/knowledge-graph-and-catalog-method.feature`](../specifications/knowledge-graph-and-catalog-method.feature), [`../specifications/ontology-method-coaching.feature`](../specifications/ontology-method-coaching.feature), [`../specifications/reverse-engineer-existing-product.feature`](../specifications/reverse-engineer-existing-product.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical domain map, Knowledge Engineering; Decisions from review, "Is there a method for building an ontology from a product that already exists".

## Open questions

1. How a team is told that a method was revised or retired: settled 10 December 2026 (open-register-2 `confirm-apply/ROUND-3-OUTCOME.md` Q-126, confirmed by The Board): from the method events on this row (Exposed), binding no team; the Product Team side already consumes all three events (ROUND-3-OUTCOME, Q-126). `tech.undecided.ontology-method-change-notice-not-defined` is no longer cited and retires with no replacement. The gap at stage 8 of `tech:journey/ontology-method-development` is cleared by the third open register (tech3-024): a stage note and `uses` of the two method capabilities whose events are on this row; the Technical steward applies it in the graph. The correction method's notice travels on its own row, not this one (tech3-036).
2. This contract was written by the run for `tech:capability/domain-modeling-and-context-mapping-method` and extended by the run for coaching, the knowledge graph and catalog method and reverse engineering (exposed rows, coaching request, error rows). The two runs' codes for "no approved method" differ (`tech.not-ready.ontology-method-not-set`, `tech.not-found.ontology-method-not-found`, `tech.not-ready.graph-and-catalog-method-not-approved`, `tech.not-ready.reverse-engineering-method-not-approved`); whether one code should serve every method is left to the error vocabulary's review.
3. Needs agreement from `pt-product-ontology`: the Product Team side is stated only as its context map states it.
4. **What comes back with coaching.** The row runs one way, but the coaching journey's outcome is that "the lessons are recorded for method improvement" (*Coaching a Product Team on its ontology*). What of a team's ontology may be in those lessons, and on whose consent, is not recorded.
5. **Receiving subdomains.** The graph relates the knowledge graph and catalog method to Catalog stewardship & change control, and the reverse engineering method to Knowledge acquisition & practitioner research; this row reaches only Domain modeling & context mapping. Needs agreement from `pt-product-ontology`. *Settled in part:* the layout conventions reach Ontology bundle setup in Catalog stewardship & change control on this row (pt3-045 oq 5), inside one domain.
