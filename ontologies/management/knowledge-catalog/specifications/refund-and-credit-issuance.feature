# id: mgmt:catalog/specification/refund-and-credit-issuance
# status: draft
# steward: TBD
# capability: mgmt:capability/refund-and-credit-issuance
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review: who owns what Durion owes
#          a customer; which Product Team subdomain decides a credit or refund; no separate limit),
#          ontologies/management/domain-models/context-map.md (Product Teams and Revenue collection & billing
#          operations; Revenue collection & billing operations to Accounting & financial reporting),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode)
# rules: mgmt:catalog/policy/books-kept-per-team-and-consolidated
# Not covered, because undecided: a credit or refund above the team pricing limit; who decides the final
# credits or refunds at a product's wind-down; a refund the billing provider does not confirm; how the
# credit or refund reaches the finance system. See Open questions in capabilities/refund-and-credit-issuance.md.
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
    When a credit or refund for that customer is to be issued
    Then nothing is issued

  Scenario: Issuing does not reopen the team's decision
    Given a Product Team has decided a service credit or refund for a customer within the team pricing limit
    When the decision is taken up for issue
    Then it is issued as the team decided it
    And the decision is not approved, changed or refused in Revenue collection & billing operations
