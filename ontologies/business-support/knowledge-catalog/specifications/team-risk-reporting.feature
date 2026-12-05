# id: bss:catalog/specification/team-risk-reporting
# status: draft
# steward: TBD
# capability: bss:capability/team-risk-reporting
# rules: none in a catalog. Rests on mgmt:catalog/contract/enterprise-risk-register (guarantees 2, 4 and 7) and the
#        Management context map, section 2 (ACL in Risk & Compliance).
# sources: ontologies/business-support/knowledge-graph/graph.yaml (description, mode and mode reason of the capability),
#          ontologies/business-support/domain-models/journey-map.md (Reporting the team's own risks),
#          ontologies/management/domain-models/journey-map.md (Reporting the enterprise risk position, stage 1),
#          ontologies/management/domain-models/context-map.md (section 2)
# Not specified because undecided: by which link the report reaches Enterprise risk (no context-map row); what a team
# risk is and what a report holds; when reporting happens; whether the team's treatment must be agreed before the
# report goes; whether a residual key-person dependency is reported to the register. See Open questions in
# capabilities/team-risk-reporting.md.
Feature: Team risk reporting
  Identifying the risks to the Business Support Team's own delivery and budget and reporting them to the
  Management Team's enterprise risk owner.

  Scenario: A drafted risk list reports nothing until the Business Support work coordinator has approved it
    Given an AI agent has drafted the list of risks to the team's delivery and budget from plan and budget data
    And the Business Support work coordinator has not approved it
    When the Management Team collects risk reports from domains and teams
    Then nothing of the draft is reported
    And no entry in the enterprise risk register rests on it

  Scenario: The team's delivery and budget risks are reported in the team's own terms once approved
    Given a risk list for the Business Support Team's own delivery and budget has been drafted
    When the Business Support work coordinator approves it
    Then the team risk report is with the Management Team, in Enterprise risk
    And the report says that it comes from the Business Support Team
    And the team does not translate its risks into the enterprise risk taxonomy

  Scenario: A team risk report holds nothing about one person
    Given a risk to the team's delivery rests on a single member
    When the team risk report is drafted
    Then the report names no member and holds no fact about one person

  Scenario: Reporting decides nothing about the risk and changes neither plan nor budget
    Given the Business Support Team's risks have been reported to the Management Team
    When the report is read as a decision on the risk, on the team's work plan or on its operating budget
    Then nothing is decided by the report
    And the team's own treatment of a risk stays the team's decision
    And assessment against the risk appetite stays in Enterprise risk
