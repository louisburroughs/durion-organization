# id: bss:catalog/specification/cost-driver-analysis
# status: draft
# steward: TBD
# capability: bss:capability/cost-driver-analysis
# sources: ontologies/business-support/domain-models/domain-map.md (Financial Advisory; Decisions from review),
#          ontologies/business-support/domain-models/context-map.md (rows "team books & actuals" and "product results"),
#          ontologies/business-support/domain-models/journey-map.md (bss:journey/pricing-advice, stage 3),
#          ontologies/business-support/knowledge-graph/graph.yaml (the capability's description and edges; candidates)
# rules: bss:catalog/policy/financial-advice-is-advisory,
#        mgmt:catalog/policy/books-kept-per-team-and-consolidated
# Written for bss:journey/pricing-advice, stage 3. Roles named here are candidates from the knowledge graph.
# Scenarios cover only what recorded sources settle. No scenario is written for: a product with no actual
# figures, a period that is not closed, costs before a cost allocation method exists, the analysis reaching
# the team itself, or a driver that would show one person's pay; see the capability entry's open questions.
Feature: Cost driver analysis
  Identifies and measures what drives a product's costs, so the team can see
  which activities and resources move its results. It informs and decides nothing.

  Background:
    Given a Product Team has asked the Business Support Team for pricing advice
    And the team books and actuals for the team have been received from the Management Team

  Scenario: The cost drivers of a product are identified and measured from the books the Management Team keeps
    When the cost drivers of the team's product are analysed
    Then the analysis shows what drives the product's costs and how much each driver moves them
    And the analysis rests on the team books and actuals as the Management Team keeps them
    And the analysis is available to ground pricing, expense and budget advice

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
