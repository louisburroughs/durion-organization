---
id: tech:catalog/contract/contract-compatibility-checking
status: accepted
steward: tech:role/api-contract-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/contract-compatibility-checking
graph_nodes: [tech:capability/contract-compatibility-checking]
sources:
  - tech:catalog/capability/contract-compatibility-checking
  - tech:catalog/specification/contract-compatibility-checking
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/engineering-principles-architecture
  - tech:catalog/policy/engineering-principles-delivery
  - tech:catalog/contract/specification-contract-methods-to-api-documentation-contract-tooling-capability-cross-domain-contracts
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - pt:catalog/contract/contract-definition
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-033)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-032)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-055, tech4-056)
---

# Contract compatibility checking: capability contract

Promises CI/CD practices & pipeline tooling a release of the contract compatibility check that says what it compares and which kinds of change it reports as incompatible, and promises every Product Team that runs the check on its own contracts findings that report the incompatible changes the release can detect, the same each time on the same two versions, with nothing in the team's contracts changed and the Technical Team running nothing in the team's pipeline and approving or blocking nothing. Written for `pt:journey/catalog-first-behavior-change`, stage 5. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The approved contract method | How capability and cross-domain contracts are written, which the check reads | Specification & contract methods (row "capability & cross-domain contracts"; cross-domain contract) | no | for a release. *Proposed:* Open: which kinds of change it makes incompatible (entry, open question 2) |
| A tools-development sandbox | An isolated, non-production sandbox to develop and test the check | Tools-development sandboxes (`tech:catalog/policy/tools-development-sandboxes-are-non-production`) | no | for a release |
| *Proposed.* The earlier version of the contract | The version the change is compared with | The Product Team running the check (Contracts & MCP tool catalog; Contract and tool curator); it stays with the team | no | when a team runs it. Open: which earlier version (entry, open question 6) |
| The changed version of the contract | The contract as changed for the roadmap item | The Product Team running the check (Contracts & MCP tool catalog; Contract and tool curator, from `pt:capability/contract-definition`); it stays with the team | no | when a team runs it |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A release of the contract compatibility check | The check, with what it compares and which kinds of change it reports as incompatible | CI/CD practices & pipeline tooling, same domain (graph: "running of the checks in pipelines"; Pipeline tooling engineer contributes). To Product Teams: only on the row "pipeline tooling, CI checks", to DevOps (`pt:subdomain/devops`), which takes it into the team's pipeline; no row runs from API documentation & contract tooling to a Product Team (open register 2, tech2-032) | no |
| Contract compatibility findings | For two versions of a contract, each incompatible change the release detects, or that none was found | The Product Team running it (Contract and tool curator, Product engineer); it stays with the team | no |
| A warning of a fault in delivery tooling | That a released version of the check is faulty, what is affected and what teams can do; sent to the adopters named in the one register of recommendations and adoptions | DevOps (`pt:subdomain/devops`), on the row "pipeline tooling, CI checks and release practice"; DevOps reads it as advice and decides whether to roll back or keep the version (fourth open register, tech4-056) | no |
| A security-relevant finding | That a confirmed fault in, or finding about, a released version of the contract compatibility check has a security effect, what it is and which version it affects; sent once, with no personal data | Vulnerability tracking, Security operations & incident response (Business Support Team; `bss:subdomain/security-operations-incident-response`), under `tech:catalog/contract/api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding` (fifth open register, tech5-064 and X20) | no |

## Preconditions

1. For a release: the check has been developed and tested in a tools-development sandbox (scenario "The compatibility check is released only after it is tested in a tools-development sandbox"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`).
2. For a release: the check reads contracts in the approved form of the contract method, not a draft (scenarios "The compatibility check is released only after it is tested in a tools-development sandbox" and "The check is not built on a contract method that is not approved"; cross-domain contract on the row "capability & cross-domain contracts", permitted interactions).
3. For a team's run: the team's DevOps has taken a release, received on the row "pipeline tooling, CI checks", into the team's own pipeline (scenario "A Product Team checks a changed contract in its own pipeline"; open register 2, tech2-032).
4. For a team's run: the earlier and the changed version of the contract are both given (same scenario; graph mode reason, "Comparing two versions of a contract").

## Guarantees

1. A release says what it compares and which kinds of change it reports as incompatible, and is available to CI/CD practices & pipeline tooling to integrate into the pipeline tooling (scenario "The compatibility check is released only after it is tested in a tools-development sandbox"; `tech:journey/contract-compatibility-check-lifecycle`, stage 3).
2. When a team runs the check, the team has findings for the two versions, reporting each incompatible change the release can detect; the findings stay with the team (scenario "A Product Team checks a changed contract in its own pipeline"; guide 5, "Backend contracts", *Established*: "detect incompatible changes").
3. The check changes nothing in the team's contracts, API documentation or permissions, approves or blocks nothing, and leaves the team accountable for its contracts and for what it does with a finding; the Technical Team runs no pipeline and nothing in production (scenario "The check changes nothing and decides nothing for the team"; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`; Technical domain map, scope decisions).
4. *Proposed.* The same release gives the same findings on the same two versions (scenario "The same two versions give the same findings"). Rests on the graph's candidate mode.
5. A release of the check reaches Product Teams as pipeline tooling, directly on the row "pipeline tooling, CI checks", versioned with Semantic Versioning and approved by a Pipeline tooling engineer other than its builder (decision, Delivery Practices & Tooling 4; open register, tech-033). This is the only route: DevOps takes the release into the team's pipeline, the results stay inside the team, and no row is drawn from API documentation & contract tooling to a Product Team (open register 2, tech2-032).
6. An incompatible change the check reports is a finding the Product Team weighs in its release decision; the team sets whether it blocks its own pipeline, and it is a non-conformance only where an approved standard requires the check; the Technical Team blocks nothing (guarantee 3) (open register 2, Q-126, the same reading as Q-006, confirmed 10 December 2026; Knowledge Engineering 2 by analogy; scenario "An incompatible change is a finding the team weighs, not a stop set by the Technical Team", added by the third open register, tech3-012).
7. When a fault is found in a released version of the check, the API contract steward warns the adopters named in the one register of recommendations and adoptions, through DevOps; the warning is advice: DevOps decides whether to roll back or keep the version, and the Technical Team repairs nothing in any team's pipeline and requires no team to move (third open register, R-45; fourth open register, tech4-056, Proposal agreed by consent; scenario "Adopters named in the register are warned of a faulty release of the check").
8. When the fault, or another finding about a released version of the check, is security-relevant (it exposes or could expose data or secrets, lets a person or agent act beyond its permissions, bypasses a login, permission or logging control, or matches a published vulnerability (CVE); when in doubt, it is sent (P-14, third open register)), the API contract steward refers it once, with no personal data, to Business Support's Vulnerability tracking, which decides whether it is a security incident, tracks it and tells the teams concerned; the warning to adopters (guarantee 7) is not held back for it and does not repeat the security notice (scenario "A security-relevant fault is referred once to Vulnerability tracking"; fifth open register, tech5-064 and X20, 11 December 2026; steward survey decision, Experimentation & Innovation 5).

Not promised, because nothing recorded supports it: that a team's pipeline stops on an incompatible change by default (guarantee 6); what the Product Team side decides for `pt.undecided.incompatible-contract-change` (entry, open question 3); which kinds of change are incompatible (entry, open question 2); how a deliberate breaking change is announced (entry, open question 4; its versioning is settled by EP-ARC-07: a new version beside the old one); that findings come back to the Technical Team (entry, open question 5).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The check is asked for, or relied on, before a release has been made available | `tech.not-ready.compatibility-check-not-released` (new) | Nothing changes | Waits for, or asks the API contract steward for, a release |
| A release is to be made and no tools-development sandbox is ready to test it | `tech.not-ready.api-tooling-sandbox-not-available` (existing) | Nothing is released or tested elsewhere | Asks the Sandbox steward for a sandbox |
| The check is to be built or revised on a contract method the coach has not approved | `tech.not-ready.specification-method-not-approved` (existing) | Nothing is released on the drafted method | Works from the approved method; waits for the revision |
| A team runs the check and one of the two versions of the contract is not given | `tech.not-found.contract-version-not-given` (new) | No findings are produced | States which earlier and which changed version are meant |
| *Proposed.* It is to be settled which kinds of change the check reports as incompatible, and the contract method does not say | `tech.undecided.incompatible-change-rules-not-defined` (new) | Nothing is reported as incompatible on an assumed rule | Stops and raises the open question (entry, open question 2) |
| *Proposed.* A change is reported as a deliberate breaking change and is to be versioned or announced | `tech.undecided.breaking-change-versioning-not-defined` (new) | Nothing is versioned or announced on an assumed scheme | Stops and raises the open question (entry, open question 4) |
| A fault warning is to be issued for a version of the check that is not found among the released versions | `tech.not-found.api-contract-tooling-version-not-found` (new, fourth open register, tech4-056) | No warning is sent | States which released version is faulty |
| The Technical Team is asked to run a team's check or pipeline, change a team's contract, approve or block a team's change or release, or require a team to adopt the check | `tech.declined.outside-api-contract-tooling` (existing) | Nothing of it is done (guarantee 3) | The team runs its own pipeline and decides its own contracts and release |

## Rules enforced

- `tech:catalog/policy/tools-development-sandboxes-are-non-production`: precondition 1, guarantee 3 and `tech.not-ready.api-tooling-sandbox-not-available`.
- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: guarantee 3 and `tech.declined.outside-api-contract-tooling`.
- Guide 5, "Backend contracts" (*Established*), "detect incompatible changes": guarantee 2. No catalog entry restates it.
- [Engineering principles: architecture](../policies/engineering-principles-architecture.md), EP-ARC-07: a breaking change gets a new version beside the old one, checked by a compatibility check. [Engineering principles: delivery](../policies/engineering-principles-delivery.md), EP-OPS-01, EP-OPS-02 and EP-OPS-07 (entry, "Rules it depends on").

## Related capabilities

Edges within `pt:journey/catalog-first-behavior-change` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/contract-definition` | precedes | `tech:capability/contract-compatibility-checking` | The changed version of the contract comes from contract definition; in `pt:journey/contract-and-tool-release-cycle` the change (stage 1) comes before the check (stage 2). Not `requires`: a team may run the check on any two versions it holds |
| `tech:capability/contract-compatibility-checking` | parallel_with | `pt:capability/api-documentation` | Both in stage 5; their order differs between journeys (check before documentation in `pt:journey/contract-and-tool-release-cycle`, alongside the documentation checks in `pt:journey/pre-release-ontology-check`) |
| `tech:capability/contract-compatibility-checking` | precedes | `pt:capability/mcp-catalog-generation` | Journey order (stage 5, then stage 6). Not `requires`: no recorded rule makes the catalog regeneration wait for a clean check; a finding is the team's to weigh (guarantee 6) |

## Links

- Capability entry: [`../capabilities/contract-compatibility-checking.md`](../capabilities/contract-compatibility-checking.md)
- Specification: [`../specifications/contract-compatibility-checking.feature`](../specifications/contract-compatibility-checking.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md); [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md); guide 5 (`guidelines/product-ontology/05-contracts-and-tools.md`)
- Decisions: Technical domain map, purpose; Delivery Practices & Tooling; scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Decisions from review, "Who approves technical standards?"
- Cross-domain contracts it relies on: [`api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding`](api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding.md) (a security-relevant finding, out; fifth open register, tech5-064); [`specification-contract-methods-to-api-documentation-contract-tooling-capability-cross-domain-contracts`](specification-contract-methods-to-api-documentation-contract-tooling-capability-cross-domain-contracts.md) (the method, in); [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md) (the only route to teams, open register 2, tech2-032; it lists the check, third open register, tech3-011). Product Team side: [`contract-definition`](../../../product-team/knowledge-catalog/contracts/contract-definition.md).

## Open questions

1. *Closed* (open register 2, tech2-032, 10 December 2026): a release reaches Product Teams only on the row "pipeline tooling, CI checks" (CI/CD practices & pipeline tooling to DevOps, `pt:subdomain/devops`), as guarantee 5 states; DevOps takes it into the team's pipeline and the results stay inside the team; no row is drawn from API documentation & contract tooling to a Product Team. Who runs the check is a role question and stays open.
2. What is compared and which kinds of change are incompatible (entry, open question 2).
3. *Closed on the Technical side* (open register 2, Q-126, 10 December 2026): what follows an incompatible change is guarantee 6, and `tech.undecided.compatibility-failure-effect-not-defined` is no longer raised here. The same question on the Product Team side, `pt.undecided.incompatible-contract-change`, is the Product Team's and is not settled by this decision (entry, open question 3).
4. Announcing a deliberate breaking change (entry, open question 4). Its versioning is settled by EP-ARC-07.
5. Missed or false findings coming back (entry, open question 5); which earlier version is compared (entry, open question 6). Closed: who approves a release (entry, open question 7; guarantee 5).
6. Guarantee 4 rests on the graph's candidate mode.
7. *Closed* (fourth open register, tech4-055 and tech4-056, 11 December 2026): warning adopters of a faulty release is guarantee 7, through `issue-fault-warning`, at stage 3 of `tech:journey/delivery-tooling-fault-response` (R-45 is the decision; no separate stage confirmation).
8. *Closed* (fifth open register, tech5-064 and X20, 11 December 2026): a security-relevant fault or finding reaches Security operations & incident response on its own row, API documentation & contract tooling to Security operations & incident response, with its Business Support mirror (both drawn); guarantee 8, event `tech:event/contract-compatibility-checking/security-relevant-finding-referred`.
