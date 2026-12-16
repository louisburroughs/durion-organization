# id: pt:catalog/specification/customer-integration-building
# status: accepted
# version: 1.0.0
# steward: pt:role/product-engineer
# capability: pt:capability/customer-integration-building
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/contract/customer-environment-and-data-migration; bss:catalog/policy/access-follows-access-policy; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 9, 10)
# Roles are from the Product Team graph (accepted, approval round 4a). No times or thresholds are stated because none is recorded.
# The approval by the Product engineer rests on Product Development 9.
# Not specified because undecided: the data handling rules for customer data an integration carries.
# Settled: an integration that cannot be built or is not accepted changes nothing in production; Customer onboarding &
#          education decides with the customer what follows (third open register pt3-047; contract guarantee 8; last scenario).
Feature: Customer integration building
  Building the integrations that a new customer's customer-specific setup
  calls for.

  # Journey: pt:journey/customer-environment-setup, stages 1, 2, 4 and 6. Context map: Customer onboarding & education to Product engineering;
  # Product Team decisions-steward-survey.md, Product Development 9.
  Scenario: The integrations a new customer's setup needs are built and handed back for acceptance
    Given Customer onboarding has stated which integrations the customer-specific setup needs
    And the customer's environment the integrations run in has been provided in DevOps
    When the integrations are built
    And the Product engineer approves them
    And DevOps has deployed them through Release deployment
    Then the integrations are handed back to Customer onboarding as part of the setup for the customer's acceptance
    And DevOps runs them and SRE supports them like the rest of the product

  # Product Team decisions-steward-survey.md, Product Development 9.
  Scenario: An approved integration not yet deployed is not handed back
    Given the Product engineer has approved an integration for a new customer's setup
    And it has not been deployed through Release deployment
    Then it is not handed back for the customer's acceptance

  # Product Team decisions-steward-survey.md, Product Development 10.
  Scenario: The customer's people are reached through Customer onboarding & education and its systems through an anti-corruption layer
    Given an integration needs contact with the customer's technical people
    Then Customer onboarding & education leads and arranges the contact
    When the integration connects to the customer's systems
    Then it connects through an anti-corruption layer on Product engineering's own external-party row

  # Graph, mode reason: "AI builds the integration to the contract; a role approves it".
  Scenario: An integration is not handed back until the Product engineer has approved it
    Given an integration for a new customer's setup has been built
    And the Product engineer has not approved it
    Then the integration is not handed back for the customer's acceptance
    When the Product engineer declines it
    Then the integration does not stand and nothing is handed back

  # Graph edges of the capability: Customer onboarding & education states the integrations; DevOps provides the environment.
  Scenario: No integration is built before the setup states it
    Given Customer onboarding has not stated which integrations the setup needs
    Then no integration is built for the customer

  # Decisions from review: "Where does customer-specific setup sit when a new customer starts?" Context map: Product engineering to DevOps, releases.
  Scenario: The setup, the environment, the customer's acceptance and deployment sit elsewhere
    Given integrations for a new customer's setup have been handed back
    Then the customer's acceptance of the setup is led by the Onboarding specialist
    And Customer integration building records no acceptance by the customer
    And it sets up no environment, migrates no data and deploys nothing to production itself

  # Rule: bss policies/access-follows-access-policy.
  Scenario: Access to a customer's environment is not granted here
    Given an integration needs access to the customer's environment
    Then no access is granted within Customer integration building
    And the access is asked for in Identity & access management

  # Third open register pt3-047 (integration-unbuildable-or-unaccepted); contract guarantee 8.
  Scenario: An integration that cannot be built or is not accepted changes nothing in production
    Given the customer's setup calls for an integration
    When the integration cannot be built, or the customer does not accept it
    Then nothing is released or changed in production for it
    And that it could not be built, or was not accepted, is reported back to Customer onboarding & education
    And Customer onboarding & education decides with the customer what follows
