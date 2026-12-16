# id: bss:catalog/specification/team-coaching
# status: accepted
# version: 1.0.0
# steward: bss:role/self-management-coach
# capability: bss:capability/team-coaching
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# Roles named here are roles from the graph, accepted in approval round 4a.
# Written for bss:journey/new-member-onboarding, stage 2. The Business Support Team's own
# coaching and what crosses the wall follow the steward survey, Coaching & Advice 2, 4 and 6;
# coaching on request and not built into every introduction, Team Management 16.
# No scenario covers what else is kept of an engagement, or what AI may be given of what the
# team says: both are open questions in the capability entry.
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
    And only anonymised patterns and, on escalation, the list of steps already taken cross the confidentiality wall

  Scenario: The Business Support Team is coached by a member who is not party to the matter
    Given the Business Support Team has asked for team coaching
    When the coaching is given
    Then it is given by a Coaching & Advice member who is not party to the matter, or by an outside coach the team buys within its limits
    And the coaching is not stopped because the team coached is Business Support's own

  Scenario: Business Support reports when its help ends
    Given a team has been coached at its request
    When the coaching ends
    Then Business Support reports to the team that its help has ended, so that the record of the request closes
    And nothing said is recorded as an outcome

  Scenario: A new member is introduced to the team's ways of working without coaching being a condition
    Given a new member is being introduced to the team's ways of working
    And the team has not asked for team coaching
    When the introduction goes on
    Then nothing waits for coaching
    And no approval from Team & individual coaching is needed
    And coaching is not built into the introduction; it is offered on request

  @proposed
  Scenario: A person coaches and AI only helps to prepare
    Given a team has asked for team coaching
    When the Self-management coach, with the help of AI, prepares sessions and materials
    Then the coaching itself is given by the Self-management coach
    And AI decides nothing for the team or for the coach
