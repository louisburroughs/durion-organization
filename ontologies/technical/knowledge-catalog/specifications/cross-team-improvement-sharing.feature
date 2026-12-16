# id: tech:catalog/specification/cross-team-improvement-sharing
# status: accepted
# version: 1.0.0
# steward: tech:role/work-coordinator
# capability: tech:capability/cross-team-improvement-sharing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, Project management; Decisions from review
#          'Who measures and improves the company's own processes' and 'Who organizes the kaizen and gemba walks'),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode, mode reason, owner, relations),
#          ontologies/business-support/domain-models/journey-map.md (kaizen-gemba-walk stages 1 to 4),
#          tech:catalog/contract/team-process-improvement (guarantee 4),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 13),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 10)
# rules: none in the Technical Team's catalog; mgmt:catalog/capability/common-consensus-decision-making;
#        pt:catalog/invariant/consensus-not-voting
# Not specified because undecided: how often walks happen; what a walk is for a remote workforce; what may not be
# shown. See Open questions in capabilities/cross-team-improvement-sharing.md.
Feature: Cross-team improvement sharing
  Sharing the Technical Team's process improvements with the other teams, and learning from theirs, through kaizen and
  gemba walks.

  Scenario: Only a process change the team has agreed is shown at a walk
    Given the Improvement walk host has planned a kaizen and gemba walk
    And the Technical Team has agreed a process change by consensus
    When the Work coordinator prepares what the team shows at the walk
    Then the agreed process change may be shown as the Technical Team's own improvement
    And a proposed process change the team has not agreed is not shown as an improvement

  Scenario: An improvement another team showed is brought back, not adopted
    Given another team has shown a process improvement at a kaizen and gemba walk
    When the Work coordinator brings it back to the Technical Team
    Then it is a lesson from another team's walk for the team's own Team process improvement
    And it goes first to Team process improvement, not straight to a consensus decision
    And it changes nothing in how the Technical Team works until the team has agreed a change by consensus

  Scenario: The team shows only what it chooses to offer
    Given the Improvement walk host has planned a kaizen and gemba walk
    When the Technical Team decides what to show
    Then it shows only the agreed improvements it chooses to offer
    And it is not required to show any improvement

  Scenario: Only an offered process change that is in use reaches a walk
    Given the Technical Team has agreed a process change
    And the team has not offered it, or has offered it without saying it is in use
    When the Work coordinator prepares what the team shows at a planned walk
    Then the change is not shown
    And once the team offers it and says it is in use, it may be shown

  @proposed
  Scenario: Material an AI agent prepared is not shown or brought back on its own
    Given an AI agent has prepared material to show, or written up what another team showed
    When the material is to be shown at the walk or kept as the team's lesson
    Then it is shown or kept only once the Work coordinator has taken it up
    And no AI agent shows an improvement to another team or brings one back with no person present

  Scenario: The walk is organized and hosted by the Business Support Team
    Given the Technical Team has an agreed process change it wants to share
    When no kaizen and gemba walk has been planned
    Then nothing is shown through Cross-team improvement sharing
    And Cross-team improvement sharing neither schedules nor hosts a walk; the team's offer goes to the Improvement walk host

  Scenario: No other team's processes are changed here
    Given the Technical Team has shown an improvement at a kaizen and gemba walk
    When it is asked that another team adopt it
    Then nothing in that team's processes is changed through Cross-team improvement sharing
    And whether to adopt it is that team's own decision
