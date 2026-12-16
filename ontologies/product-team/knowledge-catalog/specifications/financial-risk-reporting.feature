# id: pt:catalog/specification/financial-risk-reporting
# status: accepted
# version: 1.0.0
# steward: pt:role/team-finance-steward
# capability: pt:capability/financial-risk-reporting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; ontologies/management/domain-models/journey-map.md; pt:catalog/invariant/consensus-not-voting; bss:catalog/policy/financial-advice-is-advisory; ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L3); ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-028)
# Roles are from the graph, accepted in approval round 4a. No threshold or period is stated because none is recorded.
# Decided 9 December 2026 (L3, ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md):
#          the financial risk reaches Enterprise risk only inside the team's one risk report (pt:capability/team-risk-reporting).
# Decided 9 December 2026 (ontologies/management/domain-models/reviews/open-register/FINAL-SET.md, pt-028): the input stands on the
#          Team finance steward's approval alone; the team's consensus approves the whole risk report, not the input.
# Not specified because undecided: what counts as a financial risk and when a reporting point comes round;
#          where the portfolio review collects the report from.
Feature: Financial risk reporting
  Identifying the financial risks in the product's budget, forecast and P&L, including any risk from
  the team's own vendors, as an input to the team's one risk report for the Management Team's Enterprise risk.

  # Journey: mgmt:journey/portfolio-review-cycle, stage 1; pt:journey/financial-risk-reporting, stage 1
  @proposed
  Scenario: Financial risks found in the budget, forecast and P&L are reported once approved
    Given the Product Team has an operating budget, a forecast or a product P&L to read
    And financial risks have been identified in them and drafted as a report
    When the Team finance steward approves the drafted report
    Then the financial risk report states the risks identified and what each was read from
    And the report is an input to the team's risk report

  # L3
  Scenario: The financial risk reaches Enterprise risk only through the team's risk report
    Given the Team finance steward has approved a financial risk report
    When the financial risk report is passed on
    Then it goes to the team's risk report
    And nothing is sent to Enterprise risk by a route of its own

  # L3
  Scenario: The team's own vendor risk is stated in the financial part of the report
    Given the team has made and kept a supplier risk result for one of its own vendors
    And the Team finance steward has approved a financial risk report
    Then any vendor risk is stated in the financial part of the report from that result
    And nobody outside the team has approved the result

  # pt-028
  Scenario: The financial risk input needs no separate consensus
    Given the Team finance steward has approved a financial risk report
    And the team has not met to agree it
    When the financial risk report is passed to the team's risk report
    Then the input stands on the Team finance steward's approval alone
    And the team's consensus is asked only for the whole risk report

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
