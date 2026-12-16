# id: tech:catalog/specification/external-training-and-certification
# status: accepted
# version: 1.0.0
# steward: tech:role/mentor
# capability: tech:capability/external-training-and-certification
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: graph description, mode and mode reason of tech:capability/external-training-and-certification (candidate),
#          ontologies/technical/domain-models/journey-map.md (Arranging external training or certification for a
#          member, trigger, stages 1, 3, 5 and 6, outcome), tech:catalog/contract/development-planning (guarantee 3),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 5; Talent Development 8 as amended)
# rules: mgmt:catalog/invariant/only-management-ends-employment, mgmt:catalog/policy/published-roles-and-base-pay
# Decided (open-register/FINAL-SET.md, tech-061): the purchase route within an agreed line.
# Decided (open-register-3/FINAL-SET.md, P-82): no separate limit; the agreed training budget line is the limit,
# covered by "Paid training is checked against the team's agreed budget".
# Not covered, because undecided: what
# follows when the member does not complete or the training provider cannot deliver; the member leaving while an
# arrangement is open.
# See Open questions in capabilities/external-training-and-certification.md.
Feature: External training and certification

  @proposed
  Scenario: A training arrangement is proposed for a skill mentoring and experiments do not cover
    Given a member has an agreed development plan
    And the Mentor or the Capability assessor has found a skill in the plan that mentoring and experiments do not cover
    When a course or certification from a training provider is sought for that skill
    Then a training arrangement is proposed for the member, naming the training provider and the course or certification
    And the proposed arrangement is not yet in effect

  @proposed
  Scenario: A proposed arrangement takes no effect until the Mentor approves it
    Given a training arrangement has been proposed for a member
    And the Mentor has not approved it
    When the member's training is asked for
    Then the proposal is not given as the member's training arrangement
    And neither the team's budget nor the member's time is committed to it

  Scenario: No arrangement is proposed for a skill outside the member's development plan
    Given a member has no agreed development plan, or the skill sought is not in the member's plan
    When a training arrangement is asked for the member
    Then no training arrangement is proposed

  Scenario: A completed course passes to application in experiments
    Given a training arrangement for a member has been approved
    And the member has completed the course or obtained the certification
    When the completion is noted
    Then the Mentor has the completion for the member's application of the new skill in experiments

  Scenario: Paid training is checked against the team's agreed budget
    Given a paid training arrangement has been proposed for a member
    When the Mentor approves it
    Then its cost is checked against the team's agreed budget in Team budget & profit-share allocation
    And within an agreed budget line the arrangement stands with no further decision
    And outside every agreed line it does not stand until the team agrees a budget change by consensus

  Scenario: Paid training within an agreed line is bought by the team without further approval
    Given a paid training arrangement has been approved by the Mentor
    And its cost falls within a line of the team's agreed budget
    When the team makes the purchase
    Then the team buys it without further approval
    And Business Support's procurement advice is available as advice and not as a gate
    And a change to the budget goes to the team's consensus

  Scenario: A completion is kept in the Technical Team's own record
    Given a member has completed a course or obtained a certification under an approved arrangement
    When the completion is noted
    Then the completion is recorded in Mentoring & skill growth
    And it is not reported to the Management Team

  Scenario: Training leaves employment, role and base pay as the Management Team set them
    Given a member has completed a course or obtained a certification
    When the completion is noted
    Then the member's employment and placement remain as the Management Team set them
    And the member's published role and base pay are unchanged
