# id: bss:catalog/specification/individual-management-coaching
# status: draft
# steward: TBD
# capability: bss:capability/individual-management-coaching
# Roles named here are candidate roles from the graph; none is agreed.
# Written for bss:journey/quarterly-tmlu-review, stage 4, for a member of a Product Team who asks.
# No scenario covers a team asking on a member's behalf, when an engagement ends, whether the
# team may be told that the member is coached, or what AI may be given of what the member says:
# all are open questions in the capability entry.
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

  Scenario: A person coaches and AI only helps to prepare
    Given a member has asked for coaching on self-management
    When the Self-management coach, with the help of AI, prepares sessions and practice material
    Then the coaching conversation is held by the Self-management coach
    And AI decides nothing for the member or for the coach
