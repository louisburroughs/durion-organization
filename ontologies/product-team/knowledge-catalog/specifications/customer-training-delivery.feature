# id: pt:catalog/specification/customer-training-delivery
# status: draft
# steward: TBD
# capability: pt:capability/customer-training-delivery
# sources: ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode, secondary mode and mode reason, its edges);
#          ontologies/product-team/domain-models/domain-map.md (Customer onboarding & education; Decisions from review);
#          ontologies/product-team/domain-models/journey-map.md ("Expanding an existing customer account", stage 5;
#          "Designing and delivering customer training", stages 1 to 3; "Onboarding a new customer", stage 7);
#          pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge
# Not specified because undecided: who checks the accessibility of training; whether a record is kept of who was
#          trained; how training reaches customers; whether course material passes the disclosure gate or publishes
#          catalog content; whether training must be covered by the agreed terms. See Open questions in
#          capabilities/customer-training-delivery.md.
Feature: Customer training delivery
  Designing and delivering the training customers learn the product from.

  Scenario: Training for a stated need describes the product only in the published language
    Given a training need has been stated
    And the approved catalog is available to Customer onboarding & education as the published language
    When the Education content author designs the training
    Then it uses only meaning from the approved catalog
    And evidence, a proposal or a draft entry is not taught as what the product does

  Scenario: Course material is used only once the Education content author approves it
    Given course material has been drafted for a training need
    And the Education content author has not approved it
    When the material is to be used to train customers
    Then it is not used

  Scenario: Declined course material does not stand
    Given course material has been drafted for a training need
    When the Education content author declines it
    Then the draft does not stand
    And any course material approved earlier for the same need stays as it was

  Scenario: Training is delivered by a person from approved course material
    Given course material for a training need has been approved
    When the training is delivered to the customer's users
    Then it is led by the Education content author or the Onboarding specialist
    And it is given from the approved course material
