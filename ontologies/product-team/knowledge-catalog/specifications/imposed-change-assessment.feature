# id: pt:catalog/specification/imposed-change-assessment
# status: accepted
# version: 1.0.0
# steward: pt:role/product-engineer
# capability: pt:capability/imposed-change-assessment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 3); ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-053)
# Roles are from the Product Team graph (the Product engineer; accepted, approval round 4a). That AI helps and a person records rests on the mode decided in the open register (pt-053): AI-assisted.
# Not specified because undecided: what an assessment holds. The row is settled (open register 2, pt2-050).
Feature: Imposed change assessment
  Assessing what a change the team did not choose does to the product.

  # Product Evolution 3; pt-053.
  Scenario: An imposed change is assessed by Product engineering, with any binding date
    Given an imposed change has been received
    When the Product engineer records the assessment
    Then the assessment states what the change does to the product
    And it states any binding date the change carries

  # pt-053: AI-assisted.
  Scenario: AI may help but a person records the assessment
    Given an assessment has been drafted with AI's help
    And no person has recorded it
    Then no assessment is available to Roadmap prioritization

  Scenario: A change of meaning is also traced in Change impact tracing
    Given an imposed change changes the meaning of catalog entries
    When it is assessed
    Then its effect on those entries is traced in Change impact tracing

  # Roadmap prioritization contract, precondition 3.
  Scenario: The assessment reaches Roadmap prioritization and orders nothing
    Given an assessment has been recorded
    When it is passed to Roadmap prioritization
    Then Roadmap prioritization may propose an order for the change
    And the assessment itself puts the change in no order

  Scenario: Nothing is assessed for a change that was not received
    Given no imposed change has been received
    Then no assessment is recorded
