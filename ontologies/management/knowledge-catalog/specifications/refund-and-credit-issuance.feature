# id: mgmt:catalog/specification/refund-and-credit-issuance
# status: accepted
# version: 1.0.0
# steward: mgmt:role/billing-operations-specialist
# capability: mgmt:capability/refund-and-credit-issuance
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review: who owns what Durion owes
#          a customer; which Product Team subdomain decides a credit or refund; no separate limit),
#          ontologies/management/domain-models/context-map.md (Product Teams and Revenue collection & billing
#          operations; Revenue collection & billing operations to Accounting & financial reporting),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode)
# rules: mgmt:catalog/policy/books-kept-per-team-and-consolidated
# Also: ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 7)
# Also: ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-047 and pt3-025:
#       above the limit only with the recorded exception; P-36: unused prepayments refunded pro rata with
#       no minimum, to the original payment method, within 30 days after the end date; draft figures,
#       accepted by The Board as recommended, "needs evidence")
# Not covered, because undecided: a check against a limit that has no value; a refund the billing provider
# does not confirm; how the credit or refund reaches the finance system. See Open questions in
# capabilities/refund-and-credit-issuance.md.
Feature: Refund and credit issuance

  Scenario: A credit or refund a Product Team has decided is issued through central billing
    Given a Product Team has decided a service credit or refund for a customer within the team pricing limit
    And the team has passed the decision on to be issued
    When the credit or refund is issued
    Then the customer receives it through central billing

  Scenario: An issued credit or refund is passed to the books
    Given a credit or refund has been issued to a customer
    When the issue is passed on for recording
    Then it is recorded against the revenue of the team that decided it

  Scenario: Nothing is issued that a Product Team has not decided
    Given no Product Team has decided a service credit or refund for a customer
    And the customer's product is not being wound down
    When a credit or refund for that customer is to be issued
    Then nothing is issued

  Scenario: Unused prepayments are refunded by rule at a wind-down
    Given Product portfolio management has decided to retire, sell or spin off a product
    And a customer of the product holds an unused prepayment
    When the final refunds are issued
    Then the unused prepayment is refunded by rule under the retirement decision
    And no case decision is asked for

  Scenario: An unused prepayment is refunded pro rata within 30 days of the end date
    Given a product is being wound down and its end date has passed
    And a customer of the product holds an unused prepayment
    When the final refund is issued
    Then the refund is the unused part, pro rata, with no minimum amount
    And it goes to the original payment method within 30 days after the end date

  Scenario: A credit or refund above the team pricing limit is issued only with the recorded exception
    Given a Product Team has decided a service credit or refund above the team pricing limit
    When Governance's recorded exception approving it does not come with the decision
    Then nothing is issued
    And when the recorded exception comes with the decision, the credit or refund is issued as decided

  Scenario: A discretionary credit at a wind-down is issued only as decided
    Given a product is being wound down
    When a discretionary credit for one of its customers is to be issued
    Then it is issued only as decided in Customer success & accounts
    Or, once the team is gone, as decided in Product portfolio management

  Scenario: Billing ends only after the final refunds
    Given a product is being wound down
    When every unused prepayment has been refunded
    Then the refunds issued are passed to billing service configuration
    And billing for the product may then end

  Scenario: Issuing does not reopen the team's decision
    Given a Product Team has decided a service credit or refund for a customer within the team pricing limit
    When the decision is taken up for issue
    Then it is issued as the team decided it
    And the decision is not approved, changed or refused in Revenue collection & billing operations
