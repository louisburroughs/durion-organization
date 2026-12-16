# id: mgmt:catalog/specification/team-process-improvement
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-work-coordinator
# capability: mgmt:capability/team-process-improvement
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Project management; Decisions from review,
#          "Who measures and improves the company's own processes", "Who organizes the kaizen and gemba walks",
#          "How are the Management Team's own deadlocks resolved?"), ontologies/management/knowledge-graph/graph.yaml
#          (description, mode reason and edges of the capability; mgmt:journey/mgmt-process-improvement),
#          ontologies/business-support/knowledge-graph/graph.yaml (bss:journey/kaizen-gemba-walk)
# rules: pt:catalog/invariant/consensus-not-voting; mgmt:catalog/contract/common-consensus-decision-making
# Not covered, because undecided: what the team's processes are measured by and how often; whether a measure may
# show a member's work.
Feature: Team process improvement

  Scenario: A process change the Management Team adopts by consensus is carried out
    Given a measurement or a problem shows that one of the Management Team's own processes could work better
    And a process change has been proposed to the team
    When the team adopts the process change by consensus
    Then the process change is recorded as the team's
    And the work to put it into the team's work is passed to team work planning

  Scenario: A measurement or an AI draft changes nothing until the team adopts it
    Given a process change has been proposed to the team, drafted with AI help
    When the team has not reached consensus on it
    Then the team's way of working stays as it is
    And neither one member's say, an AI agent's draft, a vote nor a tie-breaker puts the change into effect

  Scenario: An improvement seen at a kaizen and gemba walk is taken up only by the team's own decision
    Given another team showed a process improvement at a kaizen and gemba walk
    When the Management Team has not decided by consensus to adopt it
    Then the improvement is a proposed process change for the Management Team, not a change to how it works

  Scenario: The Management Team improves only its own processes
    Given a process improvement concerns how another team works
    When it is brought to the Management Team's process improvement
    Then the Management Team neither adopts nor approves it for the other team
    And the other team's way of working is left to that team

  Scenario: An adopted process change is available to share at a kaizen and gemba walk
    Given the Management Team has adopted a process change by consensus
    When improvements to show at a kaizen and gemba walk are collected
    Then the process change is available for the team to show to the other teams through cross-team improvement sharing
