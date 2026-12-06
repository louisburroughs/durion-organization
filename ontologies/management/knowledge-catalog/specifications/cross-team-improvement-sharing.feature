# id: mgmt:catalog/specification/cross-team-improvement-sharing
# status: draft
# steward: TBD
# capability: mgmt:capability/cross-team-improvement-sharing
# rules: pt:catalog/invariant/consensus-not-voting (as the Management domain map extends consensus to this team)
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review: "Who measures and improves the company's
#          own processes, and is there a company-wide quality system?"; "Who organizes the kaizen and gemba walks"); both teams'
#          context maps (Project management with Team & individual coaching, "Kaizen and gemba walks for sharing process
#          improvements between teams"); ontologies/management/domain-models/journey-map.md ("Improving the Management Team's
#          own processes", stage 4 and outcome); ontologies/business-support/domain-models/journey-map.md ("Kaizen and gemba
#          walk", stages 3 and 4); ontologies/management/knowledge-graph/graph.yaml (the capability and its mode reason)
# Not specified because undecided: who decides what is shown; whether improvements to reserved or confidential processes
#          may be shown; whether what is shown may show a member's work; the cadence and form of a walk. See Open questions
#          in capabilities/cross-team-improvement-sharing.md.
Feature: Cross-team improvement sharing
  Sharing the Management Team's process improvements with the other teams, and taking up theirs,
  through the kaizen and gemba walks organized in Business Support's Team & individual coaching.

  Scenario: An agreed improvement in use is shown at a kaizen and gemba walk
    Given the Management Team has agreed an improvement to how it works
    And the improvement is in use in the team
    And the Improvement walk host has organized a kaizen and gemba walk
    When the Management Team work coordinator offers the improvement for the walk
    Then the improvement is shown to the other teams at the walk

  Scenario: An improvement taken back from a walk changes nothing until the team adopts it
    Given another team showed a process improvement at a kaizen and gemba walk
    And the Management Team work coordinator took it back to the team
    When the Management Team has not reached consensus on adopting it
    Then the way the Management Team works stays as it is
    And no vote or tie-breaker adopts it

  Scenario: What the Management Team shows binds no other team
    Given the Management Team showed an improvement at a kaizen and gemba walk
    When another team considers it
    Then that team decides for itself whether to adopt it
    And the improvement is not a standard that team must accept

  Scenario: No central quality function approves what is shared or adopted
    Given an improvement is to be shown at a walk or taken back from one
    When it is shared
    Then no central quality function decides or approves it
