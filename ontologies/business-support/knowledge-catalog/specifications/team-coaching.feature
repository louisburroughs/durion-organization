# id: bss:catalog/specification/team-coaching
# status: draft
# steward: TBD
# capability: bss:capability/team-coaching
# Roles named here are candidate roles from the graph; none is agreed.
# Written for bss:journey/new-member-onboarding, stage 2. No scenario covers when a coaching
# engagement ends, a coach who is a member of the team coached, or what AI may be given of
# what the team says: all are open questions in the capability entry.
Feature: Team coaching
  A whole team is coached on working without managers, at its request,
  and builds its own sustainable ways of working.

  Scenario: A team that asks is coached and builds its own ways of working
    Given a team has asked for team coaching
    When the Self-management coach coaches the team on working without managers
    Then the ways of working are those the team builds itself
    And the coach decides no way of working for the team

  Scenario: What is said in coaching stays behind the confidentiality wall
    Given a team is being coached
    When somebody outside the coaching asks what was said
    Then nothing that was said is passed on
    And only anonymised patterns, agreed outcomes and, on escalation, the list of steps already taken cross the confidentiality wall

  Scenario: A new member is introduced to the team's ways of working without coaching being a condition
    Given a new member is being introduced to the team's ways of working
    And the team has not asked for team coaching
    When the introduction goes on
    Then nothing waits for coaching
    And no approval from Team & individual coaching is needed

  Scenario: A person coaches and AI only helps to prepare
    Given a team has asked for team coaching
    When the Self-management coach, with the help of AI, prepares sessions and materials
    Then the coaching itself is given by the Self-management coach
    And AI decides nothing for the team or for the coach
