# id: bss:catalog/specification/responsibility-cover-planning
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-tmlu-record-keeper
# capability: bss:capability/responsibility-cover-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 3 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Responsibilities & TMLUs; Decisions from
#          review, key-person dependency and long absence), ontologies/management/domain-models/journey-map.md
#          (long-absence, stage 3), ontologies/business-support/domain-models/journey-map.md
#          (long-absence-cover; key-person-cover-planning), ontologies/business-support/knowledge-graph/graph.yaml
#          (mode reason and relations of the capability), mgmt:catalog/contract/leave-administration;
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 9)
# rules: mgmt:catalog/invariant/only-management-ends-employment; the decisions are cited in capabilities/responsibility-cover-planning.md
# Decided 7 December 2026 (steward survey, Team Management 9): when no present member can cover, the team makes its
#          budget check and then decides by consensus between a staffing need and outside help.
# Not covered, because undecided: what counts as a long absence; what the team is told of an absence;
# the split with Member departure handover; how cover ends on return.
Feature: Responsibility cover planning

  @proposed
  Scenario: A responsibility only one member can carry gets a second member able to cover it
    Given a responsibility of the Business Support Team can be carried by one member only
    And another member agrees to cover it
    When the Business Support TMLU record keeper approves the proposed cover arrangement
    Then the cover arrangement is recorded for that responsibility
    And the Business Support work coordinator can see that the work no longer depends on a single member

  @proposed
  Scenario: No cover arrangement is recorded without the covering member's agreement
    Given a cover arrangement has been proposed for a responsibility only one member can carry
    And the member who would cover has not agreed
    When the cover arrangement is put forward for approval
    Then no cover arrangement is recorded
    And the responsibility is still shown as depending on a single member

  Scenario: In a member's long absence the team arranges cover and does not administer the leave
    Given a member of the Business Support Team is, or will be, on long absence
    And the team knows of the absence but not its reason
    When cover is arranged for the responsibilities that only the absent member can carry
    Then each of those responsibilities has a cover arrangement or is recorded as having no cover
    And the leave is administered in Payroll & benefits, not by the Business Support Team
    And the reason for the absence is not held by the Business Support Team

  @proposed
  Scenario: A dependency left without cover stays visible and ends no employment
    Given a responsibility only one member can carry for which no cover arrangement is recorded
    When the Business Support TMLU record keeper approves recording it as having no cover
    Then it is shown to the Business Support work coordinator as a dependency without cover
    And no vacancy is opened and no employment is changed by the recording

  # Steward survey, Team Management 9 (7 December 2026).
  Scenario: When no present member can cover, the team decides after its budget check
    Given a responsibility no present member of the Business Support Team can cover
    When the dependency without cover is recorded
    Then the team makes its own budget check first
    And the team decides by consensus between a staffing need passed to Membership & hiring and outside help within its limits
    And the cover planning itself states no staffing need and buys no outside help
