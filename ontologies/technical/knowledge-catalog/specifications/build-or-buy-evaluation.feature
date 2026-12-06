# id: tech:catalog/specification/build-or-buy-evaluation
# status: draft
# steward: TBD
# capability: tech:capability/build-or-buy-evaluation
# sources: ontologies/technical/domain-models/domain-map.md (Component sourcing (build or buy); purpose,
#          "Demonstrate, don't police"),
#          ontologies/technical/domain-models/context-map.md (Component sourcing to Reusable frameworks &
#          components, "sourced or built components"),
#          ontologies/technical/domain-models/journey-map.md (Deciding to build or buy a technical component),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate roles and mode)
# rules: mgmt:catalog/policy/corporate-buying-sits-in-procurement,
#        tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
# Not covered, because undecided: whether the outcome is a decision or a recommendation that needs agreement
# elsewhere when money is spent; who buys a component sourced for shared use; what the options are weighed
# against; whether building the billing service is still weighed; what a Product Team or Business Support
# asks of this capability for a team's own purchase. See Open questions in capabilities/build-or-buy-evaluation.md.
Feature: Build-or-buy evaluation

  Scenario: The Sourcing analyst decides whether a technical component is sourced or built
    Given a need for a technical component is stated
    And the options to source and to build have been compared, with the Component maintainer's estimate of build and upkeep effort and the Reference architect's view of fit with the reference architectures
    When the Sourcing analyst decides whether the component is to be sourced or built
    Then the build-or-buy outcome is recorded in Component sourcing with the options compared
    And the outcome is known in Reusable frameworks & components, where the sourced or built component is to go

  Scenario: A comparison of options is not an outcome until the Sourcing analyst has decided
    Given a comparison of the options has been prepared with AI
    When the Sourcing analyst has not decided
    Then no build-or-buy outcome stands
    And nothing is sourced or built on the comparison

  Scenario: Evaluating buys nothing and holds no contract
    Given a build-or-buy outcome says the component is to be sourced
    When the component is bought or a contract for it is made
    Then nothing is bought and no contract is drafted, signed or held in Component sourcing

  Scenario: A build-or-buy outcome obliges no Product Team to adopt the component
    Given a build-or-buy outcome is recorded for a component
    And the component is not required by a standard the Management Team's Standards subdomain has approved
    When a Product Team chooses a different component for its own product
    Then the Product Team's choice stands
    And the build-or-buy outcome is unchanged
