# id: tech:catalog/specification/work-coordination
# status: accepted
# version: 1.0.0
# steward: tech:role/work-coordinator
# capability: tech:capability/work-coordination
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, Project management),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode, mode reason and owner of the
#          capability), ontologies/technical/domain-models/journey-map.md (team-work-planning-cycle stages 4 to 6
#          and outcome; team-consensus-decision stages 4 and 5; emergency-referral-and-response stage 3),
#          tech:catalog/contract/emergency-referral-and-response (precondition 4, guarantee 5),
#          tech:catalog/contract/team-decision-record-keeping (guarantee 1),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 1 and 14),
#          ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
# rules: none in the Technical Team's catalog; mgmt:catalog/capability/common-consensus-decision-making;
#        mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk
# Not specified because undecided: whether a binding emergency decision may override priorities the team
# agreed; whether a prompt names a member.
# See Open questions in capabilities/work-coordination.md.
Feature: Work coordination
  Coordinating work across the Technical Team's domains so that dependencies and hand-offs are met.

  Background:
    Given the Technical Team has a work plan
    And pieces of planned work in different domains of the team depend on each other

  @proposed
  Scenario: Dependencies and hand-offs in the team's plan are watched and prompted
    Given a dependency between pieces of planned work is due, or a hand-off is ready
    When the dependencies of the team's planned work are watched
    Then the Work coordinator is prompted about that dependency or hand-off
    And no one has to act on each prompt for the watching to go on
    And the dependency is recorded as met only when the Work coordinator records it

  Scenario: A prompt changes nothing in the team's plan
    Given a prompt says that a hand-off is late
    When the prompt is given
    Then the work plan, the agreed priorities, the commitment matches and the members' TMLUs are unchanged
    And any change to the plan is made in Team work planning

  Scenario: A clash between the team's domains is resolved only by the members
    Given two pieces of planned work in different domains cannot both be done as planned
    When the clash is found
    Then the clash is put to the members, with any options an AI agent has drafted
    And no priority is recorded as agreed until the members have agreed it

  Scenario: A clash needs the agreement of the members affected, not the whole team
    Given two pieces of planned work in different domains cannot both be done as planned
    And the members whose work is affected have agreed the priorities
    When the agreed priorities are recorded
    Then the clash is settled without a whole-team consensus decision
    And the agreed priorities feed Team work planning directly
    And the clash goes to the team's consensus only if it becomes a dispute

  Scenario: A dependency that cannot be met in time is replanned
    Given a dependency the plan counts on cannot be met in time
    When the Work coordinator records it as not met
    Then it is passed to Team work planning, where the team replans
    And a gap that replanning does not close is reported to Team risk reporting
    And coordination itself changes nothing in the plan

  Scenario: A recorded team decision is carried into the coordination of the team's work
    Given the team has reached a decision by consensus and it is recorded in the team's decision record
    When the decision is carried out in the team's plans
    Then the dependencies and hand-offs it creates across the team's domains are recorded for coordination
    And the decision itself is not changed by coordination

  Scenario: A binding emergency decision is carried out across the team's domains
    Given the Management Team has made known a binding emergency decision that binds the Technical Team
    When the decision is carried out in the team
    Then the dependencies and hand-offs it creates across the team's domains are recorded for coordination
    And the decision itself is not changed by coordination
