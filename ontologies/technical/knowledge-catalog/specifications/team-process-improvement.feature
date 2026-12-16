# id: tech:catalog/specification/team-process-improvement
# status: accepted
# version: 1.0.0
# steward: tech:role/work-coordinator
# capability: tech:capability/team-process-improvement
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, Project management; Decisions from review
#          'Who measures and improves the company's own processes' and 'Who organizes the kaizen and gemba walks'),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode, mode reason, owner, contributing role
#          and relation to Consensus decisions & escalation), ontologies/technical/domain-models/journey-map.md
#          (team-process-improvement stages 1 to 4), ontologies/management/domain-models/journey-map.md
#          (service-performance-review stages 3 and 4),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 13)
# rules: none in the Technical Team's catalog; mgmt:catalog/capability/common-consensus-decision-making;
#        pt:catalog/invariant/consensus-not-voting
# Not specified because undecided: whether an improvement action agreed with the Management Team in a service
# performance review binds the team; how a review result reaches the team; what the team's processes are measured
# by; whether a measure may concern an individual member. See Open questions in capabilities/team-process-improvement.md.
Feature: Team process improvement
  Measuring and improving the Technical Team's own working processes, as each team does for itself.

  Scenario: A change to how the team works stands only when the team has agreed it
    Given something has shown that how the Technical Team works could be improved
    And a change has been proposed to the members
    When the members take up the proposed change
    Then the change stands only once the team has agreed it by consensus, with the Consensus facilitator facilitating
    And until then how the team works is unchanged

  Scenario: A measurement or an AI draft is not an agreed change
    Given measurements of how the team works have been gathered
    And an AI agent has drafted a proposed change from them
    When the draft is put to the Work coordinator
    Then nothing in how the team works changes
    And the draft goes to the members as a proposal, never as an agreed change

  Scenario: An agreed change is recorded and put into practice through the team's own planning
    Given the team has agreed a change to how it works by consensus
    When the agreed change is passed on
    Then it is recorded in the team's decision record through Team decision record keeping
    And the work it needs is planned in Team work planning
    And no work plan is changed by Team process improvement itself

  Scenario: An agreed change is made available for sharing with the other teams
    Given the team has agreed a change to how it works by consensus
    When the change has been passed on
    Then it is available to Cross-team improvement sharing for the kaizen and gemba walks
    And Team process improvement runs no walk itself

  Scenario: Only the Technical Team's own processes are improved here
    Given a review of shared-service performance has found a gap
    When an improvement is asked of Team process improvement that would change another team's processes, a service agreement or a published service level
    Then nothing of these is changed here
    And the request is pointed to the team that owns the process, to Shared services management for the agreement, or to where the service level is defined

  Scenario: A lesson from another team's walk comes here first
    Given the Technical Team has brought back a lesson from another team's kaizen or gemba walk
    When the lesson is taken up
    Then it is considered first in Team process improvement
    And any change it leads to is put to the team's consensus
    And nothing changes in how the team works until the team has agreed it
