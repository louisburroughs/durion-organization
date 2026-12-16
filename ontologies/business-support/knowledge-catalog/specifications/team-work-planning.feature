# id: bss:catalog/specification/team-work-planning
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-work-coordinator
# capability: bss:capability/team-work-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Project management),
#          ontologies/business-support/domain-models/journey-map.md (new-member-onboarding, stage 6, stage 5 before open register 2, bss2-001;
#          team-work-planning-cycle), ontologies/business-support/knowledge-graph/graph.yaml
#          (mode and mode reason of the capability);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4, 7, 8, 10)
# rules: none in a catalog; see capabilities/team-work-planning.md
# Decided 7 December 2026 (steward survey): the work plan binds the team and is agreed by its consensus, the work
# coordinator drafting it and confirming the record (Team Management 4); work is planned first, then matched
# (Team Management 8); a divergence is only shown, and any member may raise a missed commitment in TMLU review
# (Team Management 7); when spending diverges from the operating budget the work plan is adjusted under the same
# planning agreement (Team Management 10).
# Not covered, because undecided: the planning period; what the plan holds about a member.
Feature: Team work planning

  Scenario: A drafted work plan becomes the team's plan when the team agrees it
    Given the Business Support Team's work items and expected demand are set out
    And the Business Support work coordinator has drafted a work plan from them
    When the Business Support Team agrees the draft by consensus
    And the work coordinator confirms that the record matches what the team agreed
    Then the draft is the team's current work plan
    And progress can be tracked against it

  Scenario: A draft changes nothing until the team has agreed it
    Given the team has a current work plan
    And a revised plan has been drafted
    When the Business Support Team has not agreed the revised plan by consensus
    Then the current work plan stands
    And the work coordinator's confirmation alone does not make the revised plan stand

  # Steward survey, Team Management 8 (7 December 2026).
  Scenario: Work is planned before it is matched to commitments
    Given the Business Support Team has agreed a work plan by consensus
    When the planned work is to be matched to members' commitments
    Then matching starts from the agreed plan
    And no work is matched that is not in the agreed plan

  Scenario: A new member is included in the team's work plan
    Given a new member of the Business Support Team has agreed first responsibilities
    And the member's first TMLU has been recorded in the team's own TMLU records
    When the Business Support Team agrees by consensus a revised work plan that includes work for the member
    Then the team's current work plan includes the new member

  Scenario: The plan changes no responsibility and no TMLU commitment
    Given planned work and a member's commitments diverge
    When the work plan is revised
    Then no responsibility is allocated by the plan
    And no TMLU commitment is changed by the plan
    And the divergence is only shown, for any member to raise in the review of the member's TMLU

  # Steward survey, Team Management 10 (7 December 2026).
  Scenario: The work plan is adjusted when spending diverges from the operating budget
    Given the team's spending diverges from its operating budget
    When the work coordinator drafts an adjusted work plan
    Then the adjusted plan stands only once the Business Support Team has agreed it by consensus, as any work plan does
    And the operating budget itself is not changed by the work plan
