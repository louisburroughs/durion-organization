# id: pt:catalog/specification/customer-training-delivery
# status: accepted
# version: 1.0.0
# steward: pt:role/education-content-author
# capability: pt:capability/customer-training-delivery
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 3 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode, secondary mode and mode reason, its edges);
#          ontologies/product-team/domain-models/domain-map.md (Customer onboarding & education; Decisions from review);
#          ontologies/product-team/domain-models/journey-map.md ("Expanding an existing customer account", stage 6;
#          "Designing and delivering customer training", stages 1 to 3; "Onboarding a new customer", stage 7);
#          pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge;
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 1, 2 and 11);
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-108)
# Not specified because undecided: the legal standard that binds the accessibility of training
#          (the guidance comes from the Technical Team, Customer Experience 11); whether a record is kept of who was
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

  @proposed
  Scenario: Course material is used only once the Education content author approves it
    Given course material has been drafted for a training need
    And the Education content author has not approved it
    When the material is to be used to train customers
    Then it is not used

  @proposed
  Scenario: Declined course material does not stand
    Given course material has been drafted for a training need
    When the Education content author declines it
    Then the draft does not stand
    And any course material approved earlier for the same need stays as it was

  @proposed
  Scenario: Training is delivered by a person from approved course material
    Given course material for a training need has been approved
    When the training is delivered to the customer's users
    Then it is led by the Education content author or the Onboarding specialist
    And it is given from the approved course material

  Scenario: Course material is approved only after the accessibility check
    Given course material has been drafted for a training need
    And the accessibility check with the Technical Team's accessibility practice guidance has not passed
    When the Education content author is to approve the material
    Then it is not approved
    And it is not released to customers before launch readiness

  Scenario: Training on a setup follows the customer's acceptance
    Given a customer's setup, for a new customer or for an expansion, calls for training of its users
    And the customer has not yet accepted the setup
    When training on the setup is to be given
    Then it is not given until the customer has accepted the setup
