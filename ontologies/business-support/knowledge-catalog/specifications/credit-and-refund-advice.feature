# id: bss:catalog/specification/credit-and-refund-advice
# status: draft
# steward: TBD
# capability: bss:capability/credit-and-refund-advice
# sources: ontologies/business-support/domain-models/domain-map.md (Financial Advisory; scope decision "Funding"; Decisions from review),
#          ontologies/business-support/domain-models/context-map.md (Product Teams, row "Advice on the financial effect of a service credit or refund"),
#          ontologies/business-support/knowledge-graph/graph.yaml (bss:journey/credit-refund-financial-effect),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 10)
# rules: bss:catalog/policy/financial-advice-is-advisory,
#        bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
# Roles named here are candidates from the knowledge graph. Scenarios cover only what recorded sources settle.
# No scenario is written for: a credit or refund outside the team pricing limit; how the effect on profit participation
# is worked out; the review after the effect. Each is an open question in the capability entry.
Feature: Credit and refund advice
  Advises a team on the financial effect of the service credits and refunds it is considering or has promised
  within the team pricing limit. The team decides; advice never becomes approval.

  Background:
    Given a Product Team whose Customer success & accounts handles a customer's service credit or refund
    And product results for the team's product are available from Product economics & profit participation

  Scenario Outline: A team is told the financial effect of a service credit or refund
    Given the team <position> a service credit or refund to a customer
    When the team asks the Business Support Team for advice on its financial effect
    Then the Customer success partner receives advice on what the service credit or refund does to the team's revenue and product P&L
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
