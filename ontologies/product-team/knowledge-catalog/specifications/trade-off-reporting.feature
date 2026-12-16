# id: pt:catalog/specification/trade-off-reporting
# status: accepted
# version: 1.0.0
# steward: pt:role/work-coordinator
# capability: pt:capability/trade-off-reporting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode reason, contributing roles),
#          ontologies/product-team/domain-models/context-map.md ("progress & trade-offs"),
#          ontologies/product-team/domain-models/journey-map.md (budget-revision, stage 3;
#          work-planning-cycle, stage 5), ontologies/product-team/domain-models/domain-map.md
#          (Project management)
# rules: pt:catalog/invariant/consensus-not-voting
# Not covered, because undecided: what a report must contain and what "fair and complete" is checked
# against; what capacity is; how the budget effect reaches the report. See capabilities/trade-off-reporting.md.
# Decided (CONFIRMATIONS-3.md, K-03): a trade-off the team cannot agree on goes to facilitation, then to the
# Management Team, whose decision binds.
# Decided 7 December 2026 (ontologies/product-team/domain-models/decisions-steward-survey.md, Finance 9): the
# capability leaves the budget-revision journey; the scenarios stand for a trade-off with a budget effect elsewhere.
Feature: Trade-off reporting

  Background:
    Given a trade-off in scope, time or capacity is before a Product Team

  @proposed
  Scenario: An approved trade-off report is put to the team for its decision
    Given a trade-off report has been drafted that sets out the options and their consequences
    When the Work coordinator has checked that the report is fair and complete and approved it
    Then the report is before the team for its consensus decision

  @proposed
  Scenario: A drafted report is not put to the team until it is approved
    Given a trade-off report has been drafted
    When the Work coordinator has not approved it
    Then the draft is not put to the team as the trade-off report
    And an earlier approved report is unchanged

  Scenario: A trade-off report decides nothing
    Given an approved trade-off report is before the team
    When the team has not reached consensus on the trade-off
    Then no option in the report stands as the team's decision
    And the planned work, the roadmap and the budget are unchanged by the report

  Scenario: A report on an unplanned need states the budget effect and sets no budget
    Given a need has been stated that the agreed budget does not cover
    And the Team finance steward has supplied the budget effect of the options
    When the trade-off report is approved
    Then the report states the budget effect of each option
    And the team's operating budget is unchanged until the team decides
