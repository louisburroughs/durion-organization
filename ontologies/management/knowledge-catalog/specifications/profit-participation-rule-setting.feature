# id: mgmt:catalog/specification/profit-participation-rule-setting
# status: accepted
# version: 1.0.0
# steward: mgmt:role/financial-controller
# capability: mgmt:capability/profit-participation-rule-setting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Accounting & financial reporting; Decisions
#          from review: who owns the profit participation rules; profit sharing, team and corporate;
#          Product Team members and corporate profits; the board's approval of the Management Team's rules),
#          ontologies/management/domain-models/context-map.md (Business Support Team and Accounting &
#          financial reporting), ontologies/management/domain-models/journey-map.md (Moving an employee
#          between teams, stage 3),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 14),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-077),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-42, R-23),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (C-04, P-12, P-37),
#          ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-03, P-04)
# rules: mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support, mgmt:catalog/policy/profit-sharing-follows-team-membership
# Not covered, because undecided: the wording of the time-split rule for the year of a move (only that
# it splits by time is decided); who approves the rules for the Product, Business Support and Technical
# Team shares; the reserve's percentage and the Management Team's percentage (set at the first operating
# budget and after the first audited yearly accounts). See Open questions in
# capabilities/profit-participation-rule-setting.md.
Feature: Profit participation rule-setting

  Scenario: The rules in force are made known to Business Support, which applies them
    Given profit participation rules are in force
    When the Financial controller makes the rules in force known
    Then the Profit participation calculator of the Business Support Team has the rules to apply
    And no team's share is calculated in rule-setting

  Scenario: A rule the Management Team is paid under is in force only with the board's approval
    Given the Financial controller has set a rule that the Management Team is paid under
    And the board has not approved it
    When the rules in force are made known
    Then that rule is not among them

  Scenario: A member of a Product Team shares in that product's profits only
    Given profit participation rules are in force
    When the rule that applies to a member of a Product Team is made known
    Then the member shares in the profits of the team's own product
    And the member has no share in corporate profits
    And the member's base pay stays the published rate for the role

  Scenario: After a move into a Product Team the employee's profit sharing is the product's
    Given two teams have agreed that an employee moves from a team that shares in corporate profits into a Product Team
    And a profit participation period begins after the employee has become a member of the Product Team
    When the rule that applies to the employee for that period is made known
    Then the employee shares in the profits of the Product Team's own product only

  Scenario: In the year of a move profit share is split by the time spent in each team
    Given Accounting & financial reporting has published the rule for the year of a move
    And two teams have agreed that an employee moves between them, from one product to another included
    When the rule that applies to the employee for the year of the move is made known
    Then the employee's profit share for that year is split by the time spent in each team
    And the eligibility set-up in Payroll & benefits uses the published rule

  Scenario: Calculated figures are confirmed against the books before they are issued
    Given Business Support has calculated each team's share under the rules in force
    And a Business Support role has reviewed the figures
    When the figures are to be issued
    Then Accounting & financial reporting has confirmed them against the books
    And a team's dispute on the rules comes to Accounting & financial reporting after Product economics & profit participation has heard it

  @proposed
  Scenario: A modelled effect is not a rule
    Given the effects of a proposed rule have been modelled
    When no person holding the accountable role has set the rule
    Then the proposed rule is not in force
    And Business Support is not given it to apply
