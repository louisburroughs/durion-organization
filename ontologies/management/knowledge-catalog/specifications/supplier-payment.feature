# id: mgmt:catalog/specification/supplier-payment
# status: accepted
# version: 1.0.0
# steward: mgmt:role/payables-specialist
# capability: mgmt:capability/supplier-payment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Payables; Decisions from review, who buys for
#          the corporation), ontologies/management/domain-models/context-map.md (Procurement to Payables;
#          Capital planning to Payables; Payables to Accounting & financial reporting),
#          ontologies/management/domain-models/journey-map.md (Managing cash and releasing payment runs),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode),
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4, 18),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 9)
# rules: mgmt:catalog/policy/books-kept-per-team-and-consolidated, mgmt:catalog/policy/corporate-buying-sits-in-procurement
# Not covered, because undecided: whether the bank mandate needs two authorizations; which payments wait when the payments due do not fit the cash plan; a payment the bank
# does not confirm, a returned payment or a payment made in error; which accounts a corporate purchase
# is charged to. See Open questions in capabilities/supplier-payment.md.
Feature: Supplier payment

  Scenario: The corporation's matched invoices are supplied as payments due for a payment run
    Given a supplier's invoice for a purchase of the corporation has been matched
    When a payment run date arrives
    Then the invoice is supplied to Capital planning as a payment due

  Scenario: A supplier is paid for the corporation's purchase in an approved payment run
    Given a supplier's invoice for a purchase of the corporation has been matched
    And a payment run that includes it has been approved
    And Treasury controls administration has released the run
    When the payment run is executed
    Then the supplier is paid for the purchase

  Scenario: A supplier is paid only from a released run, by a separate role
    Given an approved payment run that includes a supplier's invoice
    When the run has not been released, or the role holder who would pay scheduled or released it
    Then the supplier is not paid

  Scenario: A purchase that has not cleared its checks is not paid
    Given Procurement has passed on a purchase for payment
    When the purchase has not cleared its security, privacy and sanctions checks
    Then the supplier is not paid for it

  Scenario: A purchase whose receipt is not confirmed is not paid
    Given Procurement has passed on a purchase for payment
    And the supplier's invoice has been matched to it in Payables
    When the requester has not confirmed receipt of what was bought
    Then the supplier is not paid for it

  Scenario: No supplier is paid outside an approved payment run
    Given a supplier's invoice for a purchase of the corporation has been matched
    And no payment run that includes it has been approved
    When the supplier is to be paid
    Then the supplier is not paid

  Scenario: Every payment to a supplier is recorded
    Given a supplier has been paid for a purchase of the corporation
    When the payment is passed on for recording
    Then the payment is recorded in the books

  Scenario: Paying a supplier places no order
    Given a supplier's invoice arrives for a purchase Procurement has not passed on for payment
    When the invoice is taken up for payment
    Then no payment due is supplied for it
    And no order is placed or changed in Payables
