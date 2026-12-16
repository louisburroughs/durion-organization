# id: mgmt:catalog/specification/team-purchase-payment
# status: accepted
# version: 1.0.0
# steward: mgmt:role/payables-specialist
# capability: mgmt:capability/team-purchase-payment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Payables; Decisions from review, who buys for
#          the corporation), ontologies/management/domain-models/context-map.md (Product Teams and
#          Payables; Capital planning to Payables; Payables to Accounting & financial reporting),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode),
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 1,
#          4, 8, 18), ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-024; C-15)
# rules: mgmt:catalog/policy/books-kept-per-team-and-consolidated, mgmt:catalog/policy/corporate-buying-sits-in-procurement
# Not covered, because undecided: a purchase by the Technical Team (the Business Support Team's and,
# from the fifth open register (mgmt5-005), the Management Team's own are paid as a Product Team's); a purchase checked against a limit with no value;
# an invoice that differs from the purchase; confirmation of receipt before payment; how the clearance of
# a team purchase's checks reaches Payables. See Open questions in capabilities/team-purchase-payment.md.
Feature: Team purchase payment

  Scenario: A purchase a Product Team made within its limits is paid to the supplier
    Given a Product Team has made a purchase within its limits and passed it on for payment
    And the purchase has cleared its security, privacy and sanctions checks
    And a payment run that includes it has been approved and released
    When the payment run is executed
    Then the supplier is paid for the purchase

  Scenario: Paying a purchase does not reopen the team's decision
    Given a Product Team has made a purchase within its limits and passed it on for payment
    When the purchase is taken up for payment
    Then the choice of supplier and of what to buy remains the team's
    And the purchase is not approved or refused on any ground other than the team's limits and the checks the purchase waits on

  Scenario: No supplier is paid outside an approved payment run
    Given a Product Team has passed a purchase on for payment
    And no payment run that includes it has been approved
    When the supplier is to be paid
    Then the supplier is not paid

  Scenario: A team's purchase is paid only from a released run
    Given a payment run that includes a Product Team's purchase has been approved
    When Treasury controls administration has not released it
    Then the supplier is not paid

  Scenario: A team's purchase that has not cleared its checks is not paid
    Given a Product Team has passed a purchase on for payment
    When the purchase has not cleared its security, privacy and sanctions checks
    Then the supplier is not paid for it

  Scenario: The payment is recorded in the books of the team the purchase belongs to
    Given a supplier has been paid for a Product Team's purchase
    When the payment is passed on for recording
    Then the payment is in the books of that team

  Scenario: A team's paid purchase is reported as supplier spend
    Given a supplier has been paid for a Product Team's purchase and the payment is recorded
    When the team's spend report is issued
    Then the payment is in it as supplier spend

  Scenario: A purchase above the team's limit is paid only with the Management Team's recorded decision
    Given a Product Team passes on for payment a purchase above its outside-buying limit
    When no recorded decision of the Management Team on that purchase comes with it
    Then the purchase is not recorded as a payment due and the supplier is not paid
    And the purchase is not weighed in Payables

  Scenario: A purchase above the team's limit with the Management Team's recorded decision is paid
    Given a Product Team passes on for payment a purchase above its outside-buying limit
    And the Management Team's recorded decision granting it as an exception comes with the purchase
    And the purchase has cleared its checks and a payment run that includes it has been approved and released
    When the payment run is executed
    Then the supplier is paid for the purchase
    And the team's limit is unchanged

  Scenario: Final invoices at a product's end are paid as the team's purchases
    Given a product is ending and its Product Team's product retirement execution has ended the team's vendors
    When it hands the vendors' final invoices to Payables
    Then each is paid as a purchase the team made within its limits
