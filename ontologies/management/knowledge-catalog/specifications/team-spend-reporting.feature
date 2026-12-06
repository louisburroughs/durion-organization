# id: mgmt:catalog/specification/team-spend-reporting
# status: draft
# steward: TBD
# capability: mgmt:capability/team-spend-reporting
# sources: ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Payables;
#          Decisions from review, "Who owns employee expenses, company cards and financial fraud?"),
#          ontologies/management/domain-models/context-map.md (Payables rows for Product Teams, the
#          Business Support Team and the Technical Team; Payables to Accounting & financial reporting),
#          ontologies/business-support/domain-models/journey-map.md (Advising a team on its budget, stage 2)
# rules: mgmt:catalog/policy/spend-reported-back-to-each-team
# Not covered, because undecided: whether supplier spend is in the report; how the team's budget
# reaches the report; the schedule and the period, and spend of a period that is not closed; who
# besides the team may read its report (including Business Support's advisors); whether the report
# shows which person claimed or spent; the Management Team's own report (no context-map row).
# See Open questions in capabilities/team-spend-reporting.md.
Feature: Team spend reporting

  Scenario: A team's expense and company-card spend is reported back to it against its budget
    Given a team has its accounts in the books
    And expense and company-card spend that belongs to the team is recorded in those books
    And the team's budget is available to set the spend against
    When the spend report for the team is issued
    Then the team has its expense and company-card spend reported against its budget

  Scenario: The spend report agrees with the team's books
    Given expense and company-card spend that belongs to a team is recorded in the team's books
    When the spend report for the team is issued
    Then the spend in the report is the spend recorded in the team's books
    And nothing in the books is changed by the report

  Scenario Outline: Every team is reported its own spend
    Given expense and company-card spend that belongs to <team> is recorded in its books
    When the spend report for <team> is issued
    Then the report goes to <team>

    Examples:
      | team                      |
      | a Product Team            |
      | the Business Support Team |
      | the Technical Team        |

  Scenario: The spend report is information and decides nothing for the team
    Given a spend report has been issued for a Product Team
    When the Team finance steward reads it
    Then the team's budget is unchanged by the report
    And nothing in the report approves or refuses the team's spending
    And what to do about the spend remains the team's decision

  Scenario: A team drafting its budget has its recorded spend to hand
    Given a spend report has been issued for a Product Team
    And the team starts drafting or revising its operating budget
    When the Team finance steward reads the team's spend report
    Then the team has its recorded spend to set beside its product results and its forecast
    And the decision on the budget remains the team's
