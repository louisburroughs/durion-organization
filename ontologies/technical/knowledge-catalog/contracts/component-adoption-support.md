---
id: tech:catalog/contract/component-adoption-support
status: accepted
steward: tech:role/component-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/component-adoption-support
graph_nodes: [tech:capability/component-adoption-support]
sources:
  - tech:catalog/capability/component-adoption-support
  - tech:catalog/specification/component-adoption-support
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/one-standard-billing-service-for-every-product
  - tech:catalog/policy/engineering-principles-architecture
  - pt:catalog/policy/team-records-the-components-its-product-ships
  - tech:catalog/contract/component-maintenance-and-release
  - tech:catalog/contract/component-advisory-and-withdrawal
  - tech:catalog/contract/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
---

# Component adoption support: capability contract

Promises every Product Team that a published release of a shared component is documented for embedding and upgrade, and that a team choosing an upgrade or replacement can get help; and promises that the help asks and gives no approval, leaves the choice and the work to the team, changes nothing in any product and records no adoption. Written for `pt:journey/component-and-dependency-upkeep`, stage 3. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The published release | Which shared component, in the maintained reusable set, and which approved release of it | Reusable frameworks & components (Component maintenance and release, guarantees 1 and 5) | no | always |
| An issued advisory or withdrawal | That a release was found faulty, and whether a corrected release follows or the release is withdrawn | Reusable frameworks & components (Component advisory and withdrawal, Outputs) | no | when one was issued |
| The team's question | That a Product Team asks how to embed a shared component, or how to upgrade it or replace it; it may cite a dependency watch finding or an advisory | Product engineering, a Product Team. An input fact, not a request to approve. *Proposed:* Open: no context-map row carries it in (entry, open question 3) | no | for help |
| *Proposed.* The limits of unattended answers | Which questions AI may answer with no person present | Open (entry, open question 2) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Component documentation | How to embed a published release of a shared component and how to upgrade to it from an earlier one | Every Product Team (Product engineering). *Proposed:* Open: whether the row "frameworks, standard billing integration" carries it (entry, open question 3) | no |
| An answer to a team's question | Help with embedding, or with choosing and carrying out an upgrade or replacement | The asking Product Team (Product engineering, Product engineer) | no |
| *Proposed.* The record of help given | Which component and release, which team, and what help, recorded in Reusable frameworks & components | Component maintainer (`tech:role/component-maintainer`) | no |

## Preconditions

1. The component is a shared component in the maintained reusable set (entry, Where it sits; glossary "Shared component"). *Proposed:* Open: components outside it (entry, open question 1).
2. For documentation of a release: the Component maintainer has approved the release and it is published (specification, "A published release is documented ..." and "A drafted release is not documented as a release"; Component maintenance and release, guarantees 1 and 3).
3. For help or an answer: a team has asked (specification, "Help with an upgrade leaves the choice with the team"). *Proposed:* Open: on which context-map row (entry, open question 3).
4. For documentation or help to be read: it has been published or recorded (guarantees 1 and 5).

## Guarantees

1. *Proposed.* Documentation for embedding and upgrading a published release is available to every Product Team without waiting for a person, and the Component maintainer reviews it afterwards ("A published release is documented for embedding and upgrade without waiting for a person"; graph mode and mode reason).
2. A drafted release is not documented as a release, and every product keeps the release it embeds ("A drafted release is not documented as a release"; Component maintenance and release, guarantee 3).
3. Help asks the team for no approval and gives none; the team chooses its upgrade or replacement in its own Architecture and framework selection and stays free not to upgrade where no approved standard requires it ("Help with an upgrade leaves the choice with the team"; Technical domain map, "Demonstrate, don't police"; repository context-map design rules).
4. Nothing is changed in any product: the team upgrades, tests and deploys in its own product, and nothing of the Technical Team runs in production ("Help changes nothing in the product"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1).
5. *Proposed:* Help given is recorded with the component, the release and the team; it is not the product's record of what it ships and records no adoption in the register (same scenario; `pt:catalog/policy/team-records-the-components-its-product-ships`; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 3).
6. No billing service other than the standard billing service is proposed as a replacement ("Help never proposes a second billing service"; `tech:catalog/policy/one-standard-billing-service-for-every-product`, point 1).

Not promised, because nothing recorded supports it: unattended answers to questions (entry, open question 2); help with components outside the maintained reusable set (entry, open question 1); that teams are told documentation is available (entry, open question 3).

## Error behaviour

New codes are reported in the run notes; the others exist in the Technical `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Documentation is asked for a release that is not published | `tech.not-found.no-component-release-published` (existing) | No documentation is given for it as a release (guarantee 2) | Waits for, or asks for, a release |
| *Proposed.* Documentation is asked for and none is published for the component or release | `tech.not-found.component-documentation-not-found` | Nothing is given in its place | Waits for the documentation, or asks the Component maintainer |
| *Proposed.* Help or documentation is asked for a component outside the maintained reusable set | `tech.undecided.component-help-outside-maintained-set` | Nothing is given on an assumption | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A question is to be answered with no person present and no rule says which questions AI may answer | `tech.undecided.routine-adoption-questions-not-defined` (existing) | No unattended answer is given | A person holding the Component maintainer role answers; the open question is raised (entry, open question 2) |
| Help is asked to choose the upgrade or replacement for the team, or to record an adoption in the register | `tech.declined.choice-of-upgrade-stays-with-the-team` | Nothing is chosen or recorded for the team (guarantees 3 and 5) | The team chooses in Architecture and framework selection; adoptions go to the Recommendation and adoption register |
| Help is asked to embed, upgrade, deploy or run a component in a product | `tech.declined.components-are-provided-not-run` (existing) | Nothing is changed in any product (guarantee 4) | The team acts in its own product |
| Help is asked to require a team to upgrade | `tech.declined.recommendation-is-not-a-requirement` (existing) | Nothing is required of any team (guarantee 3) | A requirement on every team comes only from a standard approved in Standards |
| *Proposed.* It is needed whether, or by when, a team must take a release or act on an advisory | `tech.undecided.component-release-notice-and-uptake` (existing) | Nothing is stated as required | Stops and raises the open question (entry, open question 5) |
| Help is asked to answer for what a product ships | `tech.declined.register-is-not-the-shipped-component-record` (existing) | Nothing is answered for the product here (guarantee 5) | The Product Team's own record, its shipped component inventory |
| A replacement by a billing service other than the standard one is asked for | `tech.declined.one-standard-billing-service-only` (existing) | Nothing is proposed (guarantee 6) | The product keeps the standard billing integration |
| *Proposed.* Documentation or an answer is found wrong at the review afterwards | `tech.undecided.component-documentation-found-wrong-at-review` | The documentation stays as it was; nothing is corrected or withdrawn on an assumption | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- `tech:catalog/policy/tools-development-sandboxes-are-non-production` (point 1): guarantee 4 and its declined error.
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions` (point 3): guarantee 5 and the declined error on what a product ships.
- `pt:catalog/policy/team-records-the-components-its-product-ships`: guarantee 5.
- `tech:catalog/policy/one-standard-billing-service-for-every-product` (point 1): guarantee 6 and its declined error.
- "Product Teams are customers ... never routine approval gates" (repository context-map design rules; no catalog entry): guarantee 3.
- [`tech:catalog/policy/engineering-principles-architecture`](../policies/engineering-principles-architecture.md), EP-ARC-08 (accepted, The Board, 15 December 2026). Which guarantee it backs is open.

## Related capabilities

Edges to other capabilities of `pt:journey/component-and-dependency-upkeep`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| *Proposed.* Component advisory and withdrawal (`tech:capability/component-advisory-and-withdrawal`) | precedes | Component adoption support | Order only: stage 2 before stage 3, and an issued advisory or withdrawal is an input when one exists. Not `requires`: a release or the team's own review also starts the help (journey trigger) |
| *Proposed.* Component adoption support | parallel_with | Architecture and framework selection (`pt:capability/architecture-and-framework-selection`) | Same stage (3), "Choice of upgrade or replacement": the team chooses there and help informs the choice; no source says either waits for the other |

No edge to Shipped component inventory, Component inventory tooling, Dependency watch tooling, Recommended component watch, Live product maintenance, Automated testing or Release deployment is reported: no source shows this capability giving them anything directly, or taking anything from them other than through the team's question.

## Links

- Capability entry: [`../capabilities/component-adoption-support.md`](../capabilities/component-adoption-support.md)
- Specification: [`../specifications/component-adoption-support.feature`](../specifications/component-adoption-support.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [`../policies/one-standard-billing-service-for-every-product.md`](../policies/one-standard-billing-service-for-every-product.md); [`team-records-the-components-its-product-ships`](../../../product-team/knowledge-catalog/policies/team-records-the-components-its-product-ships.md)
- Decisions: Technical domain map, purpose ("Demonstrate, don't police"), scope decisions "Production operations" and "Billing", Decisions from review "Who records the third-party and open-source components products ship?"
- Cross-domain contracts it relies on: none carries documentation or help. [`reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration`](reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration.md) realizes the row and leaves its frameworks half open (its open question 1).

## Open questions

1. Components outside the maintained reusable set (entry, open question 1): precondition 1.
2. Which questions AI answers with no person present (entry, open question 2): the second output is promised only with a person until it is decided.
3. Whether the row "frameworks, standard billing integration" carries documentation and help, and on what row a team's question comes in (entry, open question 3): precondition 3.
4. The division with Adoption support (entry, open question 4).
5. Whether, or by when, a team must upgrade (entry, open question 5).
6. What the review afterwards covers, and what follows documentation found wrong (entry, open question 6).
7. No law is stated. Licence terms that attach to documentation of, or help in embedding, a component (US: federal copyright law and the contract law of the states involved, not listed; Canada differs federally and by province) have no source in the RAG.
