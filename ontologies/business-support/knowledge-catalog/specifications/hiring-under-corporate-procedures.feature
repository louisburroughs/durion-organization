# id: bss:catalog/specification/hiring-under-corporate-procedures
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-membership-coordinator
# capability: bss:capability/hiring-under-corporate-procedures
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/hire-approval-on-published-conditions,
#        pt:catalog/invariant/consensus-not-voting (as the Business Support domain map and the operating model extend it to this team)
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Consensus decisions & escalation", "Membership & hiring");
#          ontologies/business-support/domain-models/journey-map.md ("Hiring a Business Support Team member", stages 6 and 7 and outcome);
#          ontologies/management/domain-models/journey-map.md ("Employing a person a team has selected", stages 1 and 9);
#          ontologies/management/domain-models/domain-map.md (Decisions from review: hire approval; who makes the offer, 4 December 2026);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 3; Team Management other 18; open register bss-067);
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-104);
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-06)
# Not specified because undecided: a hire that does not fit corporate personnel and budget procedures (not yet defined);
#          a selected person who withdraws; what the team does with
#          its vacancy after a decline. See Open questions in capabilities/hiring-under-corporate-procedures.md.
# Decided 5 December 2026 (Management domain map, Decisions from review): there is no budget confirmation and no budget
#          condition on the hand-over; the budget check is the team's own, before the vacancy is opened.
# Decided 5 December 2026: the outcome of consensus facilitation and escalation only returns the selection to the team;
#          nobody is handed over on it alone.
Feature: Hiring under corporate procedures
  Carrying a selected candidate through hiring within corporate personnel and budget procedures.

  Background:
    Given a vacancy of the Business Support Team opened within corporate hiring procedures for a published role

  Scenario: The team's selected candidate is handed over for employment
    Given the Business Support Team has selected a candidate by consensus
    When the Business Support membership coordinator hands the selected hire over to the Management Team
    Then the selected hire and the published role are passed to Talent acquisition for employment
    And the choice of person remains the team's

  # Steward survey, Team Management 3 (7 December 2026).
  Scenario: Only the team hands its selected hire over
    Given the Business Support Team asked Candidate screening support to screen its candidates
    And the team has selected a candidate by consensus
    When the selected hire is to be handed over to the Management Team
    Then the team hands the selected hire over through Hiring under corporate procedures
    And Candidate screening support hands nothing over from the applicant record

  Scenario: Nobody is handed over without the team's selection
    Given the Business Support Team has not reached consensus on any candidate
    When the hire is to be carried through
    Then no selected hire is handed over to the Management Team

  # Decision of 5 December 2026 (Management domain map, Decisions from review): "When a hiring decision has gone through
  # consensus facilitation and escalation, does the outcome count as the team's own decision?"
  Scenario: Nobody is handed over on the outcome of an escalation alone
    Given the Business Support Team has not reached consensus on any candidate
    And the matter has gone through consensus facilitation and escalation
    And the escalation has given its outcome, which on a hiring decision is input (K-03)
    When the hire is to be carried through
    Then no selected hire is handed over to the Management Team
    And a hire can be handed over only when the team itself has selected a candidate by consensus

  Scenario: Carrying the hire through does not offer or employ
    Given the Business Support Team has handed over the person it selected
    When the hire is carried through
    Then the offer of employment is made by the Management Team
    And the employment agreement is handled in the Management Team
    And the Business Support Team does not employ the person itself

  Scenario: A hire declined on a published condition does not place the person in the team
    Given the Business Support Team has handed over the person it selected
    When the Management Team declines the hire because a published condition of employment is not met
    Then the person is not placed in the Business Support Team
    And the decline rests on that published condition only

  Scenario: The new employee is placed in the team
    Given the Business Support Team has handed over the person it selected
    When the Management Team hands the person back as an employee of Durion
    Then the person is placed in the Business Support Team
    And the new member passes to onboarding by the team
