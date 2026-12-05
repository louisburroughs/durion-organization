# id: bss:catalog/specification/team-work-planning
# status: draft
# steward: TBD
# capability: bss:capability/team-work-planning
# sources: ontologies/business-support/domain-models/domain-map.md (Project management),
#          ontologies/business-support/domain-models/journey-map.md (new-member-onboarding, stage 5;
#          team-work-planning-cycle), ontologies/business-support/knowledge-graph/graph.yaml
#          (mode and mode reason of the capability)
# rules: none in a catalog; see capabilities/team-work-planning.md
# Not covered, because undecided: how the team approves its plan (the scenarios name the accountable
# role, proposed); the planning period; whether the plan is drafted before or after matching; what the
# plan holds about a member.
Feature: Team work planning

  Scenario: A drafted work plan becomes the team's plan when it is approved
    Given the Business Support Team's work items and expected demand are set out
    And a work plan has been drafted from them
    When the Business Support work coordinator approves the draft for the team
    Then the draft is the team's current work plan
    And progress can be tracked against it

  Scenario: A draft changes nothing until it is approved
    Given the team has a current work plan
    And a revised plan has been drafted
    When the revised plan has not been approved
    Then the current work plan stands

  Scenario: A new member is included in the team's work plan
    Given a new member of the Business Support Team has agreed first responsibilities
    And the member's first TMLU has been recorded in the team's own TMLU records
    When a revised work plan that includes work for the member is approved
    Then the team's current work plan includes the new member

  Scenario: The plan changes no responsibility and no TMLU commitment
    Given planned work and a member's commitments diverge
    When the work plan is revised
    Then no responsibility is allocated by the plan
    And no TMLU commitment is changed by the plan
    And the divergence is left for the review of the member's TMLU
