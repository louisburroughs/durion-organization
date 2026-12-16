# id: pt:catalog/specification/budget-tracking-and-variance
# status: accepted
# version: 1.0.0
# steward: pt:role/team-finance-steward
# capability: pt:capability/budget-tracking-and-variance
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/invariant/consensus-not-voting; mgmt:catalog/policy/spend-reported-back-to-each-team; mgmt:catalog/contract/payables-to-team-budget-pl-spend-against-budget; ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 8); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9); ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 10)
# Roles are from the Product Team graph, accepted in approval round 4a. No amounts, periods or thresholds are stated because none is recorded.
# Decided 7 December 2026 (steward survey, Finance 8 to 10): actuals come back from the books and the remaining budget is
#          worked out from the latest actuals; a shortfall is made known and a deferral or refusal is recorded here;
#          an issued credit or refund reaches the team from the books as a cost that reduces net subscription profit.
# Not specified because undecided: which variances are flagged for the team's decision (no thresholds);
#          the budget and reporting periods; whether the comparison shows spend by person.
Feature: Budget tracking and variance
  Comparing actual spend and revenue with the budget and making the variances known
  to the team, which decides what to do about them.

  # Journey: "Tracking spend against the budget and acting on variances", stage 3. Decision: Finance 8.
  Scenario: Actuals are compared with the agreed budget and the variances are known to the team
    Given the Product Team has an agreed operating budget
    And the spend report for the period has been issued to the team by Payables of the Management Team
    And the revenue and cost actuals for the period have come back from Accounting & financial reporting of the Management Team
    When the actuals for the period are compared with the budget
    Then the comparison is available in Team budget & P&L
    And the comparison includes the expense and company-card spend that was reported
    And the variances between the actuals and the budget are known to the team

  # Journey: pt:journey/budget-revision, stage 1. Decisions: Finance 8 and 9.
  Scenario: An unplanned need and its cost are set against what remains of the budget
    Given the Product Team has an agreed operating budget
    And a need the budget may not cover has been stated with its cost
    When the cost is set against what remains of the budget, worked out from the latest actuals
    Then the team knows whether the agreed budget covers the need
    And a shortfall is made known to the team
    And the agreed budget is unchanged

  # Decision: Finance 9.
  Scenario: A deferral or refusal of a need is recorded in budget tracking
    Given a need the agreed budget does not cover has been stated with its cost
    When the Product Team defers or refuses the need
    Then the deferral or refusal is recorded in Team budget & P&L
    And the agreed budget is unchanged

  # Decision: Finance 9.
  Scenario: Covering a shortfall goes through a revised budget or a separate funding request
    Given a shortfall has been made known to the team
    When the Product Team seeks to cover it
    Then a revised draft budget goes to the Product Team's consensus decision
    And extra funding is a separate funding request to Product portfolio management of the Management Team
    And no funding request travels inside a comparison or a results report

  # Decisions: Finance 9; open register 2, confirmation 9 (10 December 2026).
  Scenario: The decision back on a funding request is recorded and changes no budget
    Given the Product Team has sent a funding request to Product portfolio management of the Management Team
    When Product portfolio management, answering with Capital planning, sends its decision back
    Then the decision is recorded in Team budget & P&L against the request it answers
    And the agreed budget is unchanged until the Product Team agrees a revision by consensus

  # Decision: Finance 10.
  Scenario: An issued credit or refund reaches the team from the books as a cost
    Given a service credit or refund decided in Customer success & accounts has been issued through central billing
    When the cost actuals for the period come back from the books
    Then the credit or refund is in the comparison as a cost
    And it reduces the product's net subscription profit
    And a credit or refund that has not been issued is not in the comparison

  # Rule: pt invariants/consensus-not-voting
  Scenario: A variance or an uncovered need changes nothing by itself
    Given a comparison shows a variance, or a need the agreed budget does not cover
    Then the team's operating budget is unchanged until the Product Team agrees a change by consensus
    And no purchase, hire or spending is approved or stopped by the comparison

  # Rule: mgmt policies/spend-reported-back-to-each-team, point 4; domain map: the Management Team keeps the books
  Scenario: The spend report informs the comparison and approves nothing
    Given the spend report for the period has been issued to the team
    When the Team finance steward reads the comparison
    Then the Management Team neither approves nor refuses the team's spending through the report
    And the comparison shows no actual that the reports do not hold
    And the comparison is not a record in the books the Management Team keeps
