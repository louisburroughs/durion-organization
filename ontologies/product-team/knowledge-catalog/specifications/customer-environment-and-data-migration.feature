# id: pt:catalog/specification/customer-environment-and-data-migration
# status: accepted
# version: 1.0.0
# steward: pt:role/delivery-engineer
# capability: pt:capability/customer-environment-and-data-migration
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; bss:catalog/policy/access-follows-access-policy; ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 1)
# Roles are from the Product Team graph (accepted, approval round 4a). No times or thresholds are stated because none is recorded.
# The approval by the Delivery engineer rests on the graph's candidate mode (AI-led and human-approved) and its reason.
# Not specified because undecided: the data handling rules for migrated customer data.
# Settled since: a failed or declined migration (third open register pt3-047); customer user accounts at setup (fourth open
#          register pt4-060); how long an unaccepted environment is kept (P-18, The Board, 11 December 2026; draft, needs evidence).
# Not specified here because settled elsewhere: a team vendor's exit, whose data recovery is Vendor data recovery
#          (Product Development 11; open register 2, pt2-051); this capability is no longer used by pt:journey/team-vendor-exit.
Feature: Customer environment and data migration
  Setting up a new customer's environment in the product and migrating the
  customer's data into it as part of customer-specific setup.

  # Journey: pt:journey/customer-environment-setup, stages 1 to 3 and 6. Context map: Customer onboarding & education to DevOps.
  Scenario: A new customer's environment is set up, its data migrated and the result handed back for acceptance
    Given Customer onboarding has stated the customer-specific setup a new customer needs
    When the customer's environment is set up and the customer's data is migrated into it
    And the Delivery engineer approves the result
    Then the environment with the migrated data is handed back to Customer onboarding for the customer's acceptance

  # Graph, mode reason: "a role approves the result because each customer's data differs".
  Scenario: A migration result is not handed back until the Delivery engineer has approved it
    Given a customer's environment has been set up and its data migrated
    And the Delivery engineer has not approved the result
    Then the environment is not handed back for the customer's acceptance
    When the Delivery engineer declines the result
    Then the result does not stand and nothing is handed back

  # Decisions from review: "Where does customer-specific setup sit when a new customer starts?"
  Scenario: The setup is led, and accepted by the customer, in Customer onboarding and not here
    Given a customer's environment with its migrated data has been handed back
    Then the customer's acceptance of the setup is led by the Onboarding specialist
    And Customer environment and data migration records no acceptance by the customer
    And the integrations the customer needs are built in Product engineering

  # Rule: bss policies/access-follows-access-policy. Journey: pt:journey/customer-environment-setup, stage 2.
  Scenario: Access to a customer's environment is not granted here
    Given a customer's environment has been set up
    When a Durion person needs access to it
    Then no access is granted to that person within Customer environment and data migration

  # Fourth open register pt4-060; contract guarantee 9.
  Scenario: The customer's own user accounts are created here at setup
    Given Customer onboarding has stated the customer-specific setup a new customer needs
    When the customer's environment is set up
    Then the customer's own user accounts are created in Customer environment and data migration under Business Support's security policy
    And Identity & access management is asked only for Durion people's access to the customer's environment

  # Third open register pt3-047 (failed-migration-or-unaccepted-setup); contract guarantee 8.
  Scenario: A failed or declined migration is rolled back and nothing goes live
    Given a customer's data is being migrated into its new environment
    When the migration fails part-way or the Delivery engineer declines its result
    Then the migration is rolled back
    And nothing goes live for the customer
    And the next step with the customer stays in Customer onboarding & education

  # P-18 option A (The Board, 11 December 2026; draft, needs evidence); P-53 as Backup and restore operation states it; contract guarantee 10.
  Scenario: An unaccepted environment is disposed of 30 days after the failure or decline
    Given a migration has failed or been declined and the failure or decline is recorded
    And the customer has not asked in writing to retry
    When 30 days have passed since the failure or decline was recorded
    And a fresh legal-hold check shows no hold covers the environment or its data
    Then the environment and any customer data copied into it are disposed of by P-53's method

  Scenario: A written request to retry keeps the environment for no more than 90 days in all
    Given a migration has failed or been declined and the failure or decline is recorded
    And the customer has asked in writing to retry
    Then the environment may be kept until the retry
    But it is not kept for more than 90 days in all from the failure or decline

  # Product Team decisions-steward-survey.md, Customer Experience 1: a non-acceptance returns setup with a defect list;
  # a second refusal goes to Customer success & accounts for a remedy.
  Scenario: A setup the customer does not accept returns with a defect list
    Given a customer's environment with its migrated data has been handed back for acceptance
    When the customer does not accept the setup
    Then the setup returns from Customer onboarding with a defect list
    And the defects are corrected and the result is handed back only once the Delivery engineer has approved it again
    When the customer refuses the setup a second time
    Then the refusal goes to Customer success & accounts for a remedy and is not handled in Customer environment and data migration
