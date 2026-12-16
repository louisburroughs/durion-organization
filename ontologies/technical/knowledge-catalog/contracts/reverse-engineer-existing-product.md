---
id: tech:catalog/contract/reverse-engineer-existing-product
status: accepted
steward: tech:role/ontology-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/reverse-engineer-existing-product
graph_nodes: [tech:capability/reverse-engineer-existing-product]
sources:
  - tech:catalog/capability/reverse-engineer-existing-product
  - tech:catalog/specification/reverse-engineer-existing-product
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/08-how-to-build.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 17)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-126, confirmed in BOARD-ANSWERS.md)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-69, tech3-052)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (C-05)
---

# Reverse engineer existing product: capability contract

Promises a Product Team that builds the ontology of a product it already runs an approved method and tooling that turn the product's code, decision records, stories and business-rule documents into ontology drafts, each naming where it came from, which the team reviews and agrees; and promises that the tooling approves no meaning and changes nothing in the product's ontology or code. "Ontology draft" and "method revision" are *Proposed* names.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A drafted method revision | A proposed change to the method or tooling, with what it changes | An AI agent, drafting for the Ontology methodologist (`tech:role/ontology-methodologist`) | no | for a revision |
| The Ontology methodologist's approval or decline | Whether the revision stands | Ontology methodologist | no | for a revision |
| The existing product artifacts | The product's code, decision records (ADRs and others), stories and business-rule documents, as the team names them for a stage | Product engineering, Product Team (graph: "Source of the existing code, decision records, stories and business-rule documents"); stay with the team | They may hold personal data; it is masked before they are used (C-05), they are read only inside the Product Team's own environment and no value is copied (precondition 3, guarantee 8) | always for drafting |
| The masking statement | "Personal data masked: yes", with the masking method and its version, the date, the confirming role and the masking record id | SRE, Product Team, from the hand-over of product material (`pt:operation/sandbox-environment-provisioning/hand-over-product-material`, Proposal; fifth open register, bss5-041, pt5-059, X16, 11 December 2026, draft) | no (kinds of fact only) | always for drafting |
| The stage being drafted | Which part of the ontology the drafts are for: domain map, context map, capabilities and specifications, or rules, decision records and state models | Domain modeler (`pt:role/domain-modeler`), Product Team | no | always for drafting |
| The team's review | For each draft: accepted into the team's working drafts, or declined | Domain modeler, Product Team | no | for each draft |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved method and tooling | The method and tooling the team runs, with its version | Domain modeling & context mapping, Product Team (cross-domain contract for "ontology methods, coaching") | no |
| Ontology drafts | Draft maps, capabilities, specifications, rules, decision records or state models, each naming the artifact it was recovered from, all status draft | Domain modeler, Product Team; held in the team's own ontology | no |
| Links to architecture decisions | For each technical choice found, a link to its ADR, kept apart from catalog drafts | Domain modeler and Product engineer (`pt:role/product-engineer`), Product Team | no |

## Preconditions

1. For a team to run the tooling: an approved version of the method and tooling exists (scenario "A drafted method revision is not used until it is approved"; graph mode reason).
2. For drafting: the team names the artifacts and the stage, and the artifacts can be read (scenario "Drafts from an existing product are proposals for the team to review", Given).
3. For drafting: any personal data in the artifacts has been masked before they are used for reverse engineering, and the tooling reads them only inside the Product Team's own environment. Masking is a rule of Business Support's privacy policy (C-05, The Board, fourth open register, 11 December 2026, draft); reading only inside the team's environment is P-69 A (third open register, 10 December 2026, policy content, draft), which stands as well. Who masks and how it is recorded is settled (fifth open register, bss5-041, pt5-059 and X16, 11 December 2026, draft): the Product Team masks inside its own environment, in the one hand-over operation `pt:operation/sandbox-environment-provisioning/hand-over-product-material` (Proposal), which states the masking (input "The masking statement"); this precondition holds when that statement says yes. The masking method (bss5-063) and which role masks (bss5-073) are still open (open question 2). Scenarios "Artifacts are used only once their personal data is masked" and "The tooling reads no artifact outside the Product Team's environment".

## Guarantees

1. Only an approved version of the method and tooling is offered or run; a drafted revision is never used as the method (scenario "A drafted method revision is not used until it is approved").
2. Every draft is a proposal with status draft: it enters the team's working drafts only when the Domain modeler accepts it, and is approved meaning only once the team has agreed it and its steward has approved it (scenarios "Drafts from an existing product are proposals ..." and "A declined draft does not enter the team's drafts"; Technical domain map, Decisions from review, "drafts that the Product Team reviews and agrees"; guidelines rules 2, 5 and 6).
3. *Proposed:* Every draft names the artifact it was recovered from, and a recovered rule is shown as a proposal, not as a rule the product must keep because it runs it (scenario "Each draft names the artifact it was recovered from"; guidelines rules 6 and 11).
4. A technical choice is drafted as a link to its ADR, never as a catalog rule; a business decision the ADR implements is drafted separately (scenario "A technical choice found in the artifacts stays an architecture decision"; guidelines rule 10; guide 8, step 16).
5. The tooling changes nothing in the product's ontology or code, and the Technical Team runs nothing in production (scenario "A declined draft ...", last Then; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`, points 1 and 2; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1).
6. Only at the Product Team's request does the Technical Team produce drafts from a running product's code and stories; they are labelled proposals the team reviews, screen and endpoint stories are treated as evidence, and every conflict between a story and the code is listed as a gap for the steward (scenario "At the team's request, the Technical Team drafts from code and stories"; decided 7 December 2026, Product Ontology 17).
7. The same holds for a running product's decision records and business-rule documents: only at the team's request, as labelled proposals the team reviews; the documents are treated as evidence, and every conflict between a document and the code is listed as a gap for the steward (scenario "At the team's request, the Technical Team drafts from decision records and business-rule documents"; second confirmation cycle, 10 December 2026, Q-126).
8. Drafts hold structure and wording, never values: no value from an artifact is copied into a draft, and anything that still looks like personal data after masking is listed to the team as "found, not copied" (scenario "Drafts carry structure and wording, never values from the artifacts"; P-69 A, third open register, 10 December 2026, policy content, draft; C-05, fourth open register, 11 December 2026). Masking (precondition 3) does not replace this guarantee.
9. Each labelled draft proposal states that personal data was masked, in these words: "Drawn from artifacts recorded as masked (masking record `<id>`); no value copied; items that still looked like personal data are listed as found, not copied." The masking record id is the one in the masking statement (precondition 3). The receiving Product Team does not accept a draft without it (fifth open register, pt5-060 A, 11 December 2026, draft; the Product Team's refusal code for a draft without it is a Proposal of pt5-060, defined on the Product Team's side, and is not cited here). Scenario "Each draft states that it was drawn from masked artifacts".

Not promised, because nothing recorded supports it: that drafts are complete or correct; that a recovered rule matches the running product (checking that uses Ontology quality & validation tooling); any marking of currency, which the team makes in Existing knowledge inventory.

## Error behaviour

Codes marked (existing) are in the Technical Team's `contracts/errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The method or tooling is asked for, or run, and no version has been approved | `tech.not-ready.reverse-engineering-method-not-approved` | Nothing is drafted with an unapproved version (guarantee 1) | Waits for, or asks the Ontology methodologist for, an approved version |
| *Proposed.* A revision to approve or decline is not found | `tech.not-found.reverse-engineering-revision-not-found` | Nothing changes | Names the revision |
| The Ontology methodologist declines a revision | `tech.declined.reverse-engineering-revision-not-accepted` | The last approved version stays in use | Redrafts or drops the revision |
| The artifacts named are not found | `tech.not-found.product-artifacts-not-found` | Nothing is drafted | Names the artifacts |
| The artifacts cannot be read | `tech.provider-unavailable.product-artifacts-not-readable` | Nothing is drafted on a guess; no stage is shown as drafted | Restores access and runs again |
| *Proposed.* A draft to accept or decline is not found | `tech.not-found.ontology-drafts-not-found` | Nothing changes | Names the drafts |
| The Domain modeler declines a draft | `tech.declined.ontology-drafts-not-accepted` | The draft does not enter the team's working drafts (guarantee 2) | Drafts by hand, or runs again with other artifacts |
| The tooling is asked to approve meaning, put a draft in the catalog as accepted, change the product's ontology or code, or mark an artifact's currency | `tech.declined.outside-reverse-engineer-existing-product` | Nothing is approved, changed or marked (guarantees 2 and 5) | The team decides in Existing knowledge inventory, Meaning approval and its own change control |
| The tooling is asked to read artifacts outside the Product Team's own environment, or to copy a value from an artifact into a draft | `tech.declined.outside-reverse-engineer-existing-product` (meaning widened, third open register, P-69) | Nothing is read or copied (precondition 3, guarantee 8) | Runs the tooling inside the team's environment; drafts from structure and wording |
| Artifacts are named for drafting and their personal data is not recorded as masked (no masking statement, or it does not say yes) | `tech.not-ready.product-artifacts-not-masked` (new, fourth open register, C-05) | Nothing is drafted from them (precondition 3) | The Product Team masks the personal data under Business Support's privacy policy, then runs again |
| The Technical Team is to read a product's artifacts without the Product Team's request | `tech.declined.outside-reverse-engineer-existing-product` | Nothing of the product's artifacts is read by the Technical Team (guarantees 6 and 7) | The team asks, or runs the tooling itself with coaching |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies` (points 1 and 2): guarantees 2 and 5, and `tech.declined.outside-reverse-engineer-existing-product`.
- `tech:catalog/policy/tools-development-sandboxes-are-non-production` (point 1): guarantee 5.
- Guidelines rules 2, 5, 6 and 10 (Established) and 11 (Proposed), no catalog entry: guarantees 1 to 4.

## Related capabilities

Edges to other capabilities of `pt:journey/existing-product-ontology-build` only. Report only; proposed. All are same-stage uses with no order given; the drafts feed the team's own capability, which decides.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/reverse-engineer-existing-product` | parallel_with | `pt:capability/existing-knowledge-inventory` | Both at stage 5, "Inventory of existing artifacts" |
| `tech:capability/reverse-engineer-existing-product` | parallel_with | `pt:capability/strategic-domain-modeling` | Both at stage 7, "Drawing of the domain map" |
| `tech:capability/reverse-engineer-existing-product` | parallel_with | `pt:capability/bounded-context-mapping` | Both at stage 8, "Drawing of the context map" |
| `tech:capability/reverse-engineer-existing-product` | parallel_with | `pt:capability/capability-and-specification-writing` | Both at stage 12, "Organization of capabilities and writing of specifications" |
| `tech:capability/reverse-engineer-existing-product` | parallel_with | `pt:capability/rule-classification-and-state-modeling` | Both at stage 13, "Classification of rules, decision records and state models" |

## Links

- Capability entry: [`../capabilities/reverse-engineer-existing-product.md`](../capabilities/reverse-engineer-existing-product.md)
- Specification: [`../specifications/reverse-engineer-existing-product.feature`](../specifications/reverse-engineer-existing-product.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md); [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, Decisions from review "Is there a method for building an ontology from a product that already exists ...?"
- Cross-domain contracts it relies on: [`ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching`](ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching.md) (draft).

## Open questions

1. Who reads the artifacts: settled for code and stories (Product Ontology 17; guarantee 6) and, on 10 December 2026, for decision records and business-rule documents (open-register-2 `confirm-apply/ROUND-3-OUTCOME.md` Q-126, confirmed by The Board; guarantee 7). `tech.undecided.reverse-engineering-run-by-technical-team-not-agreed` is no longer cited and retires with no replacement (entry, open question 1).
2. Personal data in the artifacts (entry, open question 2): set on 10 December 2026 as policy content, draft (third open register, P-69 A, The Board; precondition 3 and guarantee 8). `tech.undecided.artifact-personal-data-handling-not-defined` is no longer cited here. On 11 December 2026 The Board added masking before use (C-05, fourth open register): a rule of Business Support's privacy policy, written there by `bss-data-management-security`; this contract cites it and does not restate it as its own rule (tech4-064). P-69 stands as well. Who masks and how the masking is recorded was settled on 11 December 2026 (fifth open register, bss5-041, pt5-059, X16): the Product Team, in its one hand-over operation, with a masking statement (precondition 3); each draft states it (guarantee 9, pt5-060). Still open: the masking method (no law names one; bss5-063, a policy item for Data Management & Security); which role masks (bss5-073); the evidence note for tech4-090 waits on a licence check (E-01); US state law is parked (E-02), so the rule rests on US federal law and Canada federal law only, and other state and provincial law is not checked.
3. Receiving subdomains beyond Domain modeling & context mapping (entry, open question 3).
4. Where a recovered rule's decision is drafted (entry, open question 4).
5. Currency of drafts made before stage 6 (entry, open question 5).
