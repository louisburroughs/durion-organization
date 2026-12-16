# id: mgmt:catalog/specification/team-and-consolidated-bookkeeping
# status: accepted
# version: 1.0.0
# steward: mgmt:role/financial-controller
# capability: mgmt:capability/team-and-consolidated-bookkeeping
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Finance & Investor Relations; Accounting & financial reporting),
#          ontologies/management/domain-models/context-map.md (links of Accounting & financial reporting; Business Support Team rows),
#          ontologies/product-team/domain-models/domain-map.md (Team budget & P&L),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 8, Finance 10),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 11),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development other 16)
# rules: mgmt:catalog/policy/books-kept-per-team-and-consolidated
# Not covered, because undecided: an item that belongs to a closed period; a cost shared by several teams; who besides Business Support reads a team's books;
# opening a new team's accounts. See Open questions in capabilities/team-and-consolidated-bookkeeping.md.
# The third scenario rests on the capability's candidate mode (graph), not on a recorded decision.
Feature: Team and consolidated bookkeeping

  Scenario: Revenue, payments and payroll costs are recorded in the books of the team they belong to
    Given a team has its accounts in the books
    When revenue, a payment or payroll costs that belong to the team are supplied for recording
    Then the revenue is recorded in that team's books
    And the payment is recorded
    And the payroll costs are recorded in that team's books

  Scenario: The books are kept for each team and for the corporation as a whole
    Given items have been recorded in the books of several teams
    When the books are read
    Then each team has its own accounts
    And the corporation has consolidated accounts kept from the same records

  @proposed
  Scenario: An entry that no rule posts is reviewed at the close
    Given an item was recorded without a posting rule
    When the period is closed
    Then the Financial controller has reviewed the entry

  Scenario: Business Support has each team's books and actuals to explain the team's numbers
    Given a team's revenue, payments and payroll costs are recorded in its books
    When Business Support explains that team's numbers
    Then the team books and actuals are available to Business Support

  Scenario: Keeping the books decides nothing for a team
    Given a payment a team made within its limits is supplied for recording
    When the payment is recorded in the team's books
    Then the team's spending is neither approved nor refused by the recording
    And the team's budget is unchanged

  Scenario: A team's agreed operating budget is registered in the books as a fact the team owns
    Given a team has agreed its operating budget by consensus and recorded the decision
    When the agreed budget is sent from the team's budget subdomain to Accounting & financial reporting
    Then the agreed budget is registered in the team's books
    And the registered budget is not changed by the registration
    And only the team changes its budget, by consensus

  Scenario: A team's actuals come back from the books, credits and refunds included
    Given a team's agreed budget is registered in its books
    And a service credit or refund has been issued to one of the team's customers
    When the team's actuals for the period are sent back to the team
    Then they hold all of its actuals: payroll cost, supplier, expense and card spend
    And the credit or refund is among them as a cost that reduces net subscription profit
