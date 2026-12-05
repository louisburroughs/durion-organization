# id: bss:catalog/specification/budget-to-actuals-tracking
# status: draft
# steward: TBD
# capability: bss:capability/budget-to-actuals-tracking
# rules: mgmt:catalog/policy/spend-reported-back-to-each-team,
#        pt:catalog/invariant/consensus-not-voting (as the Business Support domain map and the operating model extend it to this team)
# sources: ontologies/business-support/domain-models/journey-map.md ("Setting and managing the team's operating budget", stages 4 and 5);
#          ontologies/business-support/domain-models/context-map.md (Management Team: "Expense and company-card spend reported against the team's budget");
#          mgmt:catalog/contract/team-spend-reporting (guarantee 4); bss:catalog/contract/operating-budget-management (guarantee 4);
#          bss:catalog/contract/team-work-planning (guarantee 2)
# Scope: bss:journey/operating-budget-cycle, stages 4 and 5, only.
# Not specified because undecided: what counts as a divergence; the period compared; whether anything beyond the spend report
#          is compared; whether a divergence may lead to a change of the budget; who agrees an adjustment of plans.
#          See Open questions in capabilities/budget-to-actuals-tracking.md.
Feature: Budget-to-actuals tracking
  Comparing the Business Support Team's spending with its operating budget and adjusting plans when they diverge.

  Background:
    Given the Business Support Team has an operating budget
    And the Management Team has reported the team's expense and company-card spend back to it

  Scenario: The team's reported spend is compared with its operating budget
    When the reported spend is set against the team's operating budget
    Then the team knows how its spending stands against its operating budget for the period the report covers
    And the spend compared is the spend the Management Team reported

  Scenario: The comparison decides nothing for the team
    When the reported spend is set against the team's operating budget
    Then no spending of the team is approved or refused by the comparison
    And the operating budget stays as it was
    And the team's work plan stays as it was

  Scenario: A divergence is passed on for the adjustment of the team's plans
    Given the comparison shows that the team's spending diverges from its operating budget
    When the Business Support budget steward passes the divergence on for the adjustment of the team's plans
    Then the Business Support work coordinator has the divergence for a revision of the team's work plan
    And the team's current work plan stands until a revision is approved

  Scenario: A change to the budget after a divergence is the team's decision
    Given the comparison shows that the team's spending diverges from its operating budget
    When a change to the operating budget is proposed
    Then the operating budget stays as it was until the team agrees the change by consensus
