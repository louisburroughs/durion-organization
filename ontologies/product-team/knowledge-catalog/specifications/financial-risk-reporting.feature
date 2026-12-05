# id: pt:catalog/specification/financial-risk-reporting
# status: draft
# steward: TBD
# capability: pt:capability/financial-risk-reporting
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; ontologies/management/domain-models/journey-map.md; pt:catalog/invariant/consensus-not-voting; bss:catalog/policy/financial-advice-is-advisory
# Roles are candidates from the graph. No threshold or period is stated because none is recorded.
# Not specified because undecided: the hand-over to Enterprise risk (no context-map row carries it); whether
#          the team's consensus is needed for a report to stand; what counts as a financial risk and when a
#          reporting point comes round; where the portfolio review collects the report from.
Feature: Financial risk reporting
  Identifying the financial risks in the product's budget, forecast and P&L and
  reporting them to the Management Team's Enterprise risk.

  # Journey: mgmt:journey/portfolio-review-cycle, stage 1; pt:journey/financial-risk-reporting, stage 1
  Scenario: Financial risks found in the budget, forecast and P&L are reported once approved
    Given the Product Team has an operating budget, a forecast or a product P&L to read
    And financial risks have been identified in them and drafted as a report
    When the Team finance steward approves the drafted report
    Then the financial risk report states the risks identified and what each was read from
    And the report is the team's report for Enterprise risk

  # Graph mode reason: "a report to Enterprise risk carries the team's accountability and needs approval" (candidate)
  Scenario: A drafted report is not the team's report until it is approved
    Given financial risks have been drafted as a report
    And the Team finance steward has not approved it
    Then the draft is not given as the team's financial risk report

  Scenario: A draft the Team finance steward declines does not stand
    Given financial risks have been drafted as a report
    When the Team finance steward declines it
    Then the draft does not stand
    And an earlier approved report is unchanged

  # Rule: pt invariants/consensus-not-voting
  Scenario: Reporting a risk changes neither the budget nor the forecast
    Given the Team finance steward has approved a financial risk report
    Then the team's operating budget is unchanged
    And the forecast is unchanged

  # Rule: bss policies/financial-advice-is-advisory
  Scenario: Advice on a risk leaves the report with the team
    Given the Business Support Team has given the Product Team advice on a financial risk
    When the Product Team keeps its own view of the risk
    Then the Business Support Team neither approves nor refuses the report
