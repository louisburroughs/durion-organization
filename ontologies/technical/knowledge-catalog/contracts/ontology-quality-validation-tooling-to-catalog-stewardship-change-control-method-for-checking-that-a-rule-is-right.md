---
id: tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-method-for-checking-that-a-rule-is-right
status: accepted
steward: tech:role/ontology-quality-toolsmith
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/ontology-quality-validation-tooling
  to: pt:subdomain/catalog-stewardship-change-control
  carries: "The method for checking that a rule is right"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/ontology-quality-validation-tooling, pt:subdomain/catalog-stewardship-change-control]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/product-team/domain-models/domain-map.md, tech:catalog/capability/rule-correctness-review-method, tech:catalog/specification/rule-correctness-review-method, tech:catalog/contract/rule-correctness-review-method, tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies, pt:catalog/contract/rule-correctness-review]
---

# Ontology quality & validation tooling to Catalog stewardship & change control, the method for checking that a rule is right: cross-domain contract

Promises every Product Team the method for checking that an approved rule is right in practice, not only consistent, made available once a person has set it and adopted because it helps; and promises that nothing on this link judges, approves, requires or changes anything in the team's ontology, and that nothing of the team's reviews comes back on it.

## Context-map link realized

- Technical Team context map, section 4, Product Teams: "Ontology quality & validation tooling | The method for checking that a rule is right | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Technical Team: "Catalog stewardship & change control | The method for checking that a rule is right | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word what crosses identically and agree on its direction. The Technical map names no Product Team subdomain; the receiving subdomain is taken from the Product Team map. A second row runs between the same subdomains ("ontology validation tooling"); it is not this contract.

## Owner

Ontology quality & validation tooling (Technical Team, Knowledge Engineering) owns the meaning of the method: what it asks a reviewer to weigh and how it ends. Catalog stewardship & change control (Product Team, Product Ontology) is its customer and owns the review, the judgement, the outcome and any correction (Technical and Product Team domain maps, Decisions from review: "The method is supplied from the Technical Team's Ontology quality & validation tooling. The review itself sits in the Product Team's Catalog stewardship & change control."). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/rule-correctness-review-method`. Product Team side: `pt:capability/rule-correctness-review`.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| A version of the method for checking that a rule is right | *Proposed:* How a catalog steward checks that an approved rule is right in practice, not only consistent, with its version (`tech:catalog/contract/rule-correctness-review-method`, guarantees 1 to 3) | no | Once the Ontology quality toolsmith has set it (that contract, precondition 1); its content is a *Proposed* outline, not agreed |

## Required

Nothing. The link is "Out to the team" in the Technical map and "Into the Product Team" in the Product Team map. A team needs no request to take the method. Nothing of a team's rules, evidence or review outcomes is required on this link (open question 1).

## Permitted interactions

Kind of interface: an **open host service** ("Knowledge Engineering → Product Teams | Open host service | Methods, templates and coaching. Each team stays accountable for its own ontology", Technical context map, section 2). It is never an approval gate (context-map design rules), and it is not a published constraint: only standards approved by the Management Team's Standards subdomain bind a team (Technical domain map, purpose and Decisions from review "Who approves technical standards?").

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Ontology quality & validation tooling | Make set versions of the method available; say what each version asks a reviewer to weigh | Review, judge, confirm or correct a team's rule; hold a team's evidence or outcomes; approve, stop or require a team's review or correction; take a team's case without the team's choice and an agreed route (open question 1) |
| Catalog stewardship & change control | Take the method or not; apply it to its own approved rules; judge, record and act on the outcome in its own change control | Nothing on this link binds the team; whether the method becomes required is a matter for the standards path, not this link |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Rule correctness review | Product Team | In the glossary (draft); what the team does with the method |
| Review outcome (rule correctness review) | Product Team | In the glossary (draft, proposed name); how the method ends |
| Approved catalog | Product Team | In the glossary (draft); the rules the method is applied to |
| Rule correctness review method | Technical Team | In the glossary (draft) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* A team asks for the method and no version has been set | `tech.not-ready.rule-correctness-review-method-not-set` | Waits for, or asks for, a set version (on the Product Team side, `pt.provider-unavailable.rule-correctness-method-unavailable`) |
| The Technical Team is asked through this link to judge, confirm or correct a rule, record an outcome, or require a team to follow the method | `tech.declined.outside-rule-correctness-review-method` | Decides in its own catalog stewardship; a rule found wrong goes to Catalog error correction |
| *Proposed.* A team's case is to come back to the Technical Team through this link | `tech.undecided.correctness-case-sharing-not-defined` | Keeps its case; raises the open question |
| *Proposed.* A team is to be told that the method changed | `tech.undecided.rule-correctness-method-change-notice-not-defined` | Reads the method again; raises the open question |

## Links

- Capability contracts on each side: [`rule-correctness-review-method.md`](rule-correctness-review-method.md); Product Team: [`rule-correctness-review.md`](../../../product-team/knowledge-catalog/contracts/rule-correctness-review.md)
- Specifications: [`../specifications/rule-correctness-review-method.feature`](../specifications/rule-correctness-review-method.feature); Product Team: [`rule-correctness-review.feature`](../../../product-team/knowledge-catalog/specifications/rule-correctness-review.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical and Product Team domain maps, Decisions from review, "Where does the method for checking that an ontology rule is right, not only consistent, come from?"

## Open questions

1. **What comes back.** The row runs one way. Whether a team shares a case of a rule found wrong that the method did not catch is the team's choice (gap, `tech:journey/wrong-rule-lesson-feedback`, stage 2); no route carries it. Needs agreement from `pt-product-ontology`.
2. How a team learns that the method changed: no capability covers notice.
3. Needs agreement from `pt-product-ontology`: the Product Team side is stated only as its context map, domain map and capability contract state it.
