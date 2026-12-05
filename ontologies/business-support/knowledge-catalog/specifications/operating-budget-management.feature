# id: bss:catalog/specification/operating-budget-management
# status: draft
# steward: TBD
# capability: bss:capability/operating-budget-management
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/published-roles-and-base-pay,
#        pt:catalog/invariant/consensus-not-voting (as the Business Support domain map and the operating model extend it to this team)
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Team budget & profit-share allocation", "Consensus decisions & escalation");
#          ontologies/business-support/domain-models/journey-map.md ("Hiring a Business Support Team member", stages 1 to 3;
#          "Setting and managing the team's operating budget", stage 2);
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026);
#          mgmt:catalog/specification/common-operating-budget-planning (the common version)
# Scope: the hiring journey, stage 2, only. Setting the budget and managing spending through the period are not specified.
# Not specified because undecided: what the team does after a result of "does not fit"; what "the existing budget" covers
#          when the budget later changes; how a planned vacancy is costed; fit with corporate personnel and budget
#          procedures (not yet defined). See Open questions in capabilities/operating-budget-management.md.
# Decided 5 December 2026: the check starts from a stated staffing need, not from a consensus decision.
# Decided 5 December 2026: the check is the team's own and gives a result only; there is no budget confirmation.
# Decided 5 December 2026: the result binds; the vacancy cannot be opened until the hire fits the existing budget.
Feature: Operating budget management
  Setting and managing the Business Support Team's own operating budget.

  Background:
    Given the Business Support Team has an operating budget
    And a staffing need has been stated

  Scenario: The cost of a planned vacancy is set against the team's operating budget
    Given the cost of the planned vacancy has been supplied
    When the Business Support budget steward sets the cost against the team's operating budget
    Then the team knows whether the planned vacancy fits its operating budget
    And the team has the result before the vacancy is opened

  Scenario: The cost set against the budget is that of a planned vacancy, never of a person
    Given the team has not yet selected a candidate
    When the Business Support budget steward sets the cost of the planned vacancy against the team's operating budget
    Then the result names the planned vacancy and its published role
    And it names no candidate and no person's pay

  # Decision of 5 December 2026 (Management domain map, Decisions from review).
  Scenario: A planned vacancy that does not fit the budget stops the vacancy
    Given the team's own check gives the result that the planned vacancy does not fit the team's existing operating budget
    When the vacancy is to be opened
    Then the vacancy is not opened
    And the team's consensus to open the vacancy cannot be taken on that result
    And the vacancy cannot be opened until the hire fits the existing budget
    And no role and no other team approves or confirms the result

  # Decision of 5 December 2026: the two options below were put to the steward and not chosen.
  Scenario: A vacancy that does not fit is not opened by the team agreeing to open it anyway
    Given the team's own check gives the result that the planned vacancy does not fit the team's existing operating budget
    When the team's members agree to open the vacancy anyway
    Then the vacancy is not opened

  Scenario: A vacancy that does not fit is not opened by changing the budget first
    Given the team's own check gives the result that the planned vacancy does not fit the team's existing operating budget
    When the team changes the budget by consensus first so that the hire would fit
    Then the vacancy is not opened

  Scenario: A change to the operating budget is the team's decision
    When the Business Support budget steward proposes a change to the team's operating budget
    Then the operating budget stays as it was until the team agrees the change by consensus
