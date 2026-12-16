---
id: pt:catalog/contract/sandbox-environment-provisioning
status: accepted
steward: pt:role/site-reliability-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/sandbox-environment-provisioning
graph_nodes: [pt:capability/sandbox-environment-provisioning]
sources:
  - pt:catalog/capability/sandbox-environment-provisioning
  - pt:catalog/specification/sandbox-environment-provisioning
  - pt:catalog/policy/team-keeps-its-own-product-development-sandboxes
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 15)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-014)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (C-05, P-21)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-059, bss5-041)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-14, R-06)
---

# Sandbox environment provisioning: capability contract

Promises the team's members that a sandbox they ask for within the limits is created from the template as a non-production environment of the team's own, that it is never used to run the product for customers, and that it is removed on request. Written for `pt:journey/feature-delivery`, stage 5, with the request and removal from `pt:journey/sandbox-lifecycle`. Sits in **SRE** (`pt:subdomain/sre`). Roles are accepted (approval round 4a); "sandbox template" and "sandbox limits" are *Proposed* names.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The sandbox request | That a member needs a non-production environment, and for what | Product engineering (row "fixes, sandbox environments"); Product engineer, Innovation liaison | no | always |
| *Proposed.* The sandbox template | How a sandbox is created, as code | Site reliability engineer, with the Delivery engineer's infrastructure templates (graph roles) | no | always |
| *Proposed.* The sandbox limits | What a sandbox may be. Open: what they hold (open question 3) | Site reliability engineer (graph mode reason) | no | always |
| Data for the sandbox | Synthetic or masked data used in development and testing (Product Development 15) | SRE | yes (false only after Privacy & data protection records the data set as synthetic or fully de-identified, repeated when the source changes; masked data stays true unless that review says it is de-identified; open register, pt-014) | when the sandbox needs data |
| An exception for other data | That Security policy & risk allows other data in a sandbox | Security policy & risk, Business Support (Product Development 15; needs agreement from `bss-data-management-security`) | no | when other data is to be used |
| The removal request | That a sandbox is no longer needed | Member using it | no | to remove |
| Product material to hand over | Code, configuration and schema to go to a Technical Team sandbox or for reverse engineering, picked by the Product engineer (fifth open register, pt5-059) | Product engineering; Product engineer | yes, until masked | to hand over |
| The approved masking method and its version | How personal data is removed: personal fields emptied or replaced with synthetic values of the same shape, free text cleared, nothing reversible leaves the team's environment; approved, with its versions, by the Privacy officer (P-14, The Board, 11 December 2026) | Privacy & data protection, Business Support | no | to hand over |
| Which fields are personal | Data classification (R-06: the Data steward contributes) | Data governance & stewardship, Business Support | no | to hand over |
| The owning team's agreement | That the team agrees to the hand-over (P-21) | The team | no | to hand over |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The provided sandbox | A non-production environment, *Proposed:* created from the template, available for development and testing | Product engineering (row "fixes, sandbox environments") | no |
| The removal of a sandbox | That the sandbox no longer exists | Product engineering | no |
| Masked product material, with its masking statement | The material, and a statement: "personal data masked: yes", the method and its version, the date, the confirming role and the masking record id, with no personal data (bss5-041) | Tools-development sandboxes or Ontology engineering methods, Technical Team (rows "SRE \| Masked product material for a sandbox ..." and "SRE \| Masked product material for reverse engineering ..."; C-05, P-21, P-69, pt5-059) | *Proposed:* no (masked by P-14's method; Privacy & data protection to confirm) |
| A hand-over record | What kind of material, to whom or for what use, the masking record and the masking method version used (privacy requirements point 15, `bss:catalog/policy/privacy-requirements-published-once-for-every-team`; P-14), the P-21 checks, the owning team's agreement, the date and the role; no content | SRE | no |

## Preconditions

1. *Proposed.* A sandbox template exists (scenario "A member who needs a non-production environment is given a sandbox from the template"; graph mode reason).
2. *Proposed.* The request is within the sandbox limits (scenarios "A member who needs a non-production environment is given a sandbox from the template", "A request outside the sandbox limits is not met").
3. Data placed in a sandbox is synthetic or masked; any other data has an exception from Security policy & risk (scenarios "A sandbox receives only synthetic or masked data" and "Other data enters a sandbox only with an exception"; Product Development 15).
4. Before product material is handed over: it is code, configuration and schema only, with no database copy, backup or log from a running environment and every secret, key and production address removed, and the owning team has agreed (P-21, fourth open register); an approved version of the masking method exists (P-14) (scenario "Product material is masked inside the team's environment before it is handed over").

## Guarantees

1. *Proposed.* A request within the limits is met with a sandbox created from the template, available for development and testing (scenario "A member who needs a non-production environment is given a sandbox from the template").
2. *Proposed.* A request outside the limits creates no sandbox (scenario "A request outside the sandbox limits is not met").
3. A sandbox is a non-production environment and is never used to run the product for customers; that is done in production, through DevOps (scenario "A sandbox is never used to run the product for customers"; policy point 3; domain map, DevOps).
4. The team's sandboxes are its own, provided in SRE, and not the Technical Team's tools-development sandboxes (scenario "The team's sandboxes are its own"; policy points 1 and 2).
5. A sandbox is removed on request (scenario "A sandbox is removed on request").
6. No customer or production personal data, and no usability session material, is placed in a sandbox without an exception from Security policy & risk (scenarios "A sandbox receives only synthetic or masked data" and "Other data enters a sandbox only with an exception"; Product Development 15).
7. A Technical Team validation run (Generalization & validation) may use one of the team's sandboxes when the team chooses to host it: the item comes in and the outcome goes back, on the two-way row between Generalization & validation and SRE. It is the team's own choice, with no gate on either side; the sandbox stays the team's, and guarantees 3, 4 and 6 still apply to it (scenario "A Technical Team validation run may use a team sandbox when the team chooses to host it"; third open register, pt3-034 option B and tech3-034, 10 December 2026; Q-126).

8. Product material leaves the team only through *Proposed:* `hand-over-product-material` (*Proposed* name), one operation that masks, states and hands over: the personal data is masked inside the team's environment by the approved method version, the masking statement goes with the material, and nothing unmasked is handed over. The Site reliability engineer is accountable and does the masking; the Product engineer contributes. No Technical or Business Support capability masks (scenario "Product material is masked inside the team's environment before it is handed over"; fifth open register, pt5-059, bss5-041, X16; R-06 and P-14, The Board, 11 December 2026).

It promises nothing about retiring sandboxes nobody asks to remove (open question 2).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A sandbox is asked for and no template exists | `pt.not-ready.sandbox-template-not-defined` | No sandbox is created | Have the Site reliability engineer publish a template |
| *Proposed.* The request is outside the sandbox limits | `pt.declined.sandbox-request-outside-limits` | No sandbox is created (guarantee 2) | Change the request, or raise the limits with the Site reliability engineer |
| *Proposed.* A sandbox is looked for, or its removal asked, and it does not exist | `pt.not-found.sandbox-not-found` | Nothing changes | Check which sandbox is meant |
| A sandbox would be used to run the product for customers | `pt.not-permitted.sandbox-used-as-production` | It is not so used (guarantee 3) | Deploy through DevOps (Release deployment) |
| Data that is not synthetic or masked is to enter a sandbox with no exception | `pt.not-permitted.production-data-in-development-store` | It is not placed there (guarantee 6) | Use synthetic or masked data, or ask Security policy & risk for an exception |
| *Proposed.* A sandbox nobody asks to remove is to be retired, or its cost is to be settled | `pt.undecided.sandbox-retirement-and-cost` | The sandbox stays; nothing is removed on an assumption | Stop and raise the open question (open question 2) |
| *Proposed.* Someone outside the team, other than a Technical Team validation run the team chooses to host (guarantee 7), asks to use the team's sandbox | `pt.undecided.sandbox-use-outside-the-team` (narrowed, third open register pt3-034) | No access is given on an assumption | Stop and raise the open question (open question 4) |
| *Proposed.* Product material is to be handed over and its personal data is not masked by an approved method version | `pt.not-ready.product-material-not-masked` (*Proposed*, new) | Nothing is handed over (guarantee 8) | Mask it by the approved method version, then hand over |
| *Proposed.* Product material is a database copy, backup or log from a running environment, still holds a secret, key or production address, or lacks the owning team's agreement | `pt.declined.product-material-outside-sandbox-copy-conditions` (*Proposed*, new) | Nothing is handed over | Hand over code, configuration and schema only, cleaned, with the team's agreement (P-21) |
| *Proposed.* The cloud or technology provider the sandbox runs on is unavailable | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` (existing) | No sandbox is created or removed | Try again |

## Rules enforced

- `pt:catalog/policy/team-keeps-its-own-product-development-sandboxes`: guarantees 3 and 4.
- `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 2: guarantee 4.
- Preconditions 1 and 2 and guarantees 1 and 2 rest on the graph's candidate mode and its reason, not on a catalog rule; guarantee 5 on the accepted specification.

## Related capabilities

Edges within `pt:journey/feature-delivery`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/sandbox-environment-provisioning` | precedes | `pt:capability/feature-implementation` | Row "SRE provides the sandboxes where changes are tried first"; `pt:journey/sandbox-lifecycle`, provision (stage 2) before use (stage 3). Mere order: the feature implementation contract does not require a sandbox |
| `pt:capability/sandbox-environment-provisioning` | precedes | `pt:capability/automated-testing` | `pt:journey/sandbox-lifecycle`, stage 2 before stage 3. Mere order |

## Links

- Capability entry: [`../capabilities/sandbox-environment-provisioning.md`](../capabilities/sandbox-environment-provisioning.md)
- Specification: [`../specifications/sandbox-environment-provisioning.feature`](../specifications/sandbox-environment-provisioning.feature)
- Rules: [`../policies/team-keeps-its-own-product-development-sandboxes.md`](../policies/team-keeps-its-own-product-development-sandboxes.md); [`tools-development-sandboxes-are-non-production`](../../../technical/knowledge-catalog/policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, Decisions from review, "Lab environments"
- Cross-domain contracts it relies on: none; the sandboxes pass to Product engineering inside the Product Development domain

## Open questions

1. Settled on 7 December 2026 (Product Development 15): synthetic or masked data only; anything else needs an exception in Security policy & risk. Needs agreement from `bss-data-management-security`; the row "SRE \| Exception for data other than synthetic or masked data in a sandbox" carries the exception. What counts as masked enough is not recorded.
2. Retiring sandboxes nobody asks to remove, and their cost (journey-map gap, stage 4).
3. What the sandbox template and limits hold, and how a change to them is agreed.
4. Whether anyone outside the team may use its sandbox. Settled in part (third open register, pt3-034 option B, 10 December 2026): a Technical Team validation run may, at the team's own choice (guarantee 7). Still open for anyone else.
5. The external-party row for cloud and technology providers lands in DevOps, not SRE.
6. No Product Team capability keeps a sandbox apart from production.
7. **Hand-over of product material** (fifth open register, pt5-059): the operation name and its two error codes are Proposals; the masked output's personal-data flag rests on P-14's method and waits for Privacy & data protection.
