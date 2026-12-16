# id: tech:catalog/specification/billing-service-sourcing
# status: accepted
# version: 1.0.0
# steward: tech:role/sourcing-analyst
# capability: tech:capability/billing-service-sourcing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Component sourcing (build or buy); scope decision
#          "Billing"; Decisions from review, "Billing component"),
#          ontologies/technical/domain-models/context-map.md (Management Team, "billing requirements ⇄ standard
#          billing service"),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, "Is the standard billing
#          service part of the finance system?"),
#          ontologies/technical/domain-models/journey-map.md (Sourcing and integrating the standard billing service),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 15)
# rules: tech:catalog/policy/one-standard-billing-service-for-every-product,
#        tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement,
#        tech:catalog/policy/engineering-principles-architecture (EP-ARC-10)
# Not covered, because undecided: which part of choosing the provider is decided here and which in Shared
# vendor selection; what the billing requirements hold and
# what is handed back to Revenue collection & billing operations, and when; whose agreement the choice needs;
# which states' and provinces' sales-tax handling the provider must support; whether the security check comes
# before or after selection. See Open questions in capabilities/billing-service-sourcing.md.
Feature: Billing service sourcing

  @proposed
  Scenario: Candidate billing services are set against the billing requirements and the result is decided by the Sourcing analyst
    Given the Management Team's billing requirements are stated
    And candidate billing services have been compared against them, with the Component maintainer's view of integration feasibility
    When the Sourcing analyst decides the billing sourcing result
    Then the billing sourcing result is recorded in Component sourcing
    And the provider is selected and handed over for contracting in Shared vendor selection

  Scenario: No billing service is sourced before the billing requirements are stated
    Given the Management Team's billing requirements are not stated
    When a billing service is to be sourced
    Then no billing sourcing result is recorded
    And the billing requirements are asked for from Revenue collection & billing operations

  @proposed
  Scenario: A comparison of billing services is not a result until the Sourcing analyst has decided
    Given a comparison of candidate billing services has been prepared with AI
    When the Sourcing analyst has not decided
    Then no billing sourcing result stands
    And no standard billing service is made known to Revenue collection & billing operations

  Scenario: A second billing service is not sourced for one product
    Given a standard billing service has been sourced for every product
    When a billing service of its own is asked for one product
    Then no second billing service is sourced
    And the product uses the one standard billing service

  Scenario: Sourcing the billing service holds no contract and runs no billing
    Given the standard billing service has been sourced
    When the contract with the provider is held and the service is configured and run
    Then the contract is held and the relationship owned in Procurement
    And the configuration and data of the service sit in Revenue collection & billing operations
    And the Technical Team runs no billing and collects no revenue

  Scenario: The billing service is sourced as a bought product
    Given the Management Team's billing requirements are stated
    When candidate billing services are compared
    Then only bought products are compared
    And building the billing service is not weighed in Build-or-buy evaluation
    And subscriptions are put in place in Pricing & subscriptions
    And a non-payment stop is carried out in the billing service by Revenue collection & billing operations
