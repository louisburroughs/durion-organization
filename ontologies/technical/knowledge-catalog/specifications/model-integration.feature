# id: tech:catalog/specification/model-integration
# status: accepted
# version: 1.0.0
# steward: tech:role/agent-tooling-engineer
# capability: tech:capability/model-integration
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Automation & agent tooling; purpose rules "Practices
#          and tooling, not execution" and "Demonstrate, don't police"; scope decision "Production operations"),
#          ontologies/technical/domain-models/context-map.md (section 3, AI model providers, anti-corruption layer;
#          section 4, Business Support, "access requests"),
#          ontologies/technical/domain-models/journey-map.md (Providing a model integration),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason),
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1, 7 and 8)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions,
#        tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
# Not covered, because undecided: which data classes may be sent to an AI model provider; what a provider and model
# are selected against; what happens when the provider cannot be reached; which integrations the team agrees are
# shared components products embed; how a Product Team's need arrives. See Open questions in
# capabilities/model-integration.md.
Feature: Model integration

  Scenario: An integration reaches the provider's model only through an anti-corruption layer
    Given a provider and a model have been selected for a recommended agent framework
    And sandbox access to the provider has been granted through Access provisioning
    When the integration is built
    Then the provider's model and API are reached only through an anti-corruption layer
    And the integration is built and tested in the Technical Team's tools-development sandbox and not in production

  Scenario: A drafted integration is not available until the Agent tooling engineer approves it
    Given an integration and its anti-corruption layer have been drafted with AI
    And the Agent tooling engineer has not approved the draft
    When a team asks for the integration
    Then the integration is not available for release and registration
    And no team depends on the draft

  Scenario: A declined draft does not stand
    Given the Agent tooling engineer has declined a drafted integration
    When the decline is recorded
    Then the draft is not available for release and registration
    And an integration approved earlier is unchanged

  Scenario: An approved integration goes on to release and registration and binds no team
    Given the Agent tooling engineer has approved a drafted integration
    When the approval is recorded
    Then the integration is available for release and registration
    And no Product Team is required to adopt it

  Scenario: The integration does not decide which data may be sent to the provider
    Given an integration with an AI model provider is being built
    When it is needed which data classes may be sent to the provider
    Then the integration does not decide them
    And they are taken from Business Support's policies

  Scenario: The integration is built on the Technical Team's own account under Procurement's shared contract
    Given the Management Team's Procurement holds a shared contract with the AI model provider
    When the Technical Team needs access to the provider for its sandboxes
    Then it uses its own account under that shared contract
    And the integration holds no contract with the provider and no other team's account

  Scenario: A failed validation or packaging withdraws the approval
    Given the Agent tooling engineer has approved an integration's build and release
    When a later validation or packaging of it fails
    Then the approval is withdrawn
    And the integration is not available as released

  Scenario: A released version is entered in the one register
    Given the Agent tooling engineer has approved the release of an integration
    When it is released
    Then the version is entered in the one register of recommendations and adoptions, with the teams that adopt it
