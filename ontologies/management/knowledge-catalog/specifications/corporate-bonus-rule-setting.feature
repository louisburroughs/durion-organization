# id: mgmt:catalog/specification/corporate-bonus-rule-setting
# status: accepted
# version: 1.0.0
# steward: mgmt:role/governance-rules-steward
# capability: mgmt:capability/corporate-bonus-rule-setting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-050),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 3),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-056, pt2-025),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-26, P-47, P-58, P-59)
# Not covered, because undecided: evidence for rules 1 to 3, 5 and 7 of the draft content (P-58); US state wage-deduction and final-pay law; Canadian provincial rules.
# See Open questions in capabilities/corporate-bonus-rule-setting.md.
Feature: Corporate bonus rule setting

  Scenario: The corporate bonus rules are set in Governance
    Given the corporate bonus rules are first needed or are due for review
    When the rules are decided
    Then the decided rules are in force
    And a bonus is checked against them in Payroll & benefits

  Scenario: A draft of the rules is not the rules in force
    Given bonus rules have been drafted
    And they have not been decided
    When a bonus is checked
    Then the draft is not used as the rules

  Scenario: The corporate bonus rules are distinct from a team's profit share rules
    Given a team's share of profit is set by profit participation rule setting
    When the corporate bonus rules are changed
    Then the team's profit share rules are unchanged

  Scenario: The Management Team decides the corporate bonus rules by consensus
    Given corporate bonus rules have been drafted in Governance
    And they are not the profit rules the Management Team is paid under
    When the Management Team agrees them by consensus
    Then they are in force without the board's approval

  Scenario: A team reads the corporate bonus rules, not the pay frameworks, for its bonus structure
    Given a Product Team is designing its bonus structure
    When it reads the rules at the start of its bonus journey
    Then it reads the corporate bonus rules in force
    And it designs its bonus structure within them
    And it does not read bonus rules from the role and pay frameworks, which set roles and base pay only
