# id: mgmt:catalog/specification/common-vacancy-definition
# status: draft
# steward: TBD
# capability: mgmt:capability/common-vacancy-definition
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/published-roles-and-base-pay,
#        pt:catalog/invariant/consensus-not-voting (as each team's domain map and the operating model extend it to that team)
# sources: bss:catalog/specification/vacancy-definition; mgmt:catalog/contract/hiring-procedures (guarantee 1);
#          ontologies/management/domain-models/journey-map.md ("Common journey shapes", Hiring a team member, stages 1 to 3)
# A slot: written once for "the team" (any of the four). Roles are named generically and bound per team.
# Generalized from the one filler's specification (Business Support Team); what is specific to that team is listed in
# "Differences between the teams' versions" in capabilities/common-vacancy-definition.md.
# Not specified because undecided: whether opening a vacancy needs a Management Team step beyond following the procedures;
#          a vacancy that does not fit corporate personnel and budget procedures
#          (not defined); what follows when the role is not published; a vacancy that is withdrawn or changed.
# Decided 5 December 2026: no budget confirmation is a condition of opening the vacancy; the team weighs the result of
#          its own budget check in the consensus to open.
# Decided 5 December 2026: the result of that check binds; the vacancy cannot be opened until the hire fits the existing
#          budget. A condition on the result of the team's own check, not a confirmation. What the team does after a
#          result of "does not fit" is not specified (undecided).
Feature: Vacancy definition (common)
  The team describes the vacancy it opens: the role and what it needs, within the corporate hiring procedures.

  Background:
    Given the Management Team has published the hiring procedures
    And the team has identified a need for a new member

  # The approval step rests on the Business Support filler only (entry, Differences, 3).
  Scenario: The team's vacancy is opened for a published role within the hiring procedures
    Given the result of the team's own check is that the planned hire fits the team's existing operating budget
    And the team has agreed by consensus to open a vacancy
    And the role the team needs to fill is in the published role and pay frameworks
    And the role description has been approved
    When the team's membership role asks for the vacancy to be opened
    Then the vacancy is opened within corporate hiring procedures for that published role
    And the vacancy carries the published base pay for the role

  # Decision of 5 December 2026 (Management domain map, Decisions from review).
  Scenario: No vacancy is opened for a hire that does not fit the team's budget
    Given the result of the team's own check is that the planned hire does not fit the team's existing operating budget
    When a vacancy is to be defined or opened for the need
    Then no vacancy is opened
    And the vacancy cannot be opened until the hire fits the existing budget
    And no role and no other team is asked to approve or confirm the budget for the hire

  Scenario: No vacancy is defined without the team's consensus
    Given the team has not agreed by consensus to open a vacancy
    When a vacancy is to be defined for the need
    Then no role description is put forward
    And no vacancy is opened

  # Decision of 5 December 2026 (Management domain map, Decisions from review): "When a hiring decision has gone through
  # consensus facilitation and escalation, does the outcome count as the team's own decision?"
  Scenario: No vacancy is opened on the outcome of an escalation alone
    Given the team has not agreed by consensus to open a vacancy
    And the matter has gone through consensus facilitation and escalation
    And the escalation has given its direction
    When a vacancy is to be defined for the need
    Then no role description is put forward
    And no vacancy is opened
    And the vacancy can be opened only when the team itself has agreed by consensus to open it

  Scenario: A role description is not put forward until it is approved
    Given the team has agreed by consensus to open a vacancy
    And a role description has been drafted from the need
    And the role description has not been approved
    When the vacancy is to be opened
    Then the vacancy is not asked to be opened on the drafted role description

  Scenario: No vacancy is opened for a role that is not published
    Given the team has agreed by consensus to open a vacancy
    And the role the team needs to fill is not in the published role and pay frameworks
    When the team's membership role asks for the vacancy to be opened
    Then no vacancy is opened for that role
    And the vacancy definition sets no role and no base pay of its own
