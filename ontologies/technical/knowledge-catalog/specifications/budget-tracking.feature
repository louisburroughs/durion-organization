# id: tech:catalog/specification/budget-tracking
# status: accepted
# version: 1.0.0
# steward: tech:role/team-budget-steward
# capability: tech:capability/budget-tracking
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/knowledge-graph/graph.yaml (the capability's description, relations, candidate mode and mode reason),
#          ontologies/technical/domain-models/domain-map.md (Team budget & profit-share allocation),
#          ontologies/technical/domain-models/context-map.md (Payables row into Team budget & profit-share allocation),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026: the budget, and any
#          change to it, is agreed by the team's consensus),
#          ontologies/management/domain-models/journey-map.md (team-spend-and-results-reporting stage 4),
#          ontologies/technical/domain-models/journey-map.md (budget-tracking-and-adjustment stages 1 to 3),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 2 and 3; Talent Development 8)
# rules: mgmt:catalog/policy/spend-reported-back-to-each-team, pt:catalog/invariant/consensus-not-voting
# Not covered, because undecided: what counts as a variance; what happens when no spend report reaches the team; whether
# spend of a period that is not closed is tracked. See Open questions in capabilities/budget-tracking.md.
Feature: Budget tracking
  Following the Technical Team's spending against its operating budget and adjusting plans when needed.

  Scenario: The Technical Team's spending is followed against its operating budget
    Given the Technical Team has an operating budget
    And the team's spend for a period has been reported to it from Payables (Management Team)
    When the spend is tracked
    Then the team's spending for the period is compared with its operating budget
    And the comparison shows only spend that was reported and a budget the team has set

  Scenario: An adjustment of plans is put to the team, not made by the tracking
    Given the tracked spending shows a variance from the operating budget
    When the Team budget steward and the Work coordinator prepare an adjustment of plans
    Then the adjustment is put to the team's members for their agreement by consensus
    And no plan changes until the team has agreed the adjustment

  Scenario: Tracking changes neither the budget nor the books
    Given the team's spending has been compared with its operating budget
    When the spend is tracked
    Then the operating budget is unchanged
    And the books are unchanged
    And a change to the budget remains a decision of the team by consensus

  Scenario: The spend report and the comparison decide nothing for the team
    Given the team's spend for a period has been reported to it
    When the spend is compared with the budget
    Then no spending of the team is approved or refused by the comparison
    And what to do about the spend remains the team's decision

  Scenario: Another team's spend is not tracked here
    Given another team's spend has been reported to that team against its own budget
    When that team follows its spend
    Then it follows it in its own budget tracking
    And the Technical Team's budget tracking compares nothing for that team

  Scenario: Spending within an agreed budget line is checked, not confirmed
    Given the Technical Team has agreed its operating budget with a line for a kind of spend
    And a spend of that kind is proposed, such as a member's external training
    When the spend is checked against the budget
    Then the check shows whether the spend falls within the agreed budget line
    And no new decision and no confirmation is needed for a spend within the line

  Scenario: An overspend the team cannot cover goes to facilitation, then the Management Team
    Given the team's spending exceeds its operating budget
    And the team has not been able to settle it by consensus
    When the overspend is taken further
    Then it goes to Business Support's consensus facilitation, then to the Management Team for a decision
    And the Management Team's decision binds the team once the team and facilitation have both failed

  Scenario: Paid training outside every agreed budget line is not committed
    Given Mentoring & skill growth has proposed a member's paid training
    And its cost falls outside every line of the team's agreed budget
    When the cost is checked against the budget
    Then the check shows that it falls outside the agreed budget
    And nothing is committed until the team agrees a budget change by consensus
