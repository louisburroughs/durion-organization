# id: pt:catalog/specification/product-business-model-outline
# status: draft
# steward: TBD
# capability: pt:capability/product-business-model-outline
# sources: ontologies/product-team/domain-models/domain-map.md (Product Evolution: "New product & ontology proposals"; open questions 4 and 5);
#          ontologies/management/domain-models/context-map.md (section 2: the investment case is the one message to Capital planning);
#          ontologies/product-team/domain-models/journey-map.md ("Proposing a new product or ontology", stage 4);
#          ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode reason and its edges)
# Not specified because undecided: what an outline must contain; how a product that is not yet profitable is
#          funded; what happens when the product would not pay for itself; how the outline relates to the
#          investment case. See Open questions in capabilities/product-business-model-outline.md.
Feature: Product business model outline
  Setting out, as part of a new product proposal, how the proposed product would earn and
  what it would need before it pays for itself.

  Scenario: An approved outline becomes part of the venture proposal
    Given a venture proposal is being prepared for a new product idea
    And the assumptions the business model outline rests on have been stated
    When the Venture proposer approves the business model outline
    Then the outline states how the proposed product would earn and what it would need before it pays for itself
    And the outline is part of the venture proposal

  Scenario: An outline without owned assumptions is not approved
    Given earnings and funding needs have been modelled for a proposed product
    And the Venture proposer has not stated the assumptions the model rests on
    When the business model outline is brought for approval
    Then the business model outline is not approved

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
