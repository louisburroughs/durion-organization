# id: bss:catalog/specification/work-to-commitment-matching
# status: draft
# steward: TBD
# capability: bss:capability/work-to-commitment-matching
# sources: ontologies/business-support/domain-models/domain-map.md (Project management; Responsibilities & TMLUs),
#          ontologies/business-support/domain-models/journey-map.md (new-member-onboarding, stage 5;
#          team-work-planning-cycle, stages 3 and 5), ontologies/business-support/knowledge-graph/graph.yaml
#          (mode, mode reason and relations of the capability)
# rules: bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records
# Not covered, because undecided: what of the commitments matching may read; a member who does not confirm;
# what follows for unmatched work; whether matching runs on a draft or an approved plan; what the work
# coordinator's approval adds (the scenarios name the accountable role, proposed).
Feature: Work-to-commitment matching

  Scenario: Work planned for a new member is matched to the member's first TMLU
    Given work is planned for a new member of the Business Support Team
    And the member's first TMLU is recorded in the team's own TMLU records
    And the member confirms the work assigned against the member's TMLU
    When the Business Support work coordinator approves the proposed match
    Then the work is recorded as matched to the member

  Scenario: No match is recorded without the member's confirmation
    Given a match of planned work to a member has been proposed
    And the member has not confirmed the work assigned against the member's TMLU
    When the match is put forward for approval
    Then no match is recorded
    And the work is shown as unmatched

  Scenario: Work that no member's commitments cover is shown as unmatched and changes no commitment
    Given planned work that no member's recorded commitments cover
    When the work is matched to commitments
    Then the work is shown as unmatched to the Business Support work coordinator
    And no TMLU commitment is changed
    And no staffing need is stated by the matching
