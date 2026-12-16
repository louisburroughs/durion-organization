# id: bss:catalog/specification/credit-and-refund-advice
# status: accepted
# version: 1.0.0
# steward: bss:role/service-credit-financial-advisor
# capability: bss:capability/credit-and-refund-advice
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Financial Advisory; scope decision "Funding"; Decisions from review),
#          ontologies/business-support/domain-models/context-map.md (Product Teams, row "Advice on the financial effect of a service credit or refund"),
#          ontologies/business-support/knowledge-graph/graph.yaml (bss:journey/credit-refund-financial-effect),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 10; Go-to-Market 7),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-090, Q-093),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-20, P-31, P-64, bss3-031, R-31),
#          ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-23),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-065)
# rules: bss:catalog/policy/financial-advice-is-advisory,
#        bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
# Roles named here are accepted roles (approval round 4a). Scenarios cover only what recorded sources settle.
# No scenario is written for: the review after the effect; the measure against the team pricing limit
# (decided, P-31, P-64, P-17, P-03, bss4-045 and P-18 A, but not yet published, and the cap has no dollar amount). Each is an open question in the capability entry.
Feature: Credit and refund advice
  Advises a team on the financial effect of the service credits and refunds it is considering or has promised.
  The team decides; advice never becomes approval.

  Background:
    Given a Product Team in which a customer's service credit or refund is handled in Customer success & accounts

  Scenario Outline: A team is told the financial effect of a service credit or refund
    Given product results for the team's product are available from Product economics & profit participation
    And the team <position> a service credit or refund to a customer
    When the team asks the Business Support Team for advice on its financial effect
    Then the Customer success partner receives advice on what the service credit or refund does to the team's costs, product P&L and profit participation
    And the decision on the service credit or refund stays with the team

    Examples:
      | position       |
      | is considering |
      | has promised   |

  Scenario: The team decides, whatever the advice says
    Given the team has received advice on the financial effect of a service credit it is considering
    When the team decides the service credit in Customer success & accounts
    Then the team's decision stands
    And no approval from the Business Support Team is needed for the decision

  Scenario: The advice covers the financial effect and not what the contract obliges
    Given the team asks what the customer contract obliges for the same service credit or refund
    When the advice on the financial effect is given
    Then the advice says nothing on what the contract obliges
    And the question of what the contract obliges is advised in Contract support

  Scenario: Advice issues nothing and records nothing in the books
    When the team receives advice on the financial effect of a service credit or refund
    Then no service credit or refund is issued by the Business Support Team
    And no entry in the books is made by the Business Support Team
    And no charge for the advice is made to the team

  Scenario: No limit of its own applies to a service credit or refund
    When the advice considers which limit the service credit or refund falls under
    Then the limit is the team pricing limit published in the service catalog
    And no separate limit for service credits and refunds is applied

  Scenario: An issued credit or refund reaches the team's budget tracking from the books
    Given a service credit or refund has been issued to a customer of the team
    When the team compares its actuals with its budget
    Then the cost of the credit or refund reaches the team from the books as a cost that reduces net subscription profit
    And nothing for the comparison comes from the Business Support Team's advice

  # Second confirmation cycle, Q-090 (10 December 2026); an extension of Financial Advisory 5.
  Scenario: Without product results, partial advice still goes out
    Given the team's product has no product results yet
    When the team asks for advice on the financial effect of a service credit or refund
    Then the Customer success partner receives partial advice on the effect the credit or refund itself has on the team's costs and budget
    And the advice names the missing inputs
    And the decision on the service credit or refund stays with the team

  # Second confirmation cycle, Q-093 (10 December 2026); Go-to-Market 7; Strategy & Governance 5; FINAL-SET pt-022; mgmt2-010.
  Scenario: A credit or refund above the limit is advised on and goes to Governance as a request
    Given the service credit or refund the team is considering would fall above the team pricing limit
    When the team receives advice on its financial effect
    Then the advice states the effect and that the credit or refund is above the limit
    And the advice does not make a request to Governance on the team's behalf
    And a credit or refund the team still wants goes to Governance as a request for a recorded exception

  # Third open register, P-20 (10 December 2026).
  Scenario: A credit or refund counts in profit participation through the P&L
    Given the team asks what a service credit or refund does to its profit participation
    When the advice on the financial effect is given
    Then the advice states that the credit or refund is booked as a cost in the period the books record it
    And that it so lowers that period's profit and the team's profit participation
    And that a closed period is never reopened
    And no profit participation figure is calculated or issued by the advice
