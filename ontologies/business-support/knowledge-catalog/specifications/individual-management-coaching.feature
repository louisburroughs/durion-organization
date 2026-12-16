# id: bss:catalog/specification/individual-management-coaching
# status: accepted
# version: 1.0.0
# steward: bss:role/self-management-coach
# capability: bss:capability/individual-management-coaching
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# Roles named here are roles from the graph, accepted in approval round 4a.
# Written for bss:journey/quarterly-tmlu-review, stage 4, for a member of a Product Team who asks.
# Who may start coaching, what the team is told and how help ends follow the steward survey,
# Coaching & Advice 2 to 4. No scenario covers what else is kept of an engagement, or what AI may
# be given of what the member says: both are open questions in the capability entry.
Feature: Individual management coaching
  A colleague who asks is coached on self-management
  and builds their own sustainable solutions.

  Scenario: A member who asks is coached and builds their own solution
    Given a member's TMLU review has shown a self-management need
    And the member has asked for coaching on self-management
    When the Self-management coach coaches the member
    Then the solution is the one the member builds
    And the coach decides no solution for the member

  Scenario: What is said in coaching stays behind the confidentiality wall
    Given a member is being coached
    When the member's team, another team or the Management Team asks what was said
    Then nothing that was said is passed on
    And on escalation only the list of steps already taken crosses the confidentiality wall

  Scenario: Nothing of the review is handed to the coach, and nothing of the coaching to the review
    Given a member is coached after a TMLU review
    When the coaching is prepared and given
    Then the coach works from what the member brings to the coaching
    And nothing said in coaching goes back to TMLU facilitation or into the team's TMLU records

  Scenario: Coaching is not a condition of a review
    Given a member's TMLU review has shown a self-management need
    And the member has not asked for coaching
    When the team records the result of the review
    Then nothing waits for coaching
    And no approval from Team & individual coaching is needed

  Scenario: The team may suggest coaching but only the member starts it
    Given a member's TMLU review has shown a self-management need
    When the team or its TMLU steward asks for coaching on the member's behalf
    Then no coaching starts on that request
    And the team may suggest coaching to the member, who may ask for it

  Scenario: The team is not told that a member is being coached
    Given a member is being coached at the member's own request
    When the member's team or its TMLU steward asks whether the member is being coached
    Then nothing is told
    And the member may tell the team themselves

  Scenario: Business Support reports when its help ends
    Given a member has been coached at the member's own request
    When the coaching ends
    Then Business Support reports to the member that its help has ended, so that the record of the request closes
    And nothing said and no solution is recorded as an outcome

  @proposed
  Scenario: A person coaches and AI only helps to prepare
    Given a member has asked for coaching on self-management
    When the Self-management coach, with the help of AI, prepares sessions and practice material
    Then the coaching conversation is held by the Self-management coach
    And AI decides nothing for the member or for the coach
