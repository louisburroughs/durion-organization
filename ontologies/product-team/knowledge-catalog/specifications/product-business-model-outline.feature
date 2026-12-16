# id: pt:catalog/specification/product-business-model-outline
# status: accepted
# version: 1.0.0
# steward: pt:role/venture-proposer
# capability: pt:capability/product-business-model-outline
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/domain-models/domain-map.md (Product Evolution: "New product & ontology proposals"; open questions 4 and 5);
#          ontologies/management/domain-models/context-map.md (section 2: the investment case is the one message to Capital planning);
#          ontologies/product-team/domain-models/journey-map.md ("Proposing a new product or ontology", stage 4);
#          ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode reason and its edges);
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-01; P-56; bss3-032);
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-051; P-36; C-08)
# Not specified because undecided: what an outline must contain beyond the form P-56 and P-36 give; what happens when
#          the product would not pay for itself; how the outline relates to the investment case. See Open questions in
#          capabilities/product-business-model-outline.md.
Feature: Product business model outline
  Setting out, as part of a new product proposal, how the proposed product would earn and
  what it would need before it pays for itself.

  Scenario: An approved outline becomes part of the venture proposal
    Given a venture proposal is being prepared for a new product idea
    And the assumptions the business model outline rests on have been stated
    When the Venture proposer approves the business model outline
    Then the outline states how the proposed product would earn and what it would need before it pays for itself
    And the outline is part of the venture proposal

  @proposed
  Scenario: An outline without owned assumptions is not approved
    Given earnings and funding needs have been modelled for a proposed product
    And the Venture proposer has not stated the assumptions the model rests on
    When the business model outline is brought for approval
    Then the business model outline is not approved

  @proposed
  Scenario: An outline that is not approved is not part of a proposal
    Given a business model outline has been drafted
    And the Venture proposer has not approved it
    When the venture proposal is assembled
    Then the drafted outline is not part of the venture proposal

  Scenario: The outline asks for no funding
    Given the Venture proposer has approved a business model outline
    When the venture proposal is submitted to Product portfolio management
    Then the outline is weighed in the venture decision
    And no funding is requested from Capital planning by the outline

  # Third open register P-01; fourth open register P-36 and C-08 (The Board, 11 December 2026). pt4-032.
  Scenario: The outline gives the costed model and sets no envelope
    Given the Venture proposer has approved a business model outline
    When the Management Team takes the investment decision on the venture
    Then the outline's statement of what the product needs before it pays for itself is the costed model the decision reads
    And the venture's envelope, time box and milestones are set in Product portfolio management, within the portfolio envelope
    And the outline sets no envelope, time box, milestone or review trigger

  # Third open register bss3-032; fourth open register pt4-051.
  Scenario: Pricing advice for the proposed product is asked for and never waited on
    Given a business model outline is being prepared
    When the team asks Business Support for pricing advice on the proposed product
    Then the request goes as proposed-product-pricing-advice-requested
    And the outline can be approved without the advice
