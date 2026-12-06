# id: bss:catalog/specification/profit-participation-calculation
# status: draft
# steward: TBD
# capability: bss:capability/profit-participation-calculation
# sources: ontologies/business-support/domain-models/domain-map.md (Financial Advisory; Decisions from review),
#          ontologies/business-support/domain-models/context-map.md (Management Team; Product Teams),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, "Who owns the profit participation rules?"),
#          ontologies/product-team/domain-models/domain-map.md (Profit participation allocation),
#          mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules
# rules: mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
# Written for bss:journey/new-product-economics, stage 5. Roles named here are candidates from the knowledge graph.
# Scenarios cover only what recorded sources settle. No scenario is written for a product still running on a
# funding envelope before profit (the journey's own gap), for the Management Team's confirmation of the figures,
# for a period that is not closed, or for the approval before issue (a candidate mode); see the capability
# entry's open questions.
Feature: Profit participation calculation
  Calculates each team's profit participation under the Management Team's profit rules
  and issues the result to the team. Business Support applies the rules and does not decide them.

  Background:
    Given a Product Team whose product has a product-level P&L view

  Scenario: A team's profit participation is calculated under the rules in force
    Given the profit participation rules in force have been received from Accounting & financial reporting
    And the rules in force cover the team's product
    When the Profit participation calculator calculates the team's profit participation
    Then the calculation applies the profit participation rules in force to the product-level P&L view
    And the team is issued its profit participation
    And the calculated allocation is returned to Accounting & financial reporting

  Scenario: A case no rule covers is returned, not decided
    Given a case arises for the team's product that no profit participation rule in force covers
    When the Profit participation calculator calculates the team's profit participation
    Then no profit participation is calculated for that case
    And the case is returned to Accounting & financial reporting as undecided
    And the Business Support Team supplies no rule of its own

  Scenario: Nothing is calculated when no rule is in force
    Given no profit participation rule is in force
    When a profit participation is asked for
    Then no profit participation is calculated
    And nothing is issued to the team

  Scenario: The calculation allocates nothing and pays nothing
    Given the team has been issued its profit participation
    When the team allocates its share to marketing, bonuses or R&D
    Then the allocation is the team's own decision
    And the Business Support Team makes no payment and records nothing in the books
