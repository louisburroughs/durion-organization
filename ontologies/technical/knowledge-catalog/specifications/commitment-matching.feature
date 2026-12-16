# id: tech:catalog/specification/commitment-matching
# status: accepted
# version: 1.0.0
# steward: tech:role/work-coordinator
# capability: tech:capability/commitment-matching
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, Project management),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode, mode reason, relation to
#          Responsibilities & TMLUs and role edges of the capability), ontologies/technical/domain-models/journey-map.md
#          (team-work-planning-cycle stages 2 and 3; first-tmlu-agreement stages 4 and 5;
#          graduate-and-developing-employee-placement stage 4)
#          ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 4, Team Management 5;
#          Talent Development 7)
# rules: none in the Technical Team's catalog; pt:catalog/policy/team-keeps-its-own-tmlu-records
# See Open questions in capabilities/commitment-matching.md.
Feature: Commitment matching
  Matching planned work to the commitments members have made in their TMLUs.

  Background:
    Given the Technical Team has planned work to match
    And the members' commitments are recorded in the team's own TMLU records

  Scenario: Planned work is matched to a commitment the member agrees to
    Given a match between a piece of planned work and a member's commitment has been proposed
    When the member whose commitment it is agrees to the match
    Then the planned work is matched to that member's commitment
    And no role holder's approval is needed besides the member's agreement
    And the match is recorded in the team's own record
    And the match is available for planning and tracking the team's work

  Scenario: A member's disagreement with a proposed match goes to the team
    Given a match between a piece of planned work and a member's commitment has been proposed
    When the member whose commitment it is disagrees with the match
    Then that planned work is not matched to the member's commitment
    And the disagreement is referred to the team

  Scenario: Matching runs against the current plan after every replanning
    Given the team's work has been replanned in Team work planning
    When the replanned work is matched
    Then it is matched against the current plan
    And matches to work the current plan no longer holds do not stand

  Scenario: Matching runs again after a member leaves the team
    Given a member has left the Technical Team
    And the team's work has been replanned
    When the replanned work is matched
    Then no planned work is matched to the commitments of the member who left

  Scenario: At placement only first responsibilities are matched
    Given a placed person has been admitted to membership and has no agreed TMLU yet
    When work is matched for the placed person
    Then only the person's first responsibilities are matched
    And the full match is made after the person's first TMLU is recorded

  Scenario: Nothing is matched for a placed person the team has not admitted
    Given the role holder has decided a person's placement in the Technical Team
    And the Technical Team has not admitted the person by consensus
    When work is to be matched for the person
    Then nothing is matched for the person

  Scenario: A proposed match does not stand until the member has confirmed it
    Given an AI agent has compared the planned work with the recorded commitments and proposed a match
    And the member whose commitment it is has not confirmed the match
    When the matches are read
    Then that planned work is not matched to the member's commitment
    And the matches already agreed stand

  Scenario: Planned work that no commitment covers returns to Team work planning
    Given a piece of planned work that no member's recorded commitment covers
    When the planned work is compared with the recorded commitments
    Then that planned work is shown as unmatched
    And no member's commitment is matched to it
    And the unmatched work is returned to Team work planning

  Scenario: Unmatched work that replanning does not cover goes to the team, then to Staffing needs planning
    Given unmatched work has been returned to Team work planning
    And replanning has not covered it
    When the work is still unmatched
    Then it is taken to the team
    And if the team does not cover it, it is passed to Staffing needs planning

  Scenario: Matching changes no TMLU and no allocation
    Given a piece of planned work does not fit a member's recorded commitments
    When the planned work is matched
    Then the member's TMLU is unchanged
    And the allocation of responsibilities is unchanged
