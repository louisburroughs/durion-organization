# id: pt:catalog/specification/new-member-onboarding
# status: accepted
# version: 1.0.0
# steward: pt:role/membership-coordinator
# capability: pt:capability/new-member-onboarding
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/policy/team-keeps-its-own-tmlu-records, pt:catalog/policy/team-selects-its-own-members
# sources: ontologies/management/domain-models/journey-map.md (Employing a person a team has selected, stage 9);
#          ontologies/product-team/domain-models/journey-map.md (Integrating a new or successor member, stages 2 and 4);
#          ontologies/product-team/domain-models/context-map.md (link "new members");
#          mgmt:catalog/contract/new-hire-intake (guarantee 6)
# Not specified because undecided: what the team receives at the hand-back beyond the fact of employment; when
# onboarding has ended ("enough knowledge of the product"); what happens when devices and accounts are not ready,
# or when the person leaves or the employment does not hold after onboarding has started; members who arrive by
# transfer, exchange or a team rebuild. See Open questions in capabilities/new-member-onboarding.md.
# Decided 7 December 2026 (ontologies/technical/domain-models/decisions-steward-survey.md, Talent Development 10):
# Technical Team mentor matching is a service on the team's request, not a step of onboarding; no scenario needed.
Feature: New member onboarding
  Bringing a new or successor member into the team and preparing them to build,
  operate and support its product.

  Scenario: An employee handed back to the team is brought into the team
    Given a Product Team has selected a person
    And New-hire intake has handed the person back to the team as an employee
    When the Membership coordinator receives the new member for the team
    Then the new member is introduced to the team, its product and its ways of working

  Scenario: The new member goes on to negotiate their first commitments
    Given a new member has been received by the team
    When the new member is passed on to negotiate their first commitments
    Then the TMLU steward schedules the new member's first TMLU negotiation
    And the new member is among the members available to hold the team's responsibilities

  Scenario: Onboarding does not set the new member's commitments
    Given a new member is being onboarded
    When the new member is introduced to the team, its product and its ways of working
    Then no commitment of the new member is set by the onboarding
    And the new member's TMLU is kept only in the team's own TMLU records

  Scenario: A successor member is brought up to speed on a responsibility held by one member only
    Given a new member joins as a successor for a responsibility held by one member only
    When the new member is onboarded
    Then the Continuity steward takes part in bringing the successor up to speed on that responsibility
