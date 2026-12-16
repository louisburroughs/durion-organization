---
id: tech:catalog/contract/model-integration
status: accepted
steward: tech:role/agent-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/model-integration
graph_nodes: [tech:capability/model-integration]
sources:
  - tech:catalog/capability/model-integration
  - tech:catalog/specification/model-integration
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - tech:catalog/policy/model-providers-watched-in-automation-agent-tooling
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 19)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-16, bss4-070)
---

# Model integration: capability contract

Promises whoever relies on a model integration (release and registration in stage 5, and the Product Teams that may embed it) that it reaches an AI model provider's model only through an anti-corruption layer, was built and tested only in the Technical Team's tools-development sandboxes, and is available only once the Agent tooling engineer has approved it; and promises every team that the integration decides no data rule, grants no access and requires no adoption. Written for `tech:journey/model-integration-provision`, chiefly stage 4. The grouping of inputs and outputs, and the names "drafted integration" and "model need", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The model need | That a recommended framework or a Product Team needs to use a model from an AI model provider | Automation & agent tooling, for a recommended framework. *Proposed:* Open: from a Product Team, no context-map row (entry, open question 7) | no | always |
| The selected provider and model | Which AI model provider and which model the integration is for | Automation & agent tooling, with Vendor and licence assessment (stage 1). *Proposed:* Open: criteria and deciding role (entry, open question 3) | no | always |
| Sandbox access to the provider | That access to the provider for the Technical Team's tools-development sandbox has been granted, on the Technical Team's own account under the shared contract the Management Team's Procurement holds (decisions-steward-survey, AI & Agent Engineering 7) | Identity & access management (Business Support), on the row "access requests"; the account under Procurement's shared contract on the row "An account under the shared contract with an AI model provider; the provider selection". Open: whether the account is requested before Identity & access management grants access (entry, open question 2) | no | to build |
| *Proposed.* The data classes that may be sent | Which classes of data the integration may carry to the provider | Open: Business Support's policies decide and do not yet state them (entry, open question 1) | no | Open |
| The provider's models and APIs | What the provider offers and how it is called | External party: AI model providers (Technical context map, section 3), through the anti-corruption layer | no | always |
| Provider change and end-of-support input | That the provider changes or ends a model the integration uses | Model provider watcher (`tech:role/model-provider-watcher`; graph, contributing role) | no | when a model changes |
| The approval or the decline of the draft | The Agent tooling engineer's decision on the drafted integration | Agent tooling engineer (`tech:role/agent-tooling-engineer`) | no | always, before the integration is available |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The request for sandbox access to the provider | Which provider sandbox access is needed for | Identity & access management (Business Support), on the row "access requests" | no |
| The drafted integration, awaiting approval | The integration and its anti-corruption layer, written with AI | Agent tooling engineer | no |
| The model integration | The integration and its anti-corruption layer, approved for build and release here; each released version for the one register, and, if the team agrees it is a shared component products embed, for Component maintenance and release (decisions-steward-survey, AI & Agent Engineering 1 and 8) | Automation & agent tooling; Reusable frameworks & components, on the context-map row "released versions for the one register; adopting teams back" | no |
| That no integration stands | That the draft was declined or is not approved, or the approval was withdrawn after a failed validation or packaging | Whoever asked | no |

## Preconditions

1. A model need is stated: a recommended framework or a Product Team needs to use a model from an AI model provider (journey trigger; specification, first scenario, Given).
2. A provider and a model have been selected (journey stage 1; specification, first scenario, Given). *Proposed:* Open: on what criteria (entry, open question 3).
3. To build: sandbox access to the provider has been granted through Access provisioning, on the Technical Team's own account under the shared contract the Management Team's Procurement holds (journey stage 3; specification, first scenario, Given, and "The integration is built on the Technical Team's own account under Procurement's shared contract"; decisions-steward-survey, AI & Agent Engineering 7).
4. To approve or decline: a drafted integration exists (specification, second and third scenarios, Given).

## Guarantees

1. The provider's model and API are reached only through an anti-corruption layer; nothing is coupled to the provider's own model directly ("An integration reaches the provider's model only through an anti-corruption layer"; Technical context map, section 3).
2. The integration is built and tested only in the Technical Team's tools-development sandboxes; the Technical Team runs it nowhere in production (same scenario; sandbox policy, statement 1).
3. A drafted integration is not available for release and registration, and no team depends on it, until the Agent tooling engineer has approved it; a declined draft does not stand and an integration approved earlier is unchanged ("A drafted integration is not available until the Agent tooling engineer approves it"; "A declined draft does not stand"; graph mode reason).
4. An approved integration is available for release and registration, and obliges no Product Team to adopt it ("An approved integration goes on to release and registration and binds no team"; Technical domain map, "Demonstrate, don't police").
5. The integration does not decide which data classes may be sent to the provider; they come from Business Support's policies, and none is assumed where the policies do not state it ("The integration does not decide which data may be sent to the provider"; journey stage 2, gap).
6. The integration holds no contract with the provider and no other team's account; the shared contract is Procurement's and each team has its own account under it, a Product Team buying and holding its own account within its limits ("The integration is built on the Technical Team's own account under Procurement's shared contract"; decisions-steward-survey, AI & Agent Engineering 7; Business Support decisions-steward-survey, Procurement Advisory 4 and Coaching & Advice 19). A provider counts as used across teams when it is on Procurement's published list of shared vendors, which Procurement adds it to once a second Durion team uses it or asks to use it for the same kind of service; until then the first team's account stays its own (P-16, The Board, fourth open register, 11 December 2026, bss4-070). The integration reads nothing from that list and decides nothing about it. Until Procurement lists the vendor as shared, the first team holds the model vendor account itself; from that listing Procurement holds the shared contract (P-16, L4-25, The Board, 11 December 2026).
7. This capability approves the build and the release; a failed validation or packaging withdraws the approval, and the integration is not available as released ("A failed validation or packaging withdraws the approval"; decisions-steward-survey, AI & Agent Engineering 8). An integration goes through Component maintenance and release only once the team has agreed it is a shared component products embed; until then it is released as tooling on this capability's approval alone and is not taken into the maintained set (same decision, as amended in review).
8. Every released version is entered in the one register, with the teams that adopt it ("A released version is entered in the one register"; decisions-steward-survey, AI & Agent Engineering 1).

## Error behaviour

All codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` and `provider-unavailable` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An integration is asked for and no model need is stated | `tech.not-ready.no-model-need-stated` | Nothing is drafted | States the need |
| An integration is to be drafted and no provider and model have been selected | `tech.not-ready.provider-and-model-not-selected` | Nothing is drafted | Has the provider and model selected (stage 1) |
| An integration is to be built and sandbox access to the provider has not been granted | `tech.not-ready.provider-sandbox-access-not-granted` | Nothing is built; no access is obtained another way | Requests the access through Identity & access management and waits |
| The provider's model is to be reached without the anti-corruption layer, or a team asks to couple to the provider's model through this capability | `tech.declined.model-access-without-anti-corruption-layer` | No direct coupling is built (guarantee 1) | Uses the integration's anti-corruption layer |
| The capability is asked to run the integration in production, decide which data may be sent, grant access, require a team to adopt the integration, or tell teams of a model change | `tech.declined.outside-model-integration` | None of it is done here (guarantees 2, 4 and 5) | The Product Team runs it in its own product; Business Support for data rules and access; Model provider watch for telling teams |
| The integration is to be released, registered or relied on and the Agent tooling engineer has not approved the draft | `tech.not-ready.model-integration-not-approved` | It is available to no team (guarantee 3) | Takes the draft to the Agent tooling engineer |
| The Agent tooling engineer declines the drafted integration | `tech.declined.model-integration-not-accepted` | The draft does not stand; an earlier approved integration is unchanged (guarantee 3) | Changes the draft and proposes it again |
| *Proposed.* A drafted integration is asked about, approved or declined and none exists | `tech.not-found.model-integration-draft-not-found` | Nothing is changed | Has the integration drafted |
| *Proposed.* A provider and model are to be selected and no criteria or deciding role are recorded | `tech.undecided.model-selection-criteria-not-defined` | Nothing is selected by an invented criterion | Stops and raises the open question (entry, open question 3) |
| *Proposed.* It is needed which data classes the integration may send to the provider, and Business Support's policies do not state them | `tech.undecided.data-classes-for-model-provider-not-stated` | No data class is assumed allowed (guarantee 5) | Stops and raises the open question (entry, open question 1) |
| The capability is asked to hold or sign a contract with an AI model provider, or to hold another team's account | `tech.declined.outside-model-integration` | Nothing is signed or held here (guarantee 6) | The Management Team's Procurement holds the shared contract; each team holds its own account under it, a Product Team buying its own within its limits |
| *Proposed.* The provider's models or APIs cannot be reached while the integration is built | `tech.provider-unavailable.model-provider-api-not-reachable` | Nothing is drafted on a guess about the provider's API. Open: what follows (entry, open question 4) | Tries again |
| A validation or packaging of an approved integration fails | `tech.withdrawn.agent-tooling-approval-withdrawn` | The approval is withdrawn and the integration is not available as released (guarantee 7) | Corrects the integration and puts it for approval again |
| *Proposed.* A Product Team's need for a model is to be taken in, and no context-map row carries it | `tech.undecided.model-need-from-product-team-no-link` | Nothing is promised on this contract to the team | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- Repository context-map rule "External parties always connect through an anti-corruption layer" and Technical context map, section 3: guarantee 1. Recorded; no catalog entry.
- [`tech:catalog/policy/tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md), statement 1: guarantee 2.
- [`tech:catalog/policy/one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md) and Technical domain map, "Demonstrate, don't police": guarantee 4.
- [`tech:catalog/policy/model-providers-watched-in-automation-agent-tooling`](../policies/model-providers-watched-in-automation-agent-tooling.md), statement 1: the `declined` row on telling teams.
- Business Support's security and privacy policies as an accepted constraint (repository context-map rule): guarantee 5. The policies that would state data classes are not written.
- Guarantee 3 and precondition 4 rest on the graph's candidate mode and its reason; no rule in a catalog states them.

## Related capabilities

Edges to other capabilities of `tech:journey/model-integration-provision` only. Report only; proposed. The capability sits in stages 1 and 4; the edges below are for the build (stage 4) unless said otherwise.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Model integration | parallel_with | Vendor and licence assessment (`tech:capability/vendor-and-licence-assessment`) | Both in stage 1, selection of provider and model; no source shows either using the other's output (entry, open question 3) |
| Model integration | requires | Access provisioning (`bss:capability/access-provisioning`) | Precondition 3: sandbox access to the provider holds only because Access provisioning granted it (stage 3; row "access requests") |
| Vendor security requirements (`bss:capability/vendor-security-requirements`) | precedes | Model integration | Stage 2 before the build in stage 4. Not `requires`: no data class or security requirement is yet stated for the integration to rest on (entry, open question 1) |
| Data protection impact checks (`bss:capability/data-protection-impact-checks`) | precedes | Model integration | Stage 2 before the build in stage 4; as above |
| Model integration | precedes | Component maintenance and release (`tech:capability/component-maintenance-and-release`) | Stage 4 before stage 5. Not `requires`: that contract takes a component from the maintained reusable set through Component intake, not an integration from here (entry, open questions 5 and 6) |
| Model integration | precedes | Recommendation and adoption register (`tech:capability/recommendation-and-adoption-register`) | Stage 4 before stage 5; no row carries the integration to the register (entry, open question 6) |

No edge to Model provider watch (stage 6) is reported: the journey reaches it through the register (entry, open question 8).

## Links

- Capability entry: [`../capabilities/model-integration.md`](../capabilities/model-integration.md)
- Specification: [`../specifications/model-integration.feature`](../specifications/model-integration.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [`../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md`](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md); [`../policies/model-providers-watched-in-automation-agent-tooling.md`](../policies/model-providers-watched-in-automation-agent-tooling.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); Decisions from review, "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?" and "Who watches the risk from AI agents and from the AI model providers they depend on?"
- Cross-domain contracts it relies on: none exists. The "access requests" row with Identity & access management has none yet (reported in the notes).

## Open questions

1. Which data classes may be sent to a provider; the fourth input is open and guarantee 5 promises only that none is assumed (entry, open question 1).
2. Decided: Procurement holds a shared contract and each team its own account under it, a Product Team buying and holding its own within its limits (decisions-steward-survey, AI & Agent Engineering 7; Procurement Advisory 4; Coaching & Advice 19). The account under Procurement's shared contract is on the row "An account under the shared contract with an AI model provider; the provider selection". Open: whether the account is requested before Identity & access management grants access (entry, open question 2). Until Procurement lists the vendor as shared, the first team holds the model vendor account itself; from that listing Procurement holds the shared contract (P-16, L4-25, The Board, 11 December 2026).
3. What a provider and model are selected against, and in which Technical Team capability; the Technical Team keeps selecting (decisions-steward-survey, AI & Agent Engineering 7; entry, open question 3).
4. What follows when the provider cannot be reached (entry, open question 4).
5. Decided: approved here for build and release; through Component maintenance and release only if the team agrees it is a shared component products embed, and released as tooling until then (decisions-steward-survey, AI & Agent Engineering 8; guarantee 7). `tech.undecided.model-integration-release-approval-split` is no longer raised (open-register-2 CONFIRMATIONS point 16). Which integrations the team agrees are such is the team's own decision case by case, not an open rule (entry, open question 5).
6. The register row exists ("released versions for the one register; adopting teams back", AI & Agent Engineering 1); the hand-over to Component maintenance and release stays open (entry, open questions 5 and 6).
7. How a Product Team's need arrives, and how the integration reaches Product Teams (entry, open question 7).
8. No guarantee covers the provider change and end-of-support input from the watch: it belongs to `tech:journey/model-change-notice`, outside this contract's journey.
