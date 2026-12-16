# id: pt:catalog/specification/work-planning
# status: accepted
# version: 1.0.0
# steward: pt:role/work-coordinator
# capability: pt:capability/work-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 3 scenarios tagged @proposed stay proposals (approval round 5c)
# rules: pt:catalog/invariant/consensus-not-voting; pt:catalog/policy/team-keeps-its-own-tmlu-records;
#        mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
# sources: ontologies/product-team/domain-models/domain-map.md (Management domain, "Project management");
#          ontologies/product-team/domain-models/context-map.md (links "roadmap items" and "planned work");
#          ontologies/product-team/domain-models/journey-map.md (Retiring a product, stage 2);
#          ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason of the capability; candidates);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Management 6 and 17)
# Decided 7 December 2026 (steward survey, Management 17): work that lands from another journey enters through Work
#          planning (or Mandatory change planning for a declared change) before Commitment and capacity matching.
#          Management 6: a work plan and a member's own planned work need no consensus as a precondition.
# Not specified because undecided: how the members approve a plan (not by a consensus decision) and what follows when
#          they do not; what happens
#          to work already planned from the roadmap when a retirement is planned; what a plan must hold and what a
#          planning period is; a retirement decision changed after the retirement has been planned.
Feature: Work planning
  Turning roadmap items into planned work for the team.

  Background:
    Given a Product Team that manages its own projects

  @proposed
  Scenario: Roadmap items become planned work when the plan is approved
    Given roadmap items the team has agreed have been handed on for planning
    And a work plan has been drafted from them
    When the plan is approved
    Then the work in the plan is the team's planned work
    And the planned work is available for matching to members' commitments

  @proposed
  Scenario: A drafted plan is not the team's planned work until it is approved
    Given a work plan has been drafted
    When the plan has not been approved
    Then nothing in the draft is the team's planned work
    And the planned work the team already has is unchanged

  @proposed
  Scenario: A decided retirement is planned into the team's work
    Given the Management Team has decided to retire the product
    And the Retirement coordinator has passed the retirement plan to the Work coordinator
    And a work plan has been drafted from the steps of the retirement plan
    When the plan is approved
    Then the steps of the retirement are part of the team's planned work
    And no step of the retirement has been carried out by the planning

  Scenario: No retirement work is planned without the Management Team's decision
    Given the Management Team has not decided to retire the product
    When retirement work is put forward for the team's work plan
    Then no retirement work is planned
    And the retirement remains a decision of the Management Team

  Scenario: Planning changes no roadmap, no TMLU and no allocation
    Given planned work that would fit only by changing the agreed roadmap or a member's commitments
    When the work plan is drafted
    Then the agreed roadmap is unchanged
    And no member's TMLU and no allocation of responsibilities is changed
    And no work is matched to a member by the planning

  # Steward survey, Management 17 (7 December 2026).
  Scenario: Work from another journey is planned before it is matched
    Given another journey has placed work on the team that is not a declared mandatory change
    When the work reaches the team
    Then it enters through Work planning
    And it is matched to members' commitments in Commitment and capacity matching only once it is planned work

  # Steward survey, Management 6 (7 December 2026).
  Scenario: A work plan needs no consensus decision to take effect
    Given a work plan has been drafted
    When the plan is approved
    Then the work in the plan is the team's planned work without a consensus decision of the team
    And no trade-off is settled and no roadmap is changed by the plan
