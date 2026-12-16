# id: pt:catalog/specification/opportunity-assessment
# status: accepted
# version: 1.0.0
# steward: pt:role/venture-proposer
# capability: pt:capability/opportunity-assessment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/domain-models/domain-map.md (Product Evolution: "Product roadmap & improvement",
#          "New product & ontology proposals"; open question 5);
#          ontologies/product-team/domain-models/context-map.md ("Local innovation | New product & ontology proposals | new product ideas");
#          ontologies/product-team/domain-models/journey-map.md ("Proposing a new product or ontology", stages 1 and 2);
#          ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode and mode reason);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 1, 7, 8 and 9)
# Not specified because undecided: what an assessment must contain beyond evidence of customer needs; what happens
#          to an idea within the existing scope or within another team's product. Incubation criteria are set per
#          venture at authorization, not here (fourth open register P-36, C-08).
#          See Open questions in capabilities/opportunity-assessment.md.
Feature: Opportunity assessment
  Assembling the case for a new product idea, including who it serves and why it falls
  outside the existing product's scope.

  Scenario: An approved opportunity assessment supports a proposal
    Given a new product idea has been taken up in New product & ontology proposals
    And the case for the idea has been assembled, stating who the product would serve and why it falls outside the existing product's scope
    And the case carries evidence of customer needs with its basis stated
    When the Venture proposer approves the opportunity assessment
    Then the opportunity assessment can support a venture proposal

  Scenario: An assessment that is not approved supports no proposal
    Given the case for a new product idea has been assembled
    And the Venture proposer has not approved the claims about who the product would serve
    When the opportunity assessment is asked for to support a venture proposal
    Then the opportunity assessment does not support the proposal

  Scenario: An assessment without evidence of customer needs is not approved
    Given the case for a new product idea has been assembled
    And it carries no evidence of customer needs, from discovery research or from feedback already held, with its basis stated
    When the opportunity assessment is to be approved
    Then it is not approved and supports no venture proposal

  Scenario: A market study is used where one exists but is not a condition
    Given the case for a new product idea carries evidence of customer needs with its basis stated
    And no study of the new market has been made in Marketing
    When the Venture proposer approves the opportunity assessment
    Then the opportunity assessment can support a venture proposal

  Scenario: An idea from a customer need or a scope review is assessed without a referral
    Given an idea for a new product came from a customer need or a scope review
    And the idea has been taken up in New product & ontology proposals without passing through New product idea referral
    When its case is assembled
    Then the opportunity assessment can be prepared for it

  Scenario: An idea within the existing product's scope is not assessed as a new product
    Given a new product idea has been taken up in New product & ontology proposals
    When the assessment finds that the idea falls within the existing product's scope
    Then no opportunity assessment for a venture proposal is approved for the idea

  Scenario: An opportunity assessment authorizes nothing
    Given the Venture proposer has approved an opportunity assessment
    When the Product Team considers starting work on the new product
    Then the venture is not authorized by the opportunity assessment
    And the decision whether to authorize a new venture remains with the Management Team
