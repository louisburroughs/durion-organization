---
id: pt:catalog/capability/sandbox-environment-provisioning
status: accepted
steward: pt:role/site-reliability-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/sandbox-environment-provisioning]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/domain-map.md
  - pt:catalog/policy/team-keeps-its-own-product-development-sandboxes
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 15)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-059, bss5-041)
---

# Sandbox environment provisioning

Providing the team's non-production sandboxes for development and testing (graph description).

## Where it sits

Subdomain **SRE**, in the Product Team's **Product Development** domain (`pt:subdomain/sre`): "SRE also provides the team's own product-development sandboxes, its non-production environments for development and testing" (domain map). (A subdomain says where the responsibility lives; it does not act.)

The graph relates it to **Product engineering** (same domain): "use of the sandboxes". Context-map row "SRE | Product engineering | fixes, sandbox environments | Incidents become fixes, and SRE provides the sandboxes where changes are tried first".

## Roles

- **Accountable:** Site reliability engineer (`pt:role/site-reliability-engineer`).
- **Contributing:** Delivery engineer (`pt:role/delivery-engineer`): "Pipelines and infrastructure templates shared with production".
- Named on journey stages as users of a sandbox: Product engineer (`pt:role/product-engineer`), in `pt:journey/sandbox-lifecycle`, stage 1; Innovation liaison (`pt:role/innovation-liaison`), in `pt:journey/local-innovation-sharing`, stage 3, and on stage 5 of `pt:journey/feature-delivery`.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **mode** deterministic; **provider** in-house. Reason given: "Sandboxes are created and removed on request from templates as code; a role owns the templates and limits." *Proposed:* this entry calls them "the sandbox template" and "the sandbox limits"; what they hold is not recorded.

## Starts when

A member needs a non-production environment to develop or test the product (trigger of `pt:journey/sandbox-lifecycle`; stage 1, "Request for a sandbox"), including while a feature is built (`pt:journey/feature-delivery`, stage 5) or a local innovation is trialled (`pt:journey/local-innovation-sharing`, stage 3).

## Ends when

- The sandbox is provided from the template and is in use for development and testing (`pt:journey/sandbox-lifecycle`, stages 2 and 3).
- Later, the sandbox is removed on request (stage 4; graph mode reason).

## Exceptions

Settled by the domain map or a recorded decision:

- **Non-production only.** A sandbox is a non-production environment; it is never used to run the product for its customers ([team keeps its own product-development sandboxes](../policies/team-keeps-its-own-product-development-sandboxes.md), point 3).
- **The team's own.** The team's sandboxes are not the Technical Team's tools-development sandboxes (policy, point 1; Technical domain map, Decisions from review, "Lab environments").
- **Within the template and limits.** A sandbox is created only from the template, within the limits (graph mode reason). What the limits are is open.
- **Synthetic or masked data only.** A sandbox receives synthetic or masked data only, and never usability session material; anything else needs an exception in Security policy & risk (decided 7 December 2026, Product Development 15; needs agreement from `bss-data-management-security`).
- **A Technical Team validation run, at the team's choice.** A validation run from Generalization & validation may use one of the team's sandboxes when the team chooses to host it: the item in, the outcome back, with no gate on either side. The sandbox stays the team's and the rules above still apply (third open register, pt3-034 option B and tech3-034, 10 December 2026; contract guarantee 7).
- **Product material leaves the team masked, through one hand-over.** Product material going to a Technical Team sandbox or for reverse engineering is handed over here, by one operation (`hand-over-product-material`, *Proposed* name) that masks its personal data inside the team's environment by the method Privacy & data protection approves, states the masking and hands it over; nothing unmasked leaves. The Site reliability engineer is accountable and masks; the Product engineer contributes (fifth open register, pt5-059, bss5-041, X16; R-06 and P-14, The Board, 11 December 2026; contract guarantee 8).

Not settled; each is an open question:

- Retiring sandboxes nobody asks to remove, and their cost (journey-map gap, stage 4).
- Whether anyone else outside the team, beyond a hosted Technical Team validation run, may use a team's sandbox.

## Rules it depends on

- [The team keeps its own product-development sandboxes, provided in SRE, as non-production environments](../policies/team-keeps-its-own-product-development-sandboxes.md) (Product Team, draft).
- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../../../technical/knowledge-catalog/policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 2.
- Business Support's security and privacy policies bind the team; none on sandbox data is stated.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/feature-delivery` | 5, Building of the feature |
| `pt:journey/sandbox-lifecycle` | 1, Request for a sandbox; 2, Provision of the sandbox; 4, Removal of the sandbox |
| `pt:journey/local-innovation-sharing` | 3, Small-scale trial |

The specification and contract are written for `pt:journey/feature-delivery`, drawing on `pt:journey/sandbox-lifecycle` for the request and removal.

## Specification

[`../specifications/sandbox-environment-provisioning.feature`](../specifications/sandbox-environment-provisioning.feature)

## Contract

[`../contracts/sandbox-environment-provisioning.md`](../contracts/sandbox-environment-provisioning.md) (draft)

## Open questions

1. **Data in a sandbox.** Settled on 7 December 2026 (Product Development 15): synthetic or masked data only, otherwise an exception in Security policy & risk. What counts as masked is not recorded; an exception reaches SRE on the row "SRE | Exception for data other than synthetic or masked data in a sandbox".
2. **Retirement and cost.** No capability covers retiring sandboxes nobody asks to remove, or their cost (journey-map gap, stage 4); whether it sits here or with Team budget & P&L is open.
3. **The template and limits.** What they hold, and how a change to them is agreed. The Delivery engineer's templates are "shared with production".
4. **Use from outside the team.** Settled for a Technical Team validation run: it may use a willing team's sandbox at the team's own choice (third open register, pt3-034 option B, 10 December 2026). Still open for anyone else; `pt.undecided.sandbox-use-outside-the-team` is narrowed to that.
5. **Providers.** Sandboxes may run with a cloud or technology provider; the external-party row for those providers lands in DevOps, not SRE.
6. **Keeping a sandbox apart from production.** No capability in the Product Team covers it; the Technical Team's Non-production isolation covers only its own sandboxes.
