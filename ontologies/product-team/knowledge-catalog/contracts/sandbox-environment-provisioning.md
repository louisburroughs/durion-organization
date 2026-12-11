---
id: pt:catalog/contract/sandbox-environment-provisioning
status: draft
steward: TBD
version: 0.1.0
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
---

# Sandbox environment provisioning: capability contract

Promises the team's members that a sandbox they ask for within the limits is created from the template as a non-production environment of the team's own, that it is never used to run the product for customers, and that it is removed on request. Written for `pt:journey/feature-delivery`, stage 5, with the request and removal from `pt:journey/sandbox-lifecycle`. Sits in **SRE** (`pt:subdomain/sre`). Draft of a candidate capability; roles are candidates and "sandbox template" and "sandbox limits" are *Proposed* names.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The sandbox request | That a member needs a non-production environment, and for what | Product engineering (row "fixes, sandbox environments"); Product engineer, Innovation liaison | no | always |
| The sandbox template | How a sandbox is created, as code | Site reliability engineer, with the Delivery engineer's infrastructure templates (graph roles) | no | always |
| The sandbox limits | What a sandbox may be. Open: what they hold (open question 3) | Site reliability engineer (graph mode reason) | no | always |
| Data for the sandbox | Synthetic or masked data used in development and testing (Product Development 15) | SRE | yes (false only after Privacy & data protection records the data set as synthetic or fully de-identified, repeated when the source changes; masked data stays true unless that review says it is de-identified; open register, pt-014) | when the sandbox needs data |
| An exception for other data | That Security policy & risk allows other data in a sandbox | Security policy & risk, Business Support (Product Development 15; needs agreement from `bss-data-management-security`) | no | when other data is to be used |
| The removal request | That a sandbox is no longer needed | Member using it | no | to remove |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The provided sandbox | A non-production environment, created from the template, available for development and testing | Product engineering (row "fixes, sandbox environments") | no |
| The removal of a sandbox | That the sandbox no longer exists | Product engineering | no |

## Preconditions

1. A sandbox template exists (scenario "A member who needs a non-production environment is given a sandbox from the template"; graph mode reason).
2. The request is within the sandbox limits (scenarios "A member who needs a non-production environment is given a sandbox from the template", "A request outside the sandbox limits is not met").
3. Data placed in a sandbox is synthetic or masked; any other data has an exception from Security policy & risk (scenarios "A sandbox receives only synthetic or masked data" and "Other data enters a sandbox only with an exception"; Product Development 15).

## Guarantees

1. A request within the limits is met with a sandbox created from the template, available for development and testing (scenario "A member who needs a non-production environment is given a sandbox from the template").
2. A request outside the limits creates no sandbox (scenario "A request outside the sandbox limits is not met").
3. A sandbox is a non-production environment and is never used to run the product for customers; that is done in production, through DevOps (scenario "A sandbox is never used to run the product for customers"; policy point 3; domain map, DevOps).
4. The team's sandboxes are its own, provided in SRE, and not the Technical Team's tools-development sandboxes (scenario "The team's sandboxes are its own"; policy points 1 and 2).
5. A sandbox is removed on request (scenario "A sandbox is removed on request").
6. No customer or production personal data, and no usability session material, is placed in a sandbox without an exception from Security policy & risk (scenarios "A sandbox receives only synthetic or masked data" and "Other data enters a sandbox only with an exception"; Product Development 15).
7. A Technical Team validation run (Generalization & validation) may use one of the team's sandboxes when the team chooses to host it: the item comes in and the outcome goes back, on the two-way row between Generalization & validation and SRE. It is the team's own choice, with no gate on either side; the sandbox stays the team's, and guarantees 3, 4 and 6 still apply to it (scenario "A Technical Team validation run may use a team sandbox when the team chooses to host it"; third open register, pt3-034 option B and tech3-034, 10 December 2026; Q-126). *Draft.*

It promises nothing about retiring sandboxes nobody asks to remove (open question 2).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A sandbox is asked for and no template exists | `pt.not-ready.sandbox-template-not-defined` | No sandbox is created | Have the Site reliability engineer publish a template |
| The request is outside the sandbox limits | `pt.declined.sandbox-request-outside-limits` | No sandbox is created (guarantee 2) | Change the request, or raise the limits with the Site reliability engineer |
| A sandbox is looked for, or its removal asked, and it does not exist | `pt.not-found.sandbox-not-found` | Nothing changes | Check which sandbox is meant |
| A sandbox would be used to run the product for customers | `pt.not-permitted.sandbox-used-as-production` | It is not so used (guarantee 3) | Deploy through DevOps (Release deployment) |
| Data that is not synthetic or masked is to enter a sandbox with no exception | `pt.not-permitted.production-data-in-development-store` | It is not placed there (guarantee 6) | Use synthetic or masked data, or ask Security policy & risk for an exception |
| A sandbox nobody asks to remove is to be retired, or its cost is to be settled | `pt.undecided.sandbox-retirement-and-cost` | The sandbox stays; nothing is removed on an assumption | Stop and raise the open question (open question 2) |
| Someone outside the team, other than a Technical Team validation run the team chooses to host (guarantee 7), asks to use the team's sandbox | `pt.undecided.sandbox-use-outside-the-team` (narrowed, third open register pt3-034) | No access is given on an assumption | Stop and raise the open question (open question 4) |
| The cloud or technology provider the sandbox runs on is unavailable | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` (existing) | No sandbox is created or removed | Try again |

## Rules enforced

- `pt:catalog/policy/team-keeps-its-own-product-development-sandboxes`: guarantees 3 and 4.
- `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 2: guarantee 4.
- Preconditions 1 and 2 and guarantees 1, 2 and 5 rest on the graph's candidate mode and its reason, not on a catalog rule.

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

1. Settled on 7 December 2026 (Product Development 15): synthetic or masked data only; anything else needs an exception in Security policy & risk. Needs agreement from `bss-data-management-security`; no context-map row yet carries the exception from Security policy & risk to SRE. What counts as masked enough is not recorded.
2. Retiring sandboxes nobody asks to remove, and their cost (journey-map gap, stage 4).
3. What the sandbox template and limits hold, and how a change to them is agreed.
4. Whether anyone outside the team may use its sandbox. Settled in part (third open register, pt3-034 option B, 10 December 2026): a Technical Team validation run may, at the team's own choice (guarantee 7). Still open for anyone else.
5. The external-party row for cloud and technology providers lands in DevOps, not SRE.
6. No Product Team capability keeps a sandbox apart from production.
