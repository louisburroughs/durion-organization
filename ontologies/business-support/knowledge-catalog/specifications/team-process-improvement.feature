# id: bss:catalog/specification/team-process-improvement
# status: draft
# steward: TBD
# capability: bss:capability/team-process-improvement
# sources: ontologies/business-support/domain-models/domain-map.md (Project management; Decisions from review,
#          "Who measures and improves the company's own processes"), ontologies/management/domain-models/journey-map.md
#          (service-performance-review, stage 4), ontologies/business-support/knowledge-graph/graph.yaml
#          (description, mode reason and edges of the capability; bss:journey/team-process-improvement;
#          bss:journey/kaizen-gemba-walk)
# rules: pt:catalog/invariant/consensus-not-voting; bss:catalog/policy/usage-is-not-a-basis-for-charging
# Not covered, because undecided: whether an improvement action agreed with the Management Team in a service
# performance review binds the team without its own consensus; what follows a poor review; whether process
# measures may show a member's work; how often processes are measured.
Feature: Team process improvement

  Scenario: A process change the team adopts by consensus is carried out
    Given figures show that one of the Business Support Team's own processes needs improving
    And a process change has been proposed to the team
    When the team adopts the process change by consensus
    Then the process change is recorded as the team's
    And the work to carry it out is passed to team work planning

  Scenario: A proposed change changes nothing until the team adopts it
    Given a process change has been proposed to the team, drafted with AI help
    When the team has not reached consensus on it
    Then the team's way of working stays as it is
    And neither one member's say nor an AI agent's draft puts the change into effect

  Scenario: A process change alters no service agreement and no published service level
    Given a proposed process change would only work if a service level of a Business Support service changed
    When the team takes up the process change
    Then the process change does not change the published service level or the service agreement
    And the service level is left to service level definition and the agreement to service agreement management

  Scenario: A carried-out process change is available to share at a kaizen and gemba walk
    Given the team has carried out a process change it adopted
    When improvements to show at a kaizen and gemba walk are collected
    Then the process change is available for the team to show to the other teams
