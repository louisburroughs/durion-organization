# id: mgmt:catalog/specification/employment-agreements
# status: accepted
# version: 1.0.0
# steward: mgmt:role/employment-and-separation-officer
# capability: mgmt:capability/employment-agreements
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources; Employment & separation;
#          Decisions from review: employment termination, roles and base pay),
#          mgmt:rag/organizational-operating-model (section 08 and TMLU section; evidence, working draft)
# rules: mgmt:catalog/policy/published-roles-and-base-pay, mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: who signs for the corporation, a selected person who does not accept,
# the terms beyond role and base pay, and the agreement's form outside the US.
# Decided (4 December 2026): the Management Team, in Talent acquisition, makes the offer on the team's
# selection; its scenarios are in offer-of-employment.feature (proposed capability). Decided (open
# register mgmt-094): the offer is conditional and comes first, then eligibility and the background
# check, hire approval, the employment agreement, hand-over on the first day.
# See Open questions in capabilities/employment-agreements.md.
Feature: Employment agreements

  Scenario: A selected hire receives an employment agreement with the corporation
    Given a Product Team has handed over the person it selected for a published role
    When the employment agreement is prepared and issued
    Then the agreement is between the corporation and the person
    And the agreement is not between the team and the person
    And the agreement carries the published role and its published base pay rate

  Scenario: The employment agreement continues when a team removes a member
    Given an employee is a member of a Product Team under an employment agreement
    When the team removes the member from the team
    Then the employment agreement stays in force
    And only the Management Team can decide to terminate the employment

  # Rests on the operating model only (working draft): "The TMLU supplements employment agreements and company policies."
  @proposed
  Scenario: The TMLU supplements the employment agreement and does not replace it
    Given an employee has an employment agreement with the corporation
    When the employee agrees a TMLU with the team
    Then the employment agreement stays in force unchanged
    And the TMLU operates within the employment agreement

  Scenario: The agreement is kept current when the employee's role changes
    Given an employee has an employment agreement carrying a published role and base pay rate
    When the employee moves to a different published role
    Then the employment agreement is updated to carry the new role and its published base pay rate

  Scenario: An employment agreement is prepared only for an approved hire
    Given a Product Team has handed over the person it has selected
    And the hire has been approved at intake against the published conditions of employment
    When the employment agreement is prepared
    Then the agreement is for an approved hire

  Scenario: No employment agreement is prepared for a hire that has been declined
    Given a hire has been declined because a published condition of employment is not met
    Then no employment agreement is prepared for that hire
