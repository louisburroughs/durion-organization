# id: bss:catalog/specification/operating-budget-management
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-budget-steward
# capability: bss:capability/operating-budget-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/published-roles-and-base-pay,
#        pt:catalog/invariant/consensus-not-voting (as the Business Support domain map and the operating model extend it to this team)
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Team budget & profit-share allocation", "Consensus decisions & escalation");
#          ontologies/business-support/domain-models/journey-map.md ("Hiring a Business Support Team member", stages 1 to 3;
#          "Setting and managing the team's operating budget", stage 2);
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026);
#          mgmt:catalog/specification/common-operating-budget-planning (the common version);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 9, Team Management 10,
#          People Enablement 9, Service Management 1)
# Scope: the hiring journey, stage 2, and the points the steward survey settled (Team Management 9 and 10,
#          People Enablement 9, Service Management 1). Setting the
#          budget and the rest of managing spending through the period are not specified.
# Not specified because undecided: what the team does after a result of "does not fit"; what "the existing budget" covers
#          when the budget later changes; how a planned vacancy is costed; fit with corporate personnel and budget
#          procedures (not yet defined). See Open questions in capabilities/operating-budget-management.md.
# Decided 5 December 2026: the check starts from a stated staffing need, not from a consensus decision.
# Decided 5 December 2026: the check is the team's own and gives a result only; there is no budget confirmation.
# Decided 5 December 2026: the result binds; the vacancy cannot be opened until the hire fits the existing budget.
# Decided 7 December 2026 (steward survey, Team Management 9 and 10): a budget check comes before a staffing need or
#          outside help; spending that diverges changes the budget only by consensus.
# Decided 7 December 2026 (steward survey, People Enablement 9 and Service Management 1): a role buys within the agreed
#          budget and the Management Team's limits with no consensus per purchase; outside help in a coaching or legal
#          shortfall is bought from the team's own budget, after its budget check.
Feature: Operating budget management
  Setting and managing the Business Support Team's own operating budget.

  Background:
    Given the Business Support Team has an operating budget

  Scenario: The cost of a planned vacancy is set against the team's operating budget
    Given a staffing need has been stated
    And the cost of the planned vacancy has been supplied
    When the Business Support budget steward sets the cost against the team's operating budget
    Then the team knows whether the planned vacancy fits its operating budget
    And the team has the result before the vacancy is opened

  @proposed
  Scenario: The cost set against the budget is that of a planned vacancy, never of a person
    Given a staffing need has been stated
    And the team has not yet selected a candidate
    When the Business Support budget steward sets the cost of the planned vacancy against the team's operating budget
    Then the result names the planned vacancy and its published role
    And it names no candidate and no person's pay

  # Decision of 5 December 2026 (Management domain map, Decisions from review).
  Scenario: A planned vacancy that does not fit the budget stops the vacancy
    Given a staffing need has been stated
    And the team's own check gives the result that the planned vacancy does not fit the team's existing operating budget
    When the vacancy is to be opened
    Then the vacancy is not opened
    And the team's consensus to open the vacancy cannot be taken on that result
    And the vacancy cannot be opened until the hire fits the existing budget
    And no role and no other team approves or confirms the result

  # Decision of 5 December 2026: the two options below were put to the steward and not chosen.
  Scenario: A vacancy that does not fit is not opened by the team agreeing to open it anyway
    Given a staffing need has been stated
    And the team's own check gives the result that the planned vacancy does not fit the team's existing operating budget
    When the team's members agree to open the vacancy anyway
    Then the vacancy is not opened

  Scenario: A vacancy that does not fit is not opened by changing the budget first
    Given a staffing need has been stated
    And the team's own check gives the result that the planned vacancy does not fit the team's existing operating budget
    When the team changes the budget by consensus first so that the hire would fit
    Then the vacancy is not opened

  Scenario: A change to the operating budget is the team's decision
    When the Business Support budget steward proposes a change to the team's operating budget
    Then the operating budget stays as it was until the team agrees the change by consensus

  # Steward survey, Team Management 9 (7 December 2026).
  Scenario: A budget check comes before a staffing need or outside help
    Given no present member can cover a responsibility, or the team is short of capacity
    When the team is to decide between a staffing need and outside help
    Then the team's own budget check is made first
    And the team then decides between the two by consensus
    And no role and no other team approves or confirms the result of the check

  # Steward survey, Team Management 10 (7 December 2026).
  Scenario: Spending that diverges changes the budget only by consensus
    Given the team's spending diverges from its operating budget
    When the divergence is acted on
    Then the work plan is adjusted in Project management under the team's usual planning agreement
    And the operating budget itself changes only if the team agrees the change by consensus

  # Steward survey, People Enablement 9 (7 December 2026).
  Scenario: A purchase within the agreed budget needs no consensus of its own
    Given the people-practice trainer judges an outside training programme fit
    And its cost fits the team's agreed operating budget and the Management Team's limits
    When the trainer buys the programme
    Then no consensus decision of the team is asked for that purchase
    And Payables, in the Management Team, pays

  # Steward survey, Service Management 1 (7 December 2026).
  Scenario: Outside help in a shortfall is bought from the team's own budget
    Given the team lacks coaching or legal capacity
    And the team's own budget check shows that outside help fits its operating budget
    When the team chooses outside help by consensus
    Then the help is bought from the team's own operating budget, within its limits
    And the purchase goes through sourcing advice, a contract and signature routing before the engagement
