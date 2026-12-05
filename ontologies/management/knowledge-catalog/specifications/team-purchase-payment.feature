# id: mgmt:catalog/specification/team-purchase-payment
# status: draft
# steward: TBD
# capability: mgmt:capability/team-purchase-payment
# sources: ontologies/management/domain-models/domain-map.md (Payables; Decisions from review, who buys for
#          the corporation), ontologies/management/domain-models/context-map.md (Product Teams and
#          Payables; Capital planning to Payables; Payables to Accounting & financial reporting),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode)
# rules: mgmt:catalog/policy/books-kept-per-team-and-consolidated, mgmt:catalog/policy/corporate-buying-sits-in-procurement
# Not covered, because undecided: a purchase by a team other than a Product Team (the Business Support
# journey uses the capability, no source covers it); a purchase above the limit or with no limit defined;
# an invoice that differs from the purchase; confirmation of receipt before payment; who releases the
# payment. See Open questions in capabilities/team-purchase-payment.md.
Feature: Team purchase payment

  Scenario: A purchase a Product Team made within its limits is paid to the supplier
    Given a Product Team has made a purchase within its limits and passed it on for payment
    And a payment run that includes it has been approved
    When the payment run is executed
    Then the supplier is paid for the purchase

  Scenario: Paying a purchase does not reopen the team's decision
    Given a Product Team has made a purchase within its limits and passed it on for payment
    When the purchase is taken up for payment
    Then the choice of supplier and of what to buy remains the team's
    And the purchase is not approved or refused on any ground other than the team's limits

  Scenario: No supplier is paid outside an approved payment run
    Given a Product Team has passed a purchase on for payment
    And no payment run that includes it has been approved
    When the supplier is to be paid
    Then the supplier is not paid

  Scenario: The payment is recorded in the books of the team the purchase belongs to
    Given a supplier has been paid for a Product Team's purchase
    When the payment is passed on for recording
    Then the payment is in the books of that team
