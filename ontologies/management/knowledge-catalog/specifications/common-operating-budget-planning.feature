# id: mgmt:catalog/specification/common-operating-budget-planning
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-budget-steward
# capability: mgmt:capability/common-operating-budget-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/invariant/consensus-not-voting (as each team's domain map and the operating model extend it to that team),
#        mgmt:catalog/policy/hiring-within-corporate-procedures, bss:catalog/policy/financial-advice-is-advisory
# sources: pt:catalog/specification/operating-budget-planning; bss:catalog/specification/operating-budget-management;
#          ontologies/management/domain-models/journey-map.md ("Common journey shapes", Hiring a team member, stage 2)
# A slot: written once for "the team" (any of the four). Roles are named generically and bound per team.
# Derived from the fillers' specifications; the Product Team's wording is kept where they differ
# (see "Differences between the teams' versions" in capabilities/common-operating-budget-planning.md).
# No amounts, periods or thresholds are stated because none is recorded.
# Not specified because undecided: what the team does after a result of "does not fit" (a revised draft budget never opens the vacancy; a later check is made in a new journey, against the budget in force then: pt2-024); where a result is recorded; how a planned hire is costed;
#          fit with corporate personnel and budget procedures (not defined).
# Decided 5 December 2026: the check is the team's own and gives a result only; there is no budget confirmation.
# Decided 5 December 2026: the result binds; the vacancy cannot be opened until the hire fits the existing budget.
Feature: Operating budget planning (common)
  The team plans and keeps its operating budget and checks a planned cost against it.

  Scenario: The team agrees its operating budget by consensus
    Given the team's budget role has drafted the team's operating budget
    When the team's members reach consensus on the draft
    Then the operating budget is agreed
    And the team records the decision

  # Journey: mgmt:journey/common-member-hiring, stage 2
  Scenario: The cost of a planned hire is set against the team's operating budget
    Given a need for a new member has been stated
    And the team's membership role has supplied the cost of the planned hire
    When the team's budget role sets that cost against the team's operating budget
    Then the team knows whether the planned hire fits its operating budget
    And the team has the result before the vacancy is opened

  Scenario: The cost set against the budget is that of a planned position, never of a person
    Given the team has not yet selected a candidate
    When the team's budget role sets the cost of the planned hire against the team's operating budget
    Then the result names the planned position
    And it names no candidate and no person's pay

  # Journey: mgmt:journey/common-member-hiring, stage 2. Decision of 5 December 2026 (Management domain map).
  Scenario: A planned hire that does not fit the budget stops the vacancy
    Given the team's own check gives the result that the planned hire does not fit the team's existing operating budget
    When the vacancy for the planned hire is to be opened
    Then the vacancy is not opened
    And the team's consensus to open the vacancy cannot be taken on that result
    And the vacancy cannot be opened until the hire fits the existing budget
    And no role and no other team approves or confirms the result

  # Decision of 5 December 2026: the two options below were put to the steward and not chosen.
  Scenario: A hire that does not fit is not opened by the team agreeing to open it anyway
    Given the team's own check gives the result that the planned hire does not fit the team's existing operating budget
    When the team's members agree to open the vacancy anyway
    Then the vacancy is not opened

  Scenario: A hire that does not fit is not opened by changing the budget first
    Given the team's own check gives the result that the planned hire does not fit the team's existing operating budget
    When the team changes the budget by consensus first so that the hire would fit
    Then the vacancy is not opened

  # The advice is kept from the Product Team's version; open for the Business Support Team's own budget (entry, Differences, 4).
  Scenario: A planned hire does not fit the budget and Business Support helps find a path
    Given the cost of a planned hire does not fit the team's operating budget
    When the team asks the Business Support Team for budget advice
    Then Business Support's budget advice sets out funding, phasing, pricing or cost alternatives
    And the Business Support Team neither approves nor refuses the hire
    And the team decides which alternative, if any, to take
    And the vacancy stays unopened until the hire fits the existing budget

  Scenario: The team cannot reach consensus on the budget or on a change to it
    Given the team's budget role has drafted the operating budget or proposed a change to it
    And the team's members do not reach consensus
    Then the operating budget stays as it was
    And the budget is not settled by a majority vote or a tie-breaker
    And the team may ask the Business Support Team to coach and advise it
