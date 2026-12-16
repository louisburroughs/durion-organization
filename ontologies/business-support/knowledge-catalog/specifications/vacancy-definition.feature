# id: bss:catalog/specification/vacancy-definition
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-membership-coordinator
# capability: bss:capability/vacancy-definition
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/published-roles-and-base-pay,
#        pt:catalog/invariant/consensus-not-voting (as the Business Support domain map and the operating model extend it to this team)
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Consensus decisions & escalation", "Membership & hiring");
#          ontologies/business-support/domain-models/journey-map.md ("Hiring a Business Support Team member", stages 1 to 3);
#          ontologies/business-support/knowledge-graph/graph.yaml (the capability, its mode reason and its role edges);
#          mgmt:catalog/contract/hiring-procedures (guarantee 1);
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026);
#          mgmt:catalog/specification/common-vacancy-definition (the common version);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4)
# Not specified because undecided: whether opening a vacancy needs a Management Team step beyond following the procedures;
#          a vacancy that does not fit corporate personnel and budget procedures
#          (not yet defined); what follows when the role is not published (whether a team may request a new role);
#          a vacancy that is withdrawn or changed. See Open questions in capabilities/vacancy-definition.md.
# Decided 5 December 2026: no budget confirmation is a condition of opening the vacancy; the team weighs the result of
#          its own budget check in the consensus to open.
# Decided 5 December 2026: the result of that check binds; the vacancy cannot be opened until the hire fits the existing
#          budget. A condition on the result of the team's own check, not a confirmation. What the team does after a
#          result of "does not fit" is not specified (undecided).
# Decided 5 December 2026: the outcome of consensus facilitation and escalation only returns the matter to the team.
Feature: Vacancy definition
  Describing the role the team needs to fill and asking for the vacancy to be opened under the corporate hiring procedures.

  Background:
    Given the Management Team has published the hiring procedures
    And the Business Support Team has identified a staffing need

  Scenario: The team's vacancy is opened for a published role within the hiring procedures
    Given the result of the team's own check is that the planned hire fits the team's existing operating budget
    And the Business Support Team has agreed by consensus to open a vacancy
    And the role the team needs to fill is in the published role and pay frameworks
    And the Business Support Team has agreed the role description by consensus
    When the Business Support membership coordinator asks for the vacancy to be opened
    Then the vacancy is opened within corporate hiring procedures for that published role
    And the vacancy carries the published base pay for the role

  # Decision of 5 December 2026 (Management domain map, Decisions from review).
  Scenario: No vacancy is opened for a hire that does not fit the team's budget
    Given the result of the team's own check is that the planned hire does not fit the team's existing operating budget
    When a vacancy is to be defined or opened for the staffing need
    Then no vacancy is opened
    And the vacancy cannot be opened until the hire fits the existing budget
    And no role and no other team is asked to approve or confirm the budget for the hire

  Scenario: No vacancy is defined without the team's consensus
    Given the Business Support Team has not agreed by consensus to open a vacancy
    When a vacancy is to be defined for the staffing need
    Then no role description is put forward
    And no vacancy is opened

  # Decision of 5 December 2026 (Management domain map, Decisions from review): "When a hiring decision has gone through
  # consensus facilitation and escalation, does the outcome count as the team's own decision?"
  Scenario: No vacancy is opened on the outcome of an escalation alone
    Given the Business Support Team has not agreed by consensus to open a vacancy
    And the matter has gone through consensus facilitation and escalation
    And the escalation has given its outcome, which on a hiring decision is input (K-03)
    When a vacancy is to be defined for the staffing need
    Then no role description is put forward
    And no vacancy is opened
    And the vacancy can be opened only when the team itself has agreed by consensus to open it

  # Steward survey, Team Management 4 (7 December 2026): the role description binds the team and is agreed by consensus;
  # the membership coordinator drafts it and confirms the record's wording.
  Scenario: A role description is not put forward until the team has agreed it
    Given the Business Support Team has agreed by consensus to open a vacancy
    And the Business Support membership coordinator has drafted a role description from the staffing need
    And the Business Support Team has not agreed the role description by consensus
    When the vacancy is to be opened
    Then the vacancy is not asked to be opened on the drafted role description
    And the membership coordinator's confirmation alone does not make the role description stand

  Scenario: No vacancy is opened for a role that is not published
    Given the Business Support Team has agreed by consensus to open a vacancy
    And the role the team needs to fill is not in the published role and pay frameworks
    When the Business Support membership coordinator asks for the vacancy to be opened
    Then no vacancy is opened for that role
    And the vacancy definition sets no role and no base pay of its own
