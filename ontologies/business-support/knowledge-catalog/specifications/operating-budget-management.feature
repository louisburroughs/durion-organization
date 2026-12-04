# id: bss:catalog/specification/operating-budget-management
# status: draft
# steward: TBD
# capability: bss:capability/operating-budget-management
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/published-roles-and-base-pay,
#        pt:catalog/invariant/consensus-not-voting (as the Business Support domain map and the operating model extend it to this team)
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Team budget & profit-share allocation", "Consensus decisions & escalation");
#          ontologies/business-support/domain-models/journey-map.md ("Hiring a Business Support Team member", stages 2, 3 and 6;
#          "Setting and managing the team's operating budget", stage 2);
#          ontologies/business-support/knowledge-graph/graph.yaml (the budget steward's contributions to Vacancy definition and
#          Hiring under corporate procedures; candidates)
# Scope: the hiring journey, stage 3, only. Setting the budget and managing spending through the period are not specified.
# Not specified because undecided: what "confirmed" means; a vacancy that does not fit the budget; how a planned vacancy
#          is costed; fit with corporate personnel and budget procedures (not yet defined).
#          See Open questions in capabilities/operating-budget-management.md.
Feature: Operating budget management
  Setting and managing the Business Support Team's own operating budget.

  Background:
    Given the Business Support Team has an operating budget
    And the team has agreed by consensus to open a vacancy

  Scenario: The cost of a planned vacancy is set against the team's operating budget
    Given the cost of the planned vacancy has been supplied
    When the Business Support budget steward sets the cost against the team's operating budget
    Then the team knows whether the planned vacancy fits its operating budget

  Scenario: The budget steward confirms the team budget for the vacancy
    Given the planned vacancy fits the team's operating budget
    When the Business Support budget steward confirms the team budget for the vacancy
    Then the budget confirmation is given to Membership & hiring

  Scenario: The budget confirmation concerns a planned vacancy, never a person
    Given the team has not yet selected a candidate
    When the Business Support budget steward confirms the team budget for the vacancy
    Then the budget confirmation names the vacancy and its published role
    And it names no candidate and no person's pay

  Scenario: A change to the operating budget is the team's decision
    Given the planned vacancy would change the team's operating budget
    When the Business Support budget steward proposes the change
    Then the operating budget stays as it was until the team agrees the change by consensus
