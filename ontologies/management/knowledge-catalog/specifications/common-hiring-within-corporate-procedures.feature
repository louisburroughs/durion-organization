# id: mgmt:catalog/specification/common-hiring-within-corporate-procedures
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-membership-steward
# capability: mgmt:capability/common-hiring-within-corporate-procedures
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/hire-approval-on-published-conditions,
#        pt:catalog/invariant/consensus-not-voting
# sources: pt:catalog/specification/member-selection-and-hiring; bss:catalog/specification/hiring-under-corporate-procedures;
#          tech:catalog/specification/hiring-within-corporate-procedures; mgmt:catalog/specification/team-hiring-within-procedures;
#          ontologies/management/domain-models/journey-map.md ("Common journey shapes", stage 7);
#          ontologies/management/domain-models/domain-map.md (Decisions from review: hire approval; who makes the offer,
#          4 December 2026; abstract and concrete journeys, 4 and 5 December 2026)
# A slot: written once for "the team"; each team's filler adds only bindings and recorded differences.
# Not specified because undecided: a hire that does not fit corporate personnel and budget procedures (not yet defined);
#          a selected person who withdraws; what the team does with its vacancy after a decline.
#          See the entry's Differences and Open questions.
# Decided 5 December 2026: no budget confirmation is a condition of the hand-over (the budget check is the team's own).
# Decided 5 December 2026: the outcome of consensus facilitation and escalation is not the team's selection; it only
#          returns the matter to the team, and nobody is handed over for employment on it alone. Decided (K-04;
#          mgmt5-021): nobody is handed over until the team agrees, and the team may withdraw the need.
Feature: Hiring within corporate procedures (common)
  The team hands its selected hire over for employment and follows the corporate hiring procedures.

  Background:
    Given a team
    And a vacancy of the team opened within corporate hiring procedures for a published role

  Scenario: The team's selected hire is handed over for employment
    Given the team has selected a candidate by consensus
    When the selected hire is handed over to the Management Team
    Then the selected hire and the published role are passed to the Management Team for employment
    And the choice of person remains the team's

  Scenario: Nobody is handed over without the team's selection
    Given the team has not reached consensus on any candidate
    When the hire is to be carried through
    Then no hire is handed over to the Management Team

  # Decision of 5 December 2026 (Management domain map, Decisions from review): "When a hiring decision has gone through
  # consensus facilitation and escalation, does the outcome count as the team's own decision?"
  Scenario: Nobody is handed over on the outcome of an escalation alone
    Given the team has not reached consensus on any candidate
    And the selection has gone through consensus facilitation and escalation
    And the escalation has given its direction
    When the hire is to be carried through
    Then no hire is handed over to the Management Team
    And a hire is handed over only when the team itself has reached consensus on a candidate

  @proposed
  Scenario: The hand-over does not offer or employ
    Given the team has handed over the person it selected
    When the hire is carried through
    Then the offer of employment is made by the Management Team
    And the employment agreement is handled in the Management Team
    And the person is a member of the team once employed by Durion

  Scenario: A hire is declined only on a published condition
    Given the team has handed over the person it selected
    When the Management Team declines the hire because a published condition of employment is not met
    Then the person does not become a member of the team
    And the decline rests on that published condition only
