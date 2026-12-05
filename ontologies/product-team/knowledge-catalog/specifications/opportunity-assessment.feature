# id: pt:catalog/specification/opportunity-assessment
# status: draft
# steward: TBD
# capability: pt:capability/opportunity-assessment
# sources: ontologies/product-team/domain-models/domain-map.md (Product Evolution: "Product roadmap & improvement",
#          "New product & ontology proposals"; open question 5);
#          ontologies/product-team/domain-models/context-map.md ("Local innovation | New product & ontology proposals | new product ideas");
#          ontologies/product-team/domain-models/journey-map.md ("Proposing a new product or ontology", stages 1 and 2);
#          ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode and mode reason)
# Not specified because undecided: what an assessment must contain (incubation criteria); how an idea that was
#          not referred from Local innovation arrives; what happens to an idea within the existing scope or
#          within another team's product; whether the team agrees the assessment by consensus.
#          See Open questions in capabilities/opportunity-assessment.md.
Feature: Opportunity assessment
  Assembling the case for a new product idea, including who it serves and why it falls
  outside the existing product's scope.

  Scenario: An approved opportunity assessment supports a proposal
    Given a new product idea has been referred to New product & ontology proposals
    And the case for the idea has been assembled, stating who the product would serve and why it falls outside the existing product's scope
    When the Venture proposer approves the opportunity assessment
    Then the opportunity assessment can support a venture proposal

  Scenario: An assessment that is not approved supports no proposal
    Given the case for a new product idea has been assembled
    And the Venture proposer has not approved the claims about who the product would serve
    When the opportunity assessment is asked for to support a venture proposal
    Then the opportunity assessment does not support the proposal

  Scenario: An idea within the existing product's scope is not assessed as a new product
    Given a new product idea has been referred to New product & ontology proposals
    When the assessment finds that the idea falls within the existing product's scope
    Then no opportunity assessment for a venture proposal is approved for the idea

  Scenario: An opportunity assessment authorizes nothing
    Given the Venture proposer has approved an opportunity assessment
    When the Product Team considers starting work on the new product
    Then the venture is not authorized by the opportunity assessment
    And the decision whether to authorize a new venture remains with the Management Team
