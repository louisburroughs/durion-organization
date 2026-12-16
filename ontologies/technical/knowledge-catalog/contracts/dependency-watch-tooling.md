---
id: tech:catalog/contract/dependency-watch-tooling
status: accepted
steward: tech:role/pipeline-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/dependency-watch-tooling
graph_nodes: [tech:capability/dependency-watch-tooling]
sources:
  - tech:catalog/capability/dependency-watch-tooling
  - tech:catalog/specification/dependency-watch-tooling
  - pt:catalog/policy/team-records-the-components-its-product-ships
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/engineering-principles-delivery
  - pt:catalog/contract/shipped-component-inventory
  - pt:catalog/contract/live-product-maintenance
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 5)
---

# Dependency watch tooling: capability contract

Promises each Product Team that runs the tooling in its own pipeline that every component and version its shipped component inventory lists is matched, by rule, against advisory, licence and support data, and that the team is told of each component with a known vulnerability, a licence change or an end of support; and promises that the tooling changes nothing in any product on its own, runs nothing in production for the Technical Team, requires nothing of a team and gives no legal opinion. Written for `bss:journey/vulnerability-remediation`, stage 1. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The shipped component inventory | The third-party and open-source components and versions the product ships, as of its last build | Product engineering (Product Team; `pt:catalog/contract/shipped-component-inventory`, Outputs) | no | always |
| *Proposed.* Advisory, licence and support data | That a component and version has a known vulnerability, a changed licence or has reached end of support | Open: no external party and no context-map row is recorded for CI/CD practices & pipeline tooling; advisories from Business Support's Security operations & incident response arrive on no row (entry, open questions 1 and 3) | no | always |
| *Proposed.* The rules of the watch | Which data are read and what counts as a finding a team is told of | Open (entry, open question 1) | no | Open |
| The Product Team's decision on a drafted upgrade | That the Product engineer approved, changed or declined the drafted upgrade as a live product change | Product engineering; Product engineer (`pt:role/product-engineer`; `pt:catalog/contract/live-product-maintenance`) | no | when an upgrade was drafted |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The dependency watch tooling | Pipeline tooling a Product Team runs itself to watch what its product ships | DevOps (Product Team), on the row "pipeline tooling, CI checks" (cross-domain contract) | no |
| A dependency watch finding | Which component and version the product ships is affected, and whether by a vulnerability, a licence change or an end of support | The Product Team that ships it, in its own pipeline; Product engineer. A security-relevant finding goes once to Vulnerability tracking in Security operations & incident response (Business Support), which notifies the owning team (decisions, Data Management & Security 6 and Experimentation & Innovation 5) | no |
| A drafted upgrade | A proposed upgrade of an affected component, for the Product Team's own decision | Product engineering; Product engineer | no |

## Preconditions

1. The dependency watch tooling has been made available to the Product Teams, and the team runs it in the pipeline it operates (scenario "The tooling runs in the team's own pipeline and the Technical Team runs nothing in production"; Technical context map, open host service).
2. The team's shipped component inventory for the product has been generated at a build (scenario "A shipped component with a known vulnerability, licence change or end of support is reported to the team that ships it", Given; `pt:catalog/policy/team-records-the-components-its-product-ships`).
3. *Proposed.* Which advisory, licence and support data are read, and what counts as a finding, are set. Open (entry, open question 1).
4. For a drafted upgrade to take effect in the product: the Product engineer has approved it as a live product change (scenario "A drafted upgrade changes nothing in the product without the Product Team's approval"; graph mode reason; `pt:catalog/contract/live-product-maintenance`).

## Guarantees

1. *Proposed.* Every component and version the inventory lists is matched against the data read, by rule, with no judgement on each case (first scenario; graph mode reason).
2. *Proposed.* The team whose product ships an affected component is told which component and version is affected and what kind of finding it is (first scenario).
3. A drafted upgrade changes nothing in the product; the decision on it stays with the Product Team (second scenario; graph mode reason).
4. The tooling runs in the pipeline the team operates; the Technical Team runs nothing in production, patches or upgrades nothing in any product, and the tooling requires nothing of the team (third scenario; Technical domain map, Scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Technical context map, open host service).
5. What a product ships is answered from the team's own inventory; the register of recommendations and adoptions is never used in its place (fourth scenario; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 3).
6. *Proposed.* When the data cannot be read, the tooling says so and reports no component as clear on an assumption (entry, Exceptions and open question 5; no scenario states it).
7. No legal opinion on a licence is given; a licence-change finding states only that the licence changed (entry, Exceptions; graph edge to Intellectual property support; no scenario states it).
8. A security-relevant finding goes once, to Vulnerability tracking, which sends the owning team a single notice; the tooling sends no second security notice by another route (decisions, Data Management & Security 6 and Experimentation & Innovation 5; needs agreement from `bss-data-management-security`; no scenario states it).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The tooling is asked for, or a team runs it, before a release of it has been made available | `tech.not-ready.dependency-watch-tooling-not-published` | Nothing is watched for the product (precondition 1) | Waits for the tooling to be made available |
| The watch is to run and no inventory has been generated for the product | `pt.not-ready.shipped-component-inventory-not-generated` (existing) | Nothing is stated about what the product ships (precondition 2) | Builds the product with the inventory tooling |
| *Proposed.* The watch is to run and it is needed which data are read or what counts as a finding | `tech.undecided.dependency-watch-rules-not-set` | No finding is stated on an assumed rule | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The advisory, licence or support data cannot be read | `tech.provider-unavailable.dependency-watch-data-not-readable` | No component is reported as clear (guarantee 6) | Tries again later; Open: who is told (entry, open question 5) |
| *Proposed.* A finding or a drafted upgrade is asked for and none exists for the component | `tech.not-found.dependency-watch-finding-not-found` | Nothing is returned in its place | Checks the component and version, or runs the watch again |
| A drafted upgrade is to take effect and the Product engineer has not approved it | `pt.not-ready.live-product-change-not-approved` (existing) | The product is unchanged (guarantee 3) | Takes the draft to the Product engineer in Live product maintenance |
| The Technical Team is asked to patch, upgrade or run anything in a product | `tech.declined.components-are-provided-not-run` (existing) | Nothing is changed in any product (guarantee 4) | The Product Team acts in its own product |
| The tooling is asked to require a team to act on a finding | `tech.declined.dependency-watch-requires-nothing` | Nothing is required of the team (guarantee 4) | A requirement comes only from an approved standard, Business Support's security and privacy policies, or a legal or financial obligation |
| The watch is asked to work from the register of recommendations and adoptions | `tech.declined.register-is-not-the-shipped-component-record` (existing) | Nothing is watched from the register (guarantee 5) | Uses the team's own shipped component inventory |
| A licence-change finding is asked whether the product may still use the component | `tech.declined.dependency-watch-gives-no-licence-opinion` | No opinion is given (guarantee 7) | Business Support's Open-source licence advice |
| *Proposed.* Advisories or licence advice are to come from Business Support | `tech.undecided.dependency-watch-handover-not-agreed` | Nothing crosses on an unrecorded link | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- [pt:catalog/policy/team-records-the-components-its-product-ships](../../../product-team/knowledge-catalog/policies/team-records-the-components-its-product-ships.md): precondition 2; guarantee 5.
- [tech:catalog/policy/one-register-of-recommendations-and-adoptions](../policies/one-register-of-recommendations-and-adoptions.md): guarantee 5 and its declined error.
- Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"; Technical context map, open host service: guarantee 4. Domain-map and context-map statements, not yet catalog rules.
- [Engineering principles: delivery](../policies/engineering-principles-delivery.md), EP-OPS-13, EP-OPS-14 and EP-OPS-15 (entry, "Rules it depends on").

## Related capabilities

Edges to other capabilities of `bss:journey/vulnerability-remediation`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Dependency watch tooling | requires | Shipped component inventory (`pt:capability/shipped-component-inventory`) | Precondition 2: the watch matches only what the team's inventory lists. In this journey the inventory is used at stage 2, after the tooling at stage 1; in `tech:journey/component-inventory-and-dependency-watch` it comes first (stage 2 before stage 3) |
| Dependency watch tooling | triggers | Vulnerability tracking (`bss:capability/vulnerability-tracking`) | A security-relevant finding goes once to Vulnerability tracking, which notifies the owning team (guarantee 8; decisions, Data Management & Security 6 and Experimentation & Innovation 5). Replaces `parallel_with`; the graph edge and the context-map row are in place |
| Dependency watch tooling | parallel_with | Recommended component watch (`tech:capability/recommended-component-watch`) | Same stage (1); one watches what a product ships, the other what the Technical Team recommended, and no source orders them |
| Dependency watch tooling | precedes | Live product maintenance (`pt:capability/live-product-maintenance`) | Stage 1 before stage 4; also stage 3 before stage 4 in `tech:journey/component-inventory-and-dependency-watch`. Not `triggers`: acting on a finding is the team's own decision (guarantees 3 and 4) |

No edge to Recommendation and adoption register, Security risk assessment, Component advisory and withdrawal, Release deployment, Component maintenance and release or Security incident response is reported: no source shows the tooling giving them anything directly.

## Links

- Capability entry: [`../capabilities/dependency-watch-tooling.md`](../capabilities/dependency-watch-tooling.md)
- Specification: [`../specifications/dependency-watch-tooling.feature`](../specifications/dependency-watch-tooling.feature)
- Rules: [`team-records-the-components-its-product-ships`](../../../product-team/knowledge-catalog/policies/team-records-the-components-its-product-ships.md); [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, Decisions from review, "Who records the third-party and open-source components products ship?"; Scope decisions, "DevOps, CI/CD & reliability", "Production operations".
- Cross-domain contracts it relies on: [`ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`](ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md) (the tooling reaches the Product Teams).

## Open questions

1. Which advisory, licence and support data are read, from which outside parties, and what counts as a finding (entry, open question 1): precondition 3.
2. Whether a team must act on a vulnerability finding, and by when, under Business Support's security policies, an approved standard or a legal obligation (entry, open question 2). Needs Business Support's view (`bss-data-management-security`).
3. Advisories from Security operations & incident response, and licence advice from Intellectual property support, travel on no context-map row (entry, open question 3). *Partly closed* (Data Management & Security 6; Experimentation & Innovation 5): security-relevant findings go once to Vulnerability tracking (guarantee 8); the row "Dependency-watch findings, for vulnerability tracking" is drawn in both maps.
4. Whether findings and drafted upgrades reach Product engineering inside the team, the row carrying the tooling only to DevOps (entry, open question 4).
5. What a team is told when the data cannot be read (entry, open question 5): guarantee 6.
6. No period is recorded for telling a team (entry, open question 6).
7. No law is stated. Whether any law or customer contract requires watching shipped software components for vulnerabilities (US: federal and the states involved, not listed; Canada differs federally and by province) has no source in the RAG.
