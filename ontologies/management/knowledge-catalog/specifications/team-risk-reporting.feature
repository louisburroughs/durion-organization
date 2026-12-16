# id: mgmt:catalog/specification/team-risk-reporting
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-work-coordinator
# capability: mgmt:capability/team-risk-reporting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: mgmt:catalog/policy/people-risk-reported-in-aggregate-only; pt:catalog/invariant/consensus-not-voting;
#        mgmt:catalog/contract/enterprise-risk-register (guarantees 2, 4, 7 and 9)
# sources: ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-083),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-14),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5 and 7),
#          ontologies/management/domain-models/journey-map.md (Reducing key-person dependency in the Management Team, stage 5),
#          pt:catalog/specification/team-risk-reporting (the model)
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-15, P-32, R-30; The Board, 10 December 2026),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-22, mgmt4-040, mgmt4-048)
# Decided 10 December 2026: the cycle and what the report holds (P-32); a group under 5 is not reported (P-15); the work
# coordinator owns the capability (R-30).
# Decided 11 December 2026 (The Board, fourth open register P-22): what a team risk is and how it is rated.
# See Open questions in capabilities/team-risk-reporting.md.
Feature: Team risk reporting
  Assembling the Management Team's own one risk report for each cycle, agreeing it by consensus and sending it
  to Enterprise risk.

  Scenario: The team's report is sent once the team has agreed it by consensus
    Given a reporting cycle for enterprise risk has opened
    And the Management Team's risk report has been assembled from its inputs
    When the team has agreed the report by consensus
    Then the report is sent to Enterprise risk
    And the report says that it comes from the Management Team
    And nobody outside the team has approved it

  Scenario: A drafted report reports nothing until the team has agreed it
    Given the Management Team's risk report has been drafted
    When the team has not agreed it by consensus
    Then nothing is sent to Enterprise risk
    And no entry in the enterprise risk register rests on the draft

  Scenario: One report is given each cycle and says no risk when there is none
    Given a reporting cycle for enterprise risk has opened
    And the Management Team has found no risk to report
    When the team agrees the report for the cycle
    Then one report is sent to Enterprise risk
    And it says "no risk"

  Scenario: The residual key-person dependency reaches Enterprise risk only in the team's report
    Given a single-person dependency in the Management Team remains after cover has been planned
    When the reporting cycle's report is assembled
    Then the residual dependency is an input to the report, by responsibility
    And it is not sent to Enterprise risk on its own

  Scenario: A report names no member
    Given a risk to the team's work rests on a single member
    When the team risk report is drafted
    Then the report names the responsibility without cover
    And the report names no member and holds no fact about one person

  Scenario: A group too small to hide a person is merged or withheld
    Given a figure in the draft report concerns a group too small to hide a person
    When the report is assembled
    Then the figure is merged with another or withheld
    And the report gives the reason

  Scenario: Reporting decides nothing and changes no budget, plan or TMLU
    Given the Management Team's risks have been reported to Enterprise risk
    When the report is read as a decision on a risk, the budget, the plan or a TMLU
    Then nothing is decided by the report
    And assessment against the risk appetite stays in Enterprise risk

  # Third open register P-32 (mgmt3-076), The Board, 10 December 2026.
  Scenario: The report is sent each quarter
    Given a quarter has ended
    When the Management Team's agreed report is sent within 15 working days of the quarter's end
    Then it holds top risks, AI agent risk, delivery risk, security and vendor dependencies, key-person risk in aggregate, changes and treatments
    And the cycle stops no work of the team

  # Third open register P-32 (mgmt3-076), The Board, 10 December 2026.
  Scenario: A report that does not come is marked not reported
    Given the Management Team's report for a quarter is due
    And no report has been sent by the due date
    When the due date passes
    Then the team is reminded
    And if no report has come 10 working days later the register marks the team "not reported"

  # Third open register P-15 (mgmt3-084, bss3-062), The Board, 10 December 2026.
  Scenario: No group under 5 is reported
    Given a figure in the draft report concerns a group of fewer than 5
    When the report is assembled
    Then the figure is merged with another or withheld
    And the reason is sent to Enterprise risk
