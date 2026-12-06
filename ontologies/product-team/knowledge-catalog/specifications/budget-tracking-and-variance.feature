# id: pt:catalog/specification/budget-tracking-and-variance
# status: draft
# steward: TBD
# capability: pt:capability/budget-tracking-and-variance
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/invariant/consensus-not-voting; mgmt:catalog/policy/spend-reported-back-to-each-team; mgmt:catalog/contract/payables-to-team-budget-pl-spend-against-budget
# Roles are candidates from the Product Team graph. No amounts, periods or thresholds are stated because none is recorded.
# Not specified because undecided: which variances are flagged for the team's decision (no thresholds);
#          the budget and reporting periods; where revenue actuals and the cost of service credits and refunds
#          are read from; whether the comparison shows spend by person; what follows an uncovered need.
Feature: Budget tracking and variance
  Comparing actual spend and revenue with the budget and making the variances known
  to the team, which decides what to do about them.

  # Journey: "Tracking spend against the budget and acting on variances", stage 3
  Scenario: Actuals are compared with the agreed budget and the variances are known to the team
    Given the Product Team has an agreed operating budget
    And the spend report for the period has been issued to the team by Payables of the Management Team
    When the actuals for the period are compared with the budget
    Then the comparison is available in Team budget & P&L
    And the comparison includes the expense and company-card spend that was reported
    And the variances between the actuals and the budget are known to the team

  # Journey: pt:journey/budget-revision, stage 1
  Scenario: An unplanned need and its cost are set against what remains of the budget
    Given the Product Team has an agreed operating budget
    And a need the budget may not cover has been stated with its cost
    When the cost is set against what remains of the budget
    Then the team knows whether the agreed budget covers the need
    And the agreed budget is unchanged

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
