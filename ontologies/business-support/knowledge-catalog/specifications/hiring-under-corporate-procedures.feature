# id: bss:catalog/specification/hiring-under-corporate-procedures
# status: draft
# steward: TBD
# capability: bss:capability/hiring-under-corporate-procedures
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/hire-approval-on-published-conditions,
#        pt:catalog/invariant/consensus-not-voting (as the Business Support domain map and the operating model extend it to this team)
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Consensus decisions & escalation", "Membership & hiring");
#          ontologies/business-support/domain-models/journey-map.md ("Hiring a Business Support Team member", stages 6 and 7 and outcome);
#          ontologies/management/domain-models/journey-map.md ("Employing a person a team has selected", stages 1 and 9);
#          ontologies/management/domain-models/domain-map.md (Decisions from review: hire approval; who makes the offer, 4 December 2026)
# Not specified because undecided: a hire that does not fit corporate personnel and budget procedures (not yet defined);
#          a team budget that is not confirmed for the hire; a selected person who withdraws; what the team does with
#          its vacancy after a decline. See Open questions in capabilities/hiring-under-corporate-procedures.md.
Feature: Hiring under corporate procedures
  Carrying a selected candidate through hiring within corporate personnel and budget procedures.

  Background:
    Given a vacancy of the Business Support Team opened within corporate hiring procedures for a published role

  Scenario: The team's selected candidate is handed over for employment
    Given the Business Support Team has selected a candidate by consensus
    And the Business Support budget steward has confirmed the team budget for the hire
    When the Business Support membership coordinator hands the selected hire over to the Management Team
    Then the selected hire and the published role are passed to Talent acquisition for employment
    And the choice of person remains the team's

  Scenario: Nobody is handed over without the team's selection
    Given the Business Support Team has not reached consensus on any candidate
    When the hire is to be carried through
    Then no selected hire is handed over to the Management Team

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
