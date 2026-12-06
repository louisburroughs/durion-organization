# id: pt:catalog/specification/team-process-improvement
# status: draft
# steward: TBD
# capability: pt:capability/team-process-improvement
# sources: ontologies/product-team/domain-models/domain-map.md (Management, Project management; Decisions from review
#          'Who measures and improves the company's own processes' and 'Who organizes the kaizen and gemba walks'),
#          ontologies/product-team/knowledge-graph/graph.yaml (description, mode reason, owner, contributing roles,
#          relations), ontologies/product-team/domain-models/journey-map.md (team-process-improvement stages 1 to 4),
#          ontologies/business-support/knowledge-graph/graph.yaml (kaizen-gemba-walk stage 1)
# rules: pt:catalog/invariant/consensus-not-voting
# Not specified because undecided: whether the team decides which agreed changes it shows at a walk; whether a review
# may concern an individual member's work; whether 'no change needed' is recorded. See Open questions in
# capabilities/team-process-improvement.md.
Feature: Team process improvement
  Reviewing how the Product Team plans, coordinates and carries out its own work, and agreeing and following
  through changes to its own processes.

  Scenario: A change to how the team works stands only when the team has agreed it by consensus
    Given a review of how the team works, or a problem a member raised, has led to a proposed process change
    When the members take up the proposed change
    Then the change stands only once the team has agreed it by consensus, with the Consensus facilitator facilitating
    And no vote or tie-breaker settles it
    And until then how the team works is unchanged

  Scenario: A pattern or an AI draft is not an agreed change
    Given an AI agent has surfaced patterns in how the team's work went and drafted a proposed change
    When the draft is put to the Work coordinator
    Then nothing in how the team works changes
    And the draft goes to the members as a proposal, never as an agreed change

  Scenario: An agreed change is recorded and its effect on who does what is passed on
    Given the team has agreed a process change by consensus
    When the agreed change is passed on
    Then it is recorded in the team decision record
    And any part of it that alters who does what goes to Responsibilities and TMLUs, where the TMLU steward updates the allocation
    And Team process improvement changes no member's responsibilities itself

  Scenario: An agreed change is available for the team to show at a kaizen and gemba walk
    Given the team has agreed a process change by consensus
    When a kaizen and gemba walk is due
    Then the agreed change is available to Cross-team improvement sharing
    And Team process improvement runs no walk itself

  Scenario: Only the team's own processes are improved, and no central quality function approves
    Given a change is asked of Team process improvement
    When the change would alter another team's processes, or be approved by someone outside the team
    Then nothing of another team's processes changes here
    And no approval from outside the team is needed for the team's own process change
