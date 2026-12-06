# id: pt:catalog/specification/customer-integration-building
# status: draft
# steward: TBD
# capability: pt:capability/customer-integration-building
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/contract/customer-environment-and-data-migration; bss:catalog/policy/access-follows-access-policy
# Roles are candidates from the Product Team graph. No times or thresholds are stated because none is recorded.
# The approval by the Product engineer rests on the graph's candidate mode (AI-led and human-approved) and its reason.
# Not specified because undecided: how Product engineering deals with the customer's technical people and systems;
#          the data handling rules for customer data an integration carries; an integration that cannot be built or
#          that the customer does not accept; whether a built integration goes through Release deployment before the
#          hand-back, and who runs it afterwards.
Feature: Customer integration building
  Building the integrations that a new customer's customer-specific setup
  calls for.

  # Journey: pt:journey/customer-environment-setup, stages 1, 2, 4 and 6. Context map: Customer onboarding & education to Product engineering.
  Scenario: The integrations a new customer's setup needs are built and handed back for acceptance
    Given Customer onboarding has stated which integrations the customer-specific setup needs
    And the customer's environment the integrations run in has been provided in DevOps
    When the integrations are built
    And the Product engineer approves them
    Then the integrations are handed back to Customer onboarding as part of the setup for the customer's acceptance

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
    And it sets up no environment, migrates no data and deploys nothing to production

  # Rule: bss policies/access-follows-access-policy.
  Scenario: Access to a customer's environment is not granted here
    Given an integration needs access to the customer's environment
    Then no access is granted within Customer integration building
    And the access is asked for in Identity & access management
