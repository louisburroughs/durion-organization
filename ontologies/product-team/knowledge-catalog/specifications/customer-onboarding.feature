# id: pt:catalog/specification/customer-onboarding
# status: draft
# steward: TBD
# capability: pt:capability/customer-onboarding
# sources: ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode and mode reason, its edges);
#          ontologies/product-team/domain-models/domain-map.md (Customer onboarding & education; Decisions from review,
#          "Where does customer-specific setup sit when a new customer starts");
#          ontologies/product-team/domain-models/journey-map.md ("Expanding an existing customer account", stages 3 to 5;
#          "Onboarding a new customer", stages 1 to 7; "Preparing a new customer's environment", stages 1 and 6);
#          pt:catalog/policy/customer-specific-setup-led-in-customer-onboarding-education;
#          pt:catalog/contract/customer-environment-and-data-migration (guarantee 2)
# Not specified because undecided: what customer acceptance requires and what follows when the customer does not
#          accept; whether every expansion calls for additional setup and who decides; when onboarding ends and passes
#          to Customer success & accounts; how the agreed terms reach Customer onboarding & education.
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

  Scenario: Onboarding agrees no terms
    Given a customer is being onboarded
    When the customer asks for something its agreed terms do not cover
    Then it is not set up and no terms are agreed or changed
    And the request is brought to the Customer success partner

  Scenario: The training a setup calls for is passed to customer training
    Given the onboarding plan for a customer calls for training of the customer's users
    When the Onboarding specialist records the plan
    Then the training need is passed to Customer training delivery
