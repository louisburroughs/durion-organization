# id: mgmt:catalog/specification/team-spend-reporting
# status: accepted
# version: 1.0.0
# steward: mgmt:role/payables-specialist
# capability: mgmt:capability/team-spend-reporting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Payables;
#          Decisions from review, "Who owns employee expenses, company cards and financial fraud?"),
#          ontologies/management/domain-models/context-map.md (Payables rows for Product Teams, the
#          Business Support Team and the Technical Team; Payables to Accounting & financial reporting),
#          ontologies/business-support/domain-models/journey-map.md (Advising a team on its budget, stage 2),
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 1;
#          Finance & Investor Relations other 17),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 5; conflict 6),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-047)
# rules: mgmt:catalog/policy/spend-reported-back-to-each-team
# Not covered, because undecided: the schedule and the
# period, and spend of a period that is not closed; whether the minimum personal data in a report
# ever includes who claimed or spent; the Management Team's own report (no context-map row).
# See Open questions in capabilities/team-spend-reporting.md.
Feature: Team spend reporting

  Scenario: A team's supplier, expense and company-card spend is reported back to it against its budget
    Given a team has its accounts in the books
    And supplier, expense and company-card spend that belongs to the team is recorded in those books
    And the team's budget is available to set the spend against
    When the spend report for the team is issued
    Then the team has its supplier, expense and company-card spend reported against its budget in one report

  Scenario: The spend report goes to the team, which shares it with Financial Advisory
    Given the spend report for a team has been issued
    When the report is sent out
    Then the team receives it
    And no copy goes from Payables to Business Support's Financial Advisory
    And the report reaches Financial Advisory only when the team shares it with its request for advice

  Scenario: The spend report is set against the budget held in the books
    Given a team has registered its agreed budget in the books
    When the spend report for the team is issued
    Then the spend is set against the budget held in the books
    And Payables holds no register of the team's budget

  # Proposal, resting on Finance & Investor Relations 1 and conflict 6 (second confirmation cycle, Q-047)
  @proposed
  Scenario: A team with no registered budget is reported its spend only
    Given a team has its accounts in the books and spend that belongs to it is recorded there
    And the team has not yet registered an agreed budget in the books
    When the spend report for the team is issued
    Then the report carries the team's spend only
    And it states that no agreed budget is registered
    And nothing is shown as a budget the team has not set

  Scenario: The spend report passes on only aggregates or the minimum needed
    Given spend that belongs to a team includes employee expense claims and company-card spend
    When the spend report for the team is issued
    Then the report carries only aggregates or the minimum personal data needed

  Scenario: The spend report agrees with the team's books
    Given supplier, expense and company-card spend that belongs to a team is recorded in the team's books
    When the spend report for the team is issued
    Then the spend in the report is the spend recorded in the team's books
    And nothing in the books is changed by the report

  Scenario Outline: Every team is reported its own spend
    Given supplier, expense and company-card spend that belongs to <team> is recorded in its books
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
