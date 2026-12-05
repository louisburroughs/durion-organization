# id: mgmt:catalog/specification/payment-run-planning
# status: draft
# steward: TBD
# capability: mgmt:capability/payment-run-planning
# sources: ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Capital planning),
#          ontologies/management/domain-models/context-map.md (section 1, Capital planning to Payables,
#          "Payment runs"; Governance to Capital planning),
#          ontologies/management/domain-models/journey-map.md (Running a payroll, stage 4; Managing cash
#          and releasing payment runs, stages 2 to 4),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode and roles),
#          mgmt:catalog/contract/cash-flow-and-treasury-management
# Covers scheduling a payment run within the cash plan and its approval.
# Not covered, because undecided: who may release a payment run under the bank mandate; how a payroll
# is funded and paid and what crosses between Payroll & benefits and Capital planning; when runs are
# made; which payments wait when the payments due do not fit; what follows a declined run.
# See Open questions in capabilities/payment-run-planning.md.
Feature: Payment run planning

  Scenario: An approved payment run within the cash plan is passed to Payables to execute
    Given an approved cash forecast exists as the cash plan
    And Payables has supplied the payments due for the run
    And a payment run that fits within the cash plan has been prepared
    When the Treasurer approves the payment run
    Then Payables has it as a payment run to execute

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
