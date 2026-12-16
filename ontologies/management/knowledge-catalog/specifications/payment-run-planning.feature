# id: mgmt:catalog/specification/payment-run-planning
# status: accepted
# version: 1.0.0
# steward: mgmt:role/treasurer
# capability: mgmt:capability/payment-run-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Capital planning),
#          ontologies/management/domain-models/context-map.md (section 1, Capital planning to Payables,
#          "Payment runs"; Governance to Capital planning),
#          ontologies/management/domain-models/journey-map.md (Running a payroll, stage 4; Managing cash
#          and releasing payment runs, stages 2 to 4),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode and roles),
#          mgmt:catalog/contract/cash-flow-and-treasury-management,
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 14)
# Covers scheduling a payment run within the cash plan and its approval, and approving a payroll's
# funding. The release under the bank mandate sits in Treasury controls administration.
# Not covered, because undecided: whether the bank mandate requires two authorizations; whether the
# payroll due is a total; which capability remits payroll taxes when a payment fails; when runs are
# made; which payments wait when the payments due do not fit; what follows a declined run.
# See Open questions in capabilities/payment-run-planning.md.
Feature: Payment run planning

  Scenario: Every payment due, tax included, comes through Payables
    Given a tax payment falls due from Tax & statutory filings
    When the payments due for a run are assembled
    Then the tax payment reaches the run through Payables
    And no payment due is taken into a run from any other subdomain

  Scenario: Scheduling a run does not release it
    Given a payment run has been approved within the cash plan
    When the run is to be released at the bank
    Then the release is made in Treasury controls administration under the bank mandate
    And the role holder who releases it is not the one who scheduled it or the one who pays from it

  Scenario: An approved payment run within the cash plan is passed to Payables to execute
    Given an approved cash forecast exists as the cash plan
    And Payables has supplied the payments due for the run
    And a payment run that fits within the cash plan has been prepared
    When the Treasurer approves the payment run
    Then Payables has it as a payment run to execute

  @proposed
  Scenario: A prepared payment run does not stand until a role holder approves it
    Given a payment run has been prepared from the payments due
    And no role holder has approved it
    When a payment run to execute is asked for
    Then nothing is given as a payment run to execute

  Scenario: No payment run is scheduled without an approved cash plan
    Given no approved cash forecast exists
    When a payment run is to be scheduled
    Then no payment run is scheduled

  Scenario: A payment run that does not fit within the cash plan is not passed on
    Given an approved cash forecast exists as the cash plan
    And the payments due for the run do not fit within the cash plan
    When the payment run is to be passed on to be executed
    Then nothing is passed on as a payment run to execute
    And the payments due and the cash plan are not changed

  Scenario: A payroll's funding is approved here and released under the bank mandate
    Given Payroll & benefits has calculated the payroll due for a pay period
    And an approved cash forecast exists as the cash plan
    When the payroll funding is approved within the cash plan
    Then the approved funding passes to Treasury controls administration for release under the bank mandate
    And the payroll is paid from Payables once the funding is released
