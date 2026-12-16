# id: mgmt:catalog/specification/budget-spend-tracking
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-budget-steward
# capability: mgmt:capability/budget-spend-tracking
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, relations and candidate mode),
#          ontologies/management/domain-models/domain-map.md (Team budget & profit-share allocation; Payables; Decisions from
#          review, 5 December 2026: the budget, and any change to it, is agreed by the team's consensus),
#          ontologies/management/domain-models/journey-map.md (mgmt-operating-budget-cycle stages 4 and 5; mgmt-team-spending
#          stage 4; team-spend-and-results-reporting stage 4),
#          ontologies/management/domain-models/decisions-steward-survey.md (Team Management 17: Product Team journeys no longer use this capability)
# rules: mgmt:catalog/policy/spend-reported-back-to-each-team
# Not covered, because undecided: what counts as drift and what the team must then do; whether the corporation's own
# capital spending is tracked here; what happens when no spend report reaches the team. See Open questions in
# capabilities/budget-spend-tracking.md.
Feature: Budget spend tracking
  Following the Management Team's spending against its operating budget and adjusting plans when it drifts.

  Scenario: The Management Team's spending is followed against its operating budget
    Given the Management Team has an operating budget
    And the team's spend for a period has been reported to it
    When the spend is tracked
    Then the team's spending for the period is compared with its operating budget
    And the comparison shows only spend that was reported and a budget the team has set

  Scenario: Drift is made known so that plans are adjusted
    Given the tracked spending has drifted from the operating budget
    When the drift is found
    Then the drift is made known to the Management Team
    And plans are adjusted in the team's work planning

  Scenario: Tracking changes neither the budget nor the books
    Given the tracked spending has drifted from the operating budget
    When the spend is tracked
    Then the operating budget is unchanged
    And the books are unchanged
    And a change to the budget remains a decision of the team by consensus

  Scenario: A Product Team's spend is not tracked here
    Given a Product Team's purchase has been paid and reported against that team's budget
    When the Product Team follows its spend
    Then the Product Team follows it in its own budget tracking
    And the Management Team's budget spend tracking compares nothing for that team
