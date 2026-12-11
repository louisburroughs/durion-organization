---
id: tech:catalog/capability/model-integration
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/model-integration]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, Automation & agent tooling; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "Security, identity & compliance" and "Production operations"; Decisions from review, "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?" and "Who watches the risk from AI agents and from the AI model providers they depend on?")
  - ontologies/technical/domain-models/context-map.md (section 3, AI model providers, and the anti-corruption-layer rule; section 4, Business Support, "Automation & agent tooling | access requests | Two-way")
  - ontologies/business-support/domain-models/context-map.md (Technical Team, "Identity & access management | access requests | Two-way")
  - ontologies/technical/domain-models/journey-map.md (Providing a model integration; Notice of a model change or end of support)
  - ontologies/technical/domain-models/role-map.md
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, roles and journeys; basis "map"; none agreed)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
  - tech:catalog/policy/model-providers-watched-in-automation-agent-tooling
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 8)
---

# Model integration

Connects agent frameworks and automation tools to AI model providers' models and APIs through an anti-corruption layer, so that Product Teams can embed the integration rather than couple to the provider's own model (`tech:journey/model-integration-provision`, description). It builds and hands on the integration; it runs nothing in production, decides no data rules and binds no team.

## Where it sits

Subdomain **Automation & agent tooling**, in the Technical Team's **AI & Agent Engineering** domain ("Agent frameworks, automation tools and their integration with models"). The subdomain says where the responsibility sits; it does not act.

- **External party:** AI model providers (Technical context map, section 3: "AI model providers | Automation & agent tooling | models, APIs | Two-way"). Every external interface goes through an anti-corruption layer: "A vendor's product model or a specification's own vocabulary is translated into Durion's reusable assets and standards at the edge." For this capability the anti-corruption layer is the thing built.
- **Business Support, Identity & access management:** both context maps carry "access requests", two-way, between Automation & agent tooling and Identity & access management. Sandbox access to the provider is requested there (journey stage 3, Access provisioning).
- **Same subdomain:** Model provider watch, whose role contributes "provider change and end-of-support input to the integration layer" (graph).
- In the journey, the integration goes on to Component maintenance and release and the Recommendation and adoption register (stage 5), both in Reusable frameworks & components (Architecture & Standards). Every released version is entered in the register with its adopting teams (decisions-steward-survey, AI & Agent Engineering 1); it is released through Component maintenance and release only if the Technical Team agrees it is a shared component products embed (AI & Agent Engineering 8). No context-map row runs from Automation & agent tooling to Reusable frameworks & components (Open questions 6).
- **Management Team, Procurement:** holds a shared contract with the AI model provider; each team, the Technical Team included for its sandboxes, gets its own account under it (decisions-steward-survey, AI & Agent Engineering 7). No context-map row carries the request for an account to Procurement (Open questions 2). Until Procurement lists the vendor as shared, the first team holds the model vendor account itself; from that listing Procurement holds the shared contract (P-16, L4-25, The Board, 11 December 2026).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Agent tooling engineer (`tech:role/agent-tooling-engineer`), whose responsibility includes "model integration".
- **Contributing:** Model provider watcher (`tech:role/model-provider-watcher`): "Provider change and end-of-support input to the integration layer".
- **Named in the journey beside it:** Sourcing analyst (`tech:role/sourcing-analyst`) in stage 1 (selection of provider and model); Access administrator (`bss:role/access-administrator`, Business Support) in stage 3; Component maintainer (`tech:role/component-maintainer`) in stage 5.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI writes the integration and anti-corruption layer; a role holder approves each release that teams will depend on." This capability, through its accountable role, the Agent tooling engineer, approves the build and the release; a failed validation or packaging withdraws the approval. Only an integration the Technical Team agrees is a shared component products embed is released through Component maintenance and release, where the Component maintainer approves it (decisions-steward-survey, AI & Agent Engineering 8).

## Starts when

"A recommended framework or a Product Team needs to use a model from an AI model provider" (`tech:journey/model-integration-provision`, trigger). The capability is used twice in the journey:

- stage 1, "Selection of provider and model", with Vendor and licence assessment;
- stage 4, "Building of the anti-corruption layer and integration", after the security and privacy requirements for sending data to the provider (stage 2) and the request of sandbox access to the provider (stage 3).

How a Product Team's need reaches Automation & agent tooling is not recorded: no context-map row carries it (Open questions 7).

## Ends when

The Agent tooling engineer has approved the drafted integration's build and release, and the released version is entered in the one register (stage 5); or has declined the draft, which then does not stand, or a later validation or packaging has failed and the approval is withdrawn (decisions-steward-survey, AI & Agent Engineering 1 and 8). The journey ends later, when the integration is released, recorded as a recommendation and its users are known to the provider watch (journey outcome).

## Exceptions

Settled by a recorded decision, a domain or context map, the graph (candidate) or a catalog rule:

- **Only through an anti-corruption layer.** The provider's model and API are reached only through the layer; nothing is coupled to the provider's own model directly (Technical context map, section 3, and the repository's context-map rule "External parties always connect through an anti-corruption layer"; journey description).
- **A drafted integration is not a release.** Nothing teams depend on is available until the draft is approved (graph mode reason).
- **Built and tested in the Technical Team's tools-development sandboxes; run nowhere by the Technical Team.** Product Teams build, deploy and run their own products with what the Technical Team provides ([policy](../policies/tools-development-sandboxes-are-non-production.md); Technical domain map, purpose and scope decision "Production operations").
- **Which data classes may be sent to the provider is not decided here.** "Business Support's policies decide" (journey stage 2, gap); Business Support's security and privacy policies are a constraint the Technical Team accepts as it is (repository context-map rule).
- **Access is granted in Business Support, not here.** Sandbox access to the provider is requested through the "access requests" row and granted in Identity & access management (journey stage 3).
- **An integration binds no team.** "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose); the integration is recorded as a recommendation in the one register ([policy](../policies/one-register-of-recommendations-and-adoptions.md)).
- **Telling teams of a model change is the watch's, not this capability's** ([policy](../policies/model-providers-watched-in-automation-agent-tooling.md)); the integration takes the watch's input when a model changes (graph).
- **A vendor every product depends on is selected in Component sourcing and its contract held in Procurement** ([policy](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md)). For an AI model provider: the Management Team's Procurement holds a shared contract, each team (the Technical Team included, for its sandboxes) gets its own account under it, and the Technical Team keeps selecting the provider (decisions-steward-survey, AI & Agent Engineering 7). This capability holds no contract and no team's account.
- **The approval covers build and release, and a failure withdraws it.** A failed validation or packaging withdraws the approval; every released version is entered in the one register (decisions-steward-survey, AI & Agent Engineering 8 and 1).

Not settled; each is an open question:

- Which data classes may be sent to a provider (Open questions 1).
- What a provider and model are selected against, and in which Technical Team capability (Open questions 3).
- Whether a given integration is a shared component products embed, released through Component maintenance and release (Open questions 5).
- What happens when the provider cannot be reached during the build (Open questions 4).

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- [The Technical Team keeps one register of what it has recommended and who adopted it](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft).
- [A vendor every product depends on is selected in Component sourcing; its contract is held in Procurement](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md) (Technical Team, draft).
- [AI model providers are watched in Automation & agent tooling, which tells the teams](../policies/model-providers-watched-in-automation-agent-tooling.md) (Technical Team, draft).
- The context-map rule that external parties connect through an anti-corruption layer, and Business Support's security and privacy policies as an accepted constraint: recorded in the repository's rules and the Technical context map; no catalog entry.
- No law is stated here. Whether sending data, and in particular personal data, to an AI model provider is subject to a legal duty is a point with no source in the RAG (see the notes' evidence needed). US law would apply first (federal, and the states where the people and customers whose data it is are located, which are not listed), then Canada where it differs.

## Used by

- `tech:journey/model-integration-provision`, "Providing a model integration", stages 1 and 4. The specification and contract are written for this journey, chiefly stage 4.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/model-change-notice` (stages 3 and 5), `tech:journey/domain-agent-tooling-release` (stage 2), `tech:journey/agent-incident-learning` (stage 3) and `pt:journey/ai-model-change` (stage 3).

## Specification

[`../specifications/model-integration.feature`](../specifications/model-integration.feature)

## Contract

[`../contracts/model-integration.md`](../contracts/model-integration.md) (draft). No cross-domain contract is written here. The "access requests" row with Identity & access management exists in both context maps but has no cross-domain contract yet; what is exposed on it (access) is Business Support's, so it is reported in the notes rather than written from this side. No row carries the integration to Reusable frameworks & components or to Product Teams.

## Personal data

None is needed to build the integration. Data a product later sends through it may include personal data; which data classes may be sent is for Business Support's policies (Open questions 1). Any such data is held in the product that sends it, never in this repository.

## Open questions

1. **Which data classes may be sent to an AI model provider.** "Not recorded; Business Support's policies decide" (gap, `tech:journey/model-integration-provision`, stage 2). Until stated, the integration cannot say what it may carry. Needs agreement from `bss-data-management-security`.
2. **Who holds the provider account and its contract.** Decided: the Management Team's Procurement holds a shared contract; each team, the Technical Team included for its sandboxes, gets its own account under it (decisions-steward-survey, AI & Agent Engineering 7). Still open: whether the Technical Team's sandbox account is requested from Procurement before Identity & access management grants access (stage 3), and no context-map row carries that request. Needs agreement from `mgmt-shared-operations`. Until Procurement lists the vendor as shared, the first team holds the model vendor account itself; from that listing Procurement holds the shared contract (P-16, L4-25, The Board, 11 December 2026).
3. **Selection of provider and model.** Decided: the Technical Team keeps selecting the provider (decisions-steward-survey, AI & Agent Engineering 7). Still open: the criteria, the deciding role, and whether the selection sits in Shared vendor selection (Component sourcing) or here.
4. **Provider unavailable.** What happens when the provider's models or APIs cannot be reached while the integration is built is not recorded.
5. **Two approvals.** Decided: this capability approves the build and the release; an integration the Technical Team agrees is a shared component products embed is released through Component maintenance and release (decisions-steward-survey, AI & Agent Engineering 8). Still open: which integrations the team agrees are such components; the graph's stage 5 uses Component maintenance and release for every integration.
6. **Links the journey has and the context maps do not:** Automation & agent tooling to Reusable frameworks & components (the integration, for release and the register, stage 5) and to Component sourcing (build or buy) (selection, stage 1); both cross a domain boundary inside the Technical Team. Component maintenance and release expects a component already in the maintained reusable set through Component intake, which the journey does not use.
7. **A Product Team's need.** The trigger includes a Product Team's need; no context-map row carries it into Automation & agent tooling, and no row carries the integration out to Product Teams except through Reusable frameworks & components ("frameworks, standard billing integration").
8. **Recording dependent teams.** "No capability keeps a record of which products depend on which model" (gap, stage 6). The integration's adopters are known only from the register.
9. **Role question, parked:** who holds the Agent tooling engineer role is a role question for the Management domain map's open questions.
