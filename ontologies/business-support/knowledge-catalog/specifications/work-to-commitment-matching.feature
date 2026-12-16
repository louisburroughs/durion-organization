# id: bss:catalog/specification/work-to-commitment-matching
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-work-coordinator
# capability: bss:capability/work-to-commitment-matching
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Project management; Responsibilities & TMLUs),
#          ontologies/business-support/domain-models/journey-map.md (new-member-onboarding, stage 6, stage 5 before open register 2, bss2-001;
#          team-work-planning-cycle, stages 3 and 5), ontologies/business-support/knowledge-graph/graph.yaml
#          (mode, mode reason and relations of the capability);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 8)
# rules: bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records
# Decided 7 December 2026 (steward survey, Team Management 8): work is planned first, then matched; matching reads
#          commitment facts only (capacity, availability), never TMLU content; an AI agent may propose; a match stands
#          on the member's acceptance within the agreed plan, with no approval by the work coordinator.
# Decided 10 December 2026 (The Board, P-09; open-register-3/FINAL-SET.md): the commitment facts are capacity,
#          availability and the names of the team responsibilities the member holds or covers; names only.
# Not covered, because undecided: a member who does not accept; what follows for unmatched work.
Feature: Work-to-commitment matching

  Scenario: Work planned for a new member is matched to the member's first TMLU
    Given work is planned for a new member of the Business Support Team in the plan the team agreed
    And the member's first TMLU is recorded in the team's own TMLU records
    When the member accepts the work assigned within the agreed plan
    Then the work is recorded as matched to the member
    And no further approval is needed for the match to stand

  Scenario: No match is recorded without the member's acceptance
    Given a match of planned work to a member has been proposed
    And the member has not accepted the work assigned
    When the match is to be recorded
    Then no match is recorded
    And the work is shown as unmatched

  # Steward survey, Team Management 8 (7 December 2026).
  Scenario: Matching runs only on a plan the team has agreed
    Given the team's work plan is a draft the team has not agreed by consensus
    When the work is to be matched to commitments
    Then nothing is matched
    And the plan is to be agreed first

  # Steward survey, Team Management 8 (7 December 2026).
  Scenario: A proposed match reads commitment facts only
    Given an AI agent proposes a match of planned work to members
    When it reads the members' commitments
    Then it reads only the members' capacity, availability and the names of the team responsibilities each holds or covers
    And it reads no content of any member's TMLU, nothing of what was committed and nothing of how well

  Scenario: Work that no member's commitments cover is shown as unmatched and changes no commitment
    Given planned work that no member's recorded commitments cover
    When the work is matched to commitments
    Then the work is shown as unmatched to the Business Support work coordinator
    And no TMLU commitment is changed
    And no staffing need is stated by the matching
