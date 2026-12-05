# id: pt:catalog/specification/new-product-idea-referral
# status: draft
# steward: TBD
# capability: pt:capability/new-product-idea-referral
# sources: ontologies/product-team/domain-models/domain-map.md (Product Evolution: "Product roadmap & improvement",
#          "Local innovation", "New product & ontology proposals");
#          ontologies/product-team/domain-models/context-map.md ("Local innovation | New product & ontology proposals | new product ideas");
#          ontologies/product-team/domain-models/journey-map.md ("Proposing a new product or ontology", stage 1);
#          ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode and mode reason)
# Not specified because undecided: how an idea from a customer need or a scope review arrives; whether the
#          Venture proposer may decline to take a referred idea up; where the line of the existing product's
#          scope falls; what a referral must contain; what happens to an innovation within the existing scope
#          or within another team's product; whether the innovation is also shared with the Technical Team;
#          whether the team agrees a referral by consensus; whether a local trial must come first.
#          See Open questions in capabilities/new-product-idea-referral.md.
Feature: New product idea referral
  Passing innovations that point beyond the product's existing scope on as new product ideas.

  Scenario: An innovation the Innovation liaison decides to pass on becomes a new product idea
    Given an innovation held in Local innovation points beyond the existing product's scope
    And a referral of the innovation has been drafted
    When the Innovation liaison approves the referral
    Then the new product idea is with New product & ontology proposals
    And the Venture proposer can take it in as a candidate new product proposal

  Scenario: A referral that is not approved passes nothing on
    Given a referral of an innovation has been drafted
    And the Innovation liaison has not approved the referral
    When the new product idea is asked for in New product & ontology proposals
    Then no new product idea has been referred

  Scenario: An innovation within the existing product's scope is not referred as a new product idea
    Given an innovation held in Local innovation
    When the innovation is found to fall within the existing product's scope
    Then the innovation is not passed on as a new product idea

  Scenario: A referral proposes and authorizes nothing
    Given the Innovation liaison has approved the referral of a new product idea
    When the Product Team considers starting work on a new product
    Then no venture proposal has been made by the referral
    And the decision whether to authorize a new venture remains with the Management Team
