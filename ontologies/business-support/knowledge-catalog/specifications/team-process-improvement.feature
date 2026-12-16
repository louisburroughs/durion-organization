# id: bss:catalog/specification/team-process-improvement
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-work-coordinator
# capability: bss:capability/team-process-improvement
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Project management; Decisions from review,
#          "Who measures and improves the company's own processes"), ontologies/management/domain-models/journey-map.md
#          (service-performance-review, stage 4), ontologies/business-support/knowledge-graph/graph.yaml
#          (description, mode reason and edges of the capability; bss:journey/team-process-improvement;
#          bss:journey/kaizen-gemba-walk)
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4, Team Management 14,
#          Coaching & Advice 9, Coaching & Advice 10)
# Decided 7 December 2026 (steward survey, Coaching & Advice 9 and 10): a walk is optional; only a change the team
# offers through cross-team improvement sharing, saying it is in use, reaches a walk.
# rules: pt:catalog/invariant/consensus-not-voting; bss:catalog/policy/usage-is-not-a-basis-for-charging
# Decided 7 December 2026 (steward survey, Team Management 4): adopting a process change binds the team and is
# agreed by its consensus, so an improvement action agreed in a service performance review is a proposal to the team.
# Decided 7 December 2026 (steward survey, Team Management 14): a walk shows only the process, with no coaching
# content and nothing that identifies a member unless that member agrees.
# Not covered, because undecided: what follows a poor review; whether process measures may show a member's work;
# how often processes are measured.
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

  # Steward survey, Team Management 4 (7 December 2026).
  Scenario: An improvement action agreed in a service performance review is a proposal to the team
    Given an improvement action for a Business Support process was agreed with the Management Team in a service performance review
    When the action is to be carried out
    Then it is put to the Business Support Team as a proposed process change
    And it is carried out only once the team has adopted it by consensus

  Scenario: A carried-out process change is available to share at a kaizen and gemba walk
    Given the team has carried out a process change it adopted
    When improvements to show at a kaizen and gemba walk are collected
    Then the process change is available for the team to show to the other teams

  # Steward survey, Coaching & Advice 9 and 10 (7 December 2026).
  Scenario: Only a change the team offers as in use reaches a walk
    Given the team has carried out a process change it adopted
    When the team has not offered it through cross-team improvement sharing, saying it is in use
    Then the change does not reach a kaizen and gemba walk
    And nothing in the team's process improvement waits on a walk

  # Steward survey, Team Management 14 (7 December 2026).
  Scenario: A walk shows only the process
    Given a process change the team carried out touches its coaching or conflict-coaching work, or shows one member's work
    When the change is collected to show at a kaizen and gemba walk
    Then only the process is made available to show
    And no coaching content is shown
    And nothing that identifies a member is shown unless that member agrees
