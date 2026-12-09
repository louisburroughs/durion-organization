# id: mgmt:catalog/specification/corporate-bonus-rule-setting
# status: draft
# steward: TBD
# capability: mgmt:capability/corporate-bonus-rule-setting
# sources: ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-050),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 3)
# Not covered, because undecided: the content of the rules (pt-051); who decides them.
# See Open questions in capabilities/corporate-bonus-rule-setting.md.
Feature: Corporate bonus rule setting

  Scenario: Governance sets the corporate bonus rules
    Given the corporate bonus rules are first needed or are due for review
    When the rules are decided
    Then the decided rules are in force
    And Payroll & benefits checks a bonus against them

  Scenario: A draft of the rules is not the rules in force
    Given bonus rules have been drafted
    And they have not been decided
    When a bonus is checked
    Then the draft is not used as the rules

  Scenario: The corporate bonus rules are distinct from a team's profit share rules
    Given a team's share of profit is set by profit participation rule setting
    When the corporate bonus rules are changed
    Then the team's profit share rules are unchanged
