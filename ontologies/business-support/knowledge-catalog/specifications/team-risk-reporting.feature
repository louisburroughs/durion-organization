# id: bss:catalog/specification/team-risk-reporting
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-work-coordinator
# capability: bss:capability/team-risk-reporting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# rules: none in a catalog. Rests on mgmt:catalog/contract/enterprise-risk-register (guarantees 2, 4 and 7) and the
#        Management context map, section 2 (ACL in Risk & Compliance).
# sources: ontologies/business-support/knowledge-graph/graph.yaml (description, mode and mode reason of the capability),
#          ontologies/business-support/domain-models/journey-map.md (Reporting the team's own risks),
#          ontologies/management/domain-models/journey-map.md (Reporting the enterprise risk position, stage 1),
#          ontologies/management/domain-models/context-map.md (section 2)
# Third open register: the link is mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report
# (bss3-044); when the report goes and its headings are set by The Board's policy decision P-32 (mgmt3-076).
# Fourth open register: what a team risk is and how it is rated (The Board, P-22, option A); no separate report
# between quarters (bss4-060, consent); risk insight back (mgmt4-041, bss4-061).
# Not specified because undecided: whether the team's treatment must be agreed before the report goes; how a
# residual key-person dependency is put in a small team without pointing to one member. See Open questions in
# capabilities/team-risk-reporting.md.
Feature: Team risk reporting
  Identifying the risks to the Business Support Team's own delivery and budget and reporting them to the
  Management Team's enterprise risk owner.

  @proposed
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

  Scenario: One report goes each quarter, even when there is no risk
    Given a quarter has ended
    And the team has no risk to its delivery or budget to report
    When 15 working days have passed since the quarter's end
    Then an approved team risk report saying "no risk" is with the Management Team, in Enterprise risk

  Scenario: A late report is marked but never stops the team's work
    Given the team's quarterly risk report was due and has not been given
    When 10 more working days have passed after the due date
    Then the team is shown as "not reported" for that quarter
    And none of the team's work waits on the report

  # The Board, P-22, option A (fourth open register, 11 December 2026).
  Scenario: Each reported risk is rated for likelihood and harm
    Given something may or may not happen that would harm the team's ability to do its agreed work, stay within its agreed operating budget, or keep its commitments to customers and other teams
    When the team puts it in its quarterly risk report
    Then it is stated in the team's own words under the report's headings
    And it is rated low, medium or high for likelihood and for harm

  # Fourth open register, bss4-060 (consent).
  Scenario: A new risk between quarters waits for the next report
    Given the team has sent its quarterly risk report
    And the team finds a new risk to its delivery or budget before the quarter ends
    When the risk can wait for the next report
    Then no separate report is sent
    And the risk goes into the next quarterly report under "changes since the last report"
