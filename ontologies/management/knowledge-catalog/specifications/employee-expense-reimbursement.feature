# id: mgmt:catalog/specification/employee-expense-reimbursement
# status: accepted
# version: 1.0.0
# steward: mgmt:role/payables-specialist
# capability: mgmt:capability/employee-expense-reimbursement
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Payables; Decisions from review, who owns
#          employee expenses, company cards and financial fraud),
#          ontologies/management/domain-models/context-map.md (Payables to Accounting & financial
#          reporting, "Payments"), ontologies/management/knowledge-graph/graph.yaml (candidate mode)
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4, 9)
# rules: mgmt:catalog/policy/spend-reported-back-to-each-team, mgmt:catalog/policy/books-kept-per-team-and-consolidated
# Not covered, because undecided: what the expense rules are and where they are set; whether the team
# confirms a claim; a claim with no team or the wrong team; payment in a payment run or with payroll;
# the limits AI works within; a claim after leaving; a reimbursement paid in error. See Open questions
# in capabilities/employee-expense-reimbursement.md.
Feature: Employee expense reimbursement

  Scenario: A claim within the expense rules is reimbursed and charged to the team it belongs to
    Given an employee has made an expense claim that belongs to a team
    And the claim is within the expense rules
    When the claim is checked
    Then the employee is reimbursed
    And the expense is charged to that team

  @proposed
  Scenario: A claim outside the expense rules goes to a role holder and is not paid by the check
    Given an employee has made an expense claim
    And the claim is outside the expense rules
    When the claim is checked
    Then the claim is not reimbursed by the check
    And the claim is held for the Payables specialist to decide

  Scenario: A reimbursed expense is recorded in the books of the team it belongs to
    Given an employee has been reimbursed for an expense that belongs to a team
    When the reimbursed expense is passed on for recording
    Then the expense is in the books of that team

  Scenario: A claim held by a fraud control waits for release by another role
    Given a financial fraud control has held an employee's expense claim
    When the claim is to be reimbursed
    Then it is neither reimbursed nor rejected
    And it waits until a role other than the employee who claimed it releases it
