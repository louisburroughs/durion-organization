# id: pt:catalog/specification/customer-onboarding
# status: accepted
# version: 1.0.0
# steward: pt:role/onboarding-specialist
# capability: pt:capability/customer-onboarding
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode and mode reason, its edges);
#          ontologies/product-team/domain-models/domain-map.md (Customer onboarding & education; Decisions from review,
#          "Where does customer-specific setup sit when a new customer starts");
#          ontologies/product-team/domain-models/journey-map.md ("Expanding an existing customer account", stages 3 to 6;
#          "Onboarding a new customer", stages 1 to 7; "Preparing a new customer's environment", stages 1 and 6);
#          pt:catalog/policy/customer-specific-setup-led-in-customer-onboarding-education;
#          pt:catalog/contract/customer-environment-and-data-migration (guarantee 2);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 1 and 2;
#          Go-to-Market 15; Product Development 9 and 10);
#          ontologies/management/domain-models/reviews/open-register/register-product-team.md (pt-079)
# Not specified because undecided: how the agreed terms reach Customer onboarding & education.
#          See Open questions in capabilities/customer-onboarding.md.
Feature: Customer onboarding
  Taking a customer from agreed terms to first productive use of the product, leading the customer-specific setup.

  Scenario: The setup a customer's agreed terms call for is planned and asked of where it is done
    Given a customer has agreed terms that call for customer-specific setup, as a new account or as a subscription expanded on agreed terms
    When the Onboarding specialist records the onboarding plan and the setup requirements
    Then the environment and the data migration the setup calls for are asked of DevOps
    And the integrations the setup calls for are asked of Product engineering

  Scenario: Customer-specific setup is led in Customer onboarding and done where each part sits
    Given the setup requirements for a customer have been recorded
    When the customer's environment is to be set up, its data migrated or an integration built
    Then that part is done in DevOps or in Product engineering, and not in Customer onboarding & education
    And the configuration of the product for the customer is done in Customer onboarding & education

  Scenario: A setup is not put to the customer for acceptance until every part has been handed back
    Given a part of the setup asked of DevOps or Product engineering has not been handed back, or the Delivery engineer has not approved the migration result
    When the setup is to be put to the customer for acceptance
    Then it is not put to the customer

  Scenario: Contact with the customer's people is led and arranged in onboarding
    Given the setup calls for contact with the customer's people
    When work in Product engineering or DevOps needs to reach them
    Then the contact is led and arranged in Customer onboarding & education
    And the connection to the customer's systems is made in Product engineering, on its own row through an anti-corruption layer

  Scenario: An integration is handed back only after it is deployed
    Given Product engineering has built an integration the setup asked for
    When the integration is to be handed back
    Then the Product engineer role has approved it and DevOps has deployed it through Release deployment
    And until then it is not counted as handed back and the setup is not put to the customer for acceptance

  Scenario: Onboarding agrees no terms
    Given a customer is being onboarded
    When the customer asks for something its agreed terms do not cover
    Then it is not set up and no terms are agreed or changed
    And the request is brought to the Customer success partner

  Scenario: The training a setup calls for is passed to customer training once the setup is accepted
    Given the onboarding plan for a customer calls for training of the customer's users
    When the customer has accepted the setup
    Then the training need is passed to Customer training delivery
    And no training on the setup is given before the setup is accepted

  Scenario: Acceptance criteria are agreed with the customer when setup starts
    Given a customer has agreed terms that call for customer-specific setup
    When the Onboarding specialist records the onboarding plan and the setup requirements
    Then the criteria the customer will accept the setup against are agreed with the customer and recorded with the plan

  Scenario: The customer accepts the setup by signing it off against the agreed criteria
    Given every part of the setup has been handed back and the setup has been put to the customer
    When the customer signs the setup off against the acceptance criteria agreed when setup started
    Then the setup is recorded as accepted

  Scenario: A first non-acceptance returns the setup with a defect list
    Given the setup has been put to the customer for acceptance for the first time
    When the customer does not accept it
    Then the setup is returned with a defect list of where it falls short of the agreed criteria
    And it is put to the customer again once the defects are dealt with

  Scenario: A second refusal goes to Customer success & accounts for a remedy
    Given the setup was returned once with a defect list and has been put to the customer again
    When the customer refuses it a second time
    Then the matter goes to Customer success & accounts for a remedy
    And no remedy is decided in Customer onboarding & education

  Scenario: Onboarding of a new customer ends at acceptance and first training
    Given a new customer has accepted its setup
    When its users have had their first training
    Then onboarding is recorded as ended
    And the ongoing relationship sits with Customer success & accounts

  Scenario: Only an expansion that needs setup goes through it, on a request from Customer success & accounts
    Given an existing customer's subscription has been expanded on agreed terms
    When the expansion needs new configuration, data migration or integration
    Then the setup is asked of Customer onboarding & education from Customer success & accounts
    And the Onboarding specialist confirms the scope before the setup is planned

  Scenario: An expansion that needs no setup does not pass through onboarding
    Given an existing customer's subscription has been expanded on agreed terms
    When the expansion needs no new configuration, data migration or integration
    Then no setup is planned for it
    And the customer stays with Customer success & accounts
