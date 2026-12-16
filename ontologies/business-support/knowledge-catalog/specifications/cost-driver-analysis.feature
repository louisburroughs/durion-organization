# id: bss:catalog/specification/cost-driver-analysis
# status: accepted
# version: 1.0.0
# steward: bss:role/product-economics-analyst
# capability: bss:capability/cost-driver-analysis
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Financial Advisory; Decisions from review),
#          ontologies/business-support/domain-models/context-map.md (rows "team books & actuals" and "product results"),
#          ontologies/business-support/domain-models/journey-map.md (bss:journey/pricing-advice, stage 3),
#          ontologies/business-support/knowledge-graph/graph.yaml (the capability's description and edges; candidates),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 1),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 2),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 3)
# rules: bss:catalog/policy/financial-advice-is-advisory,
#        mgmt:catalog/policy/books-kept-per-team-and-consolidated
# Written for bss:journey/pricing-advice, stage 3. Roles named here are accepted roles (approval round 4a).
# Scenarios cover only what recorded sources settle. No scenario is written for: a product with no actual
# figures, or a driver that would show one person's pay; see the capability entry's open questions.
Feature: Cost driver analysis
  Identifies and measures what drives a product's costs, so the team can see
  which activities and resources move its results. It informs and decides nothing.

  Background:
    Given a Product Team has asked the Business Support Team for pricing advice
    And the team books and actuals for the team have been received from the Management Team
    And a product-level P&L view has been built for the team's product for the last closed period

  Scenario: The cost drivers of a product are identified and measured from the books the Management Team keeps
    When the cost drivers of the team's product are analysed
    Then the analysis shows what drives the product's costs and how much each driver moves them
    And the analysis rests on the product-level P&L view for the closed period, built from the team books and actuals
    And the analysis is available to ground pricing, expense and budget advice

  Scenario: Until a method is agreed, the analysis is labelled provisional
    Given the cost allocation method, the report definitions or the definition of a cost driver are not yet agreed
    When the cost drivers of the team's product are analysed
    Then the analysis states the interim method it was made on
    And the analysis is labelled provisional

  Scenario: The analysis reaches the team in the explained P&L
    Given the Product economics analyst has reviewed and accepted the analysis
    When the team's numbers are explained to it
    Then the analysis reaches the team in the message "team P&L explained"
    And the message lands in Team budget & P&L

  @proposed
  Scenario: The analysis is reviewed before anyone relies on it
    Given cost drivers have been found and measured for the team's product
    When the Product economics analyst has not yet reviewed them
    Then they are not made available as the analysis

  Scenario: Analysing the costs changes nothing in the books
    When the cost drivers of the team's product are analysed
    Then the team books and actuals stay as the Management Team keeps them
    And no finance transaction is recorded by the Business Support Team

  Scenario: The analysis informs and decides nothing
    Given the cost drivers of the team's product have been analysed
    When the team decides its prices, its budget or its spending
    Then the decision stays with the team
    And the analysis is not an approval or a refusal of anything the team plans
