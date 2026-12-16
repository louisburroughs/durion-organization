# id: pt:catalog/specification/market-and-competitor-analysis
# status: accepted
# version: 1.0.0
# steward: pt:role/business-analyst
# capability: pt:capability/market-and-competitor-analysis
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/domain-models/domain-map.md (Go-to-Market: "The team produces its own marketing and
#          analysis using Business Support's methods and training"; authority table; Product Evolution);
#          ontologies/product-team/domain-models/context-map.md (Business Support Team: "Marketing | marketing methods, training");
#          ontologies/business-support/domain-models/context-map.md ("Each team produces its own marketing and analysis with them");
#          ontologies/product-team/domain-models/journey-map.md ("Proposing a new product or ontology", stage 2;
#          "Study of the market and competitors"; "Gathering of market, usage and cost evidence");
#          ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode and mode reason, its role edges);
#          ontologies/business-support/knowledge-graph/graph.yaml (bss:capability/market-and-competitor-research-methods, mode reason);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 8 and 9; Product Evolution 9)
# Not specified because undecided: the context-map row by which a study reaches the opportunity assessment;
#          what a study must contain and whether it must follow a published method;
#          which sources of evidence about competitors may be used; whether a study may name a person; when a study is
#          too old to rely on; whether the team agrees a study by consensus.
#          See Open questions in capabilities/market-and-competitor-analysis.md.
Feature: Market and competitor analysis
  Studying the product's market, its size and competing or substitute products
  to inform positioning and pricing.

  Scenario: A checked market study informs positioning and pricing
    Given a market question has been put for the product
    And a market study has been prepared, stating the market, its size and the competing or substitute products
    When the Business analyst checks and approves the market study
    Then the market study can inform the product's positioning
    And the market study can inform the setting of prices and plans

  Scenario: A market study that has not been checked informs nothing
    Given a market study has been prepared for the product
    And the Business analyst has not approved the market study
    When the market study is asked for to inform positioning or pricing
    Then the market study does not inform the positioning
    And the market study does not inform the prices or plans

  Scenario: The team makes its own market study with Business Support's methods
    Given Business Support has published methods for sizing a market and analysing competitors
    When the Product Team needs a market study for its product
    Then the Product Team makes the market study itself
    And Business Support provides the methods and training, not the study

  Scenario: A market study decides nothing
    Given the Business analyst has approved a market study
    When the Product Team considers its positioning, its prices or a new product
    Then no positioning and no price is set by the market study
    And no venture is authorized by the market study

  Scenario: A study not approved does not inform an opportunity assessment
    Given a market study has been prepared for a new product idea
    And the Business analyst has not approved the market study
    When the market study is asked for to inform the assessment of the opportunity
    Then the market study does not inform the assessment

  Scenario: A market study for a new product idea is used where it exists
    Given a new product idea is being assessed
    When the new market has been studied in Marketing and the Business analyst has approved the study
    Then the assessment of the opportunity uses the study
    And where no approved study exists the assessment goes ahead without one

  Scenario: A market study records its method and version
    Given a market study is prepared for a new product with no history
    When the market study is recorded
    Then it states the method and the version used
    And it gives market evidence and baselines recorded as starting values without judgement
