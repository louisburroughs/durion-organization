# id: bss:catalog/specification/cross-team-improvement-sharing
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-work-coordinator
# capability: bss:capability/cross-team-improvement-sharing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Project management; Decisions from review,
#          "Who measures and improves the company's own processes", "Who organizes the kaizen and gemba walks"),
#          ontologies/business-support/knowledge-graph/graph.yaml (description, mode and edges of the capability;
#          bss:journey/team-process-improvement stage 4; bss:journey/kaizen-gemba-walk), bss:catalog/contract/team-process-improvement
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4, Team Management 14,
#          Coaching & Advice 9, Coaching & Advice 10)
# rules: pt:catalog/invariant/consensus-not-voting
# Decided 7 December 2026 (steward survey): showing a change needs no consensus of its own (Team Management 4);
# a walk shows only the process, with no coaching content and nothing that identifies a member unless that member
# agrees (Team Management 14); a walk is optional and has no cadence, and a team's offer starts one (Coaching &
# Advice 9); only a change the team offers, saying it is in use, reaches a walk (Coaching & Advice 10).
# Not covered, because undecided: the form of a walk; whether an AI agent may prepare or record for the team.
Feature: Cross-team improvement sharing

  Scenario: A carried-out process change is shown at a kaizen and gemba walk
    Given the Business Support Team has carried out a process change it adopted by consensus
    And the change is in use
    When the Business Support work coordinator offers the process change for a walk, saying it is in use
    Then the process change is shown to the other teams at a walk hosted in team and individual coaching

  # Steward survey, Coaching & Advice 9 and 10 (7 December 2026).
  Scenario: A walk is optional and starts on the team's offer
    Given no kaizen and gemba walk is organized
    When the Business Support work coordinator offers a process change that is in use
    Then the offer starts a walk in team and individual coaching
    And the team may decline to take part in a walk another team starts
    And nothing in the team waits on a walk

  # Steward survey, Team Management 4 (7 December 2026).
  Scenario: Offering a change to show needs no consensus of its own
    Given the Business Support Team has carried out a process change it adopted by consensus
    When the Business Support work coordinator offers it for a kaizen and gemba walk
    Then no separate consensus of the team is asked for to show it

  # Steward survey, Team Management 14 (7 December 2026).
  Scenario: A walk shows only the process
    Given a carried-out process change touches the team's coaching or conflict-coaching work, or shows one member's work
    When it is shown at a kaizen and gemba walk
    Then only the process is shown
    And no coaching content is shown
    And nothing that identifies a member is shown unless that member agrees

  Scenario: A process change not yet adopted or carried out is not shown
    Given a process change has been proposed to the team but not adopted, or adopted but not carried out
    When it is offered to show at a kaizen and gemba walk
    Then it is not shown as one of the team's improvements

  Scenario: An improvement brought back is a starting point, not a change
    Given another team showed a process improvement at a kaizen and gemba walk
    When the Business Support work coordinator records it as brought back
    Then it is passed to team process improvement as a starting point for a proposal
    And the team's way of working stays as it is until the team adopts a change by consensus

  Scenario: No other team or central function decides what the team adopts
    Given an improvement was shown at a kaizen and gemba walk
    When another team, the improvement walk host or anyone outside the team directs the Business Support Team to adopt it
    Then the direction adopts nothing
    And whether to adopt it stays the Business Support Team's own consensus decision

  @proposed
  Scenario: No AI agent takes part in a walk for the team
    Given a kaizen and gemba walk is held
    When an AI agent is asked to show an improvement or choose what to bring back for the Business Support Team
    Then nothing is shown or brought back on the agent's output
    And members of the team take part in person
