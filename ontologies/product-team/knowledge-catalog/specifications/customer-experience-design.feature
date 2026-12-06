# id: pt:catalog/specification/customer-experience-design
# status: draft
# steward: TBD
# capability: pt:capability/customer-experience-design
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason, role edges),
#          ontologies/product-team/domain-models/journey-map.md (Designing the customer experience, stages 1 to 5;
#          Keeping the product's design system and accessibility current, stages 4 and 5),
#          pt:catalog/contract/customer-need-synthesis, pt:catalog/contract/consensus-decision-making
# rules: pt:catalog/invariant/consensus-not-voting, pt:catalog/policy/team-designs-its-own-product
# Not covered, because undecided: what follows a difference between an interface change and the agreed
# customer experience design; aligning when no design is agreed; what a design and plan contain.
# See Open questions in capabilities/customer-experience-design.md.
Feature: Customer experience design

  Scenario: The design is drafted from stated customer needs and support measures
    Given stated customer needs are available from Customer feedback & discovery
    And support performance measures are available from Customer support
    When the Customer success partner has a customer experience design and improvement plan drafted
    Then the draft sets out the intended experience across onboarding, support, account reviews and renewal
    And it is available for the team's agreement

  Scenario: A drafted design does not stand until the team agrees it by consensus
    Given a customer experience design and improvement plan have been drafted
    And the team has not agreed them by consensus
    When they are to be carried into support, onboarding and success
    Then they are not the team's design and are not carried
    And no vote or tie-breaker makes them the team's

  Scenario: An agreed design is carried into support, onboarding and success
    Given the team has agreed a customer experience design and improvement plan by consensus
    When the Customer success partner records them as agreed
    Then they are available to Customer support, Customer onboarding & education and Customer success & accounts to deliver

  Scenario: An interface change is aligned with the agreed customer experience
    Given the team has an agreed customer experience design
    And the product's design system or interface has been updated
    When the Customer success partner and the Product designer align the change with the agreed design
    Then the alignment is recorded with any differences found
    And the product's interface is not designed or changed here
