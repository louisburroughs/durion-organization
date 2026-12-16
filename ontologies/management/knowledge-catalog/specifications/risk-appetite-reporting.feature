# id: mgmt:catalog/specification/risk-appetite-reporting
# status: accepted
# version: 1.0.0
# steward: mgmt:role/enterprise-risk-officer
# capability: mgmt:capability/risk-appetite-reporting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Enterprise risk; Organizational well-being),
#          ontologies/management/domain-models/context-map.md (Enterprise risk to Governance, Risk appetite
#          reporting; All domains to Risk & Compliance), ontologies/management/knowledge-graph/graph.yaml,
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-066, mgmt-071),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-037, mgmt2-038),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-22, mgmt3-066),
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-02, mgmt4-062),
#          ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-06, mgmt5-046)
# rules: none in the catalog; the context-map rows above
# Not covered, because undecided: reporting when no appetite is set;
# reporting when a domain's report is missing; what the approval tests.
# See Open questions in capabilities/risk-appetite-reporting.md.
Feature: Risk appetite reporting

  Scenario: A shortfall above appetite is reported at once
    Given Governance has set a risk appetite
    And Cash flow and treasury management has found a cash shortfall above the risk appetite
    When the shortfall reaches Enterprise risk
    Then an immediate report is drafted outside the reporting period
    And it reaches Governance once the Enterprise risk officer approves it

  Scenario: Governance receives the risk position measured against the risk appetite
    Given Governance has set a risk appetite
    And the enterprise risk register holds the risks the domains and teams have reported
    When the Enterprise risk officer approves the report of the aggregate risk position
    Then Governance has the risk position measured against the risk appetite

  @proposed
  Scenario: A report that is not approved does not reach Governance
    Given a report of the aggregate risk position has been drafted
    And the Enterprise risk officer has not approved it
    When Governance asks for the risk appetite reporting
    Then the drafted report is not given as the risk appetite reporting

  Scenario: The reported position draws on every kind of risk reported
    Given delivery, financial, technical, security and people risk have been reported to Enterprise risk
    When the aggregate risk position is reported
    Then the position takes each of those kinds of risk into account
    And the financial exposure a cash forecast shows is part of the position

  Scenario: People risk appears in aggregate only
    Given people risk has been reported to Enterprise risk in aggregate
    When the aggregate risk position is reported
    Then nothing in the report is a fact about one person

  Scenario: Reporting does not set the risk appetite
    Given the aggregate risk position has been reported against the risk appetite
    When the report reaches Governance
    Then the risk appetite is unchanged
    And setting and checking the risk appetite remain in Governance

  Scenario: The appetite reported against is the one the board has approved
    Given the risk appetite has been drafted in Governance from Enterprise risk's input
    And the board has approved it
    When the aggregate risk position is reported
    Then it is measured against the approved appetite
    And the appetite it applies is not originated in Enterprise risk, in the report or in its assessment for Procurement
