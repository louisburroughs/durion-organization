# id: mgmt:catalog/specification/team-and-consolidated-bookkeeping
# status: draft
# steward: TBD
# capability: mgmt:capability/team-and-consolidated-bookkeeping
# sources: ontologies/management/domain-models/domain-map.md (Finance & Investor Relations; Accounting & financial reporting),
#          ontologies/management/domain-models/context-map.md (links of Accounting & financial reporting; Business Support Team rows),
#          ontologies/product-team/domain-models/domain-map.md (Team budget & P&L)
# rules: mgmt:catalog/policy/books-kept-per-team-and-consolidated
# Not covered, because undecided: registering a team's agreed operating budget in the books
# (pt:journey/operating-budget-setting, stage 6: no agreed message carries it); an item that belongs to a
# closed period; a cost shared by several teams; who besides Business Support reads a team's books;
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
