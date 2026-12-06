# id: tech:catalog/specification/commitment-matching
# status: draft
# steward: TBD
# capability: tech:capability/commitment-matching
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, Project management),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode, mode reason, relation to
#          Responsibilities & TMLUs and role edges of the capability), ontologies/technical/domain-models/journey-map.md
#          (team-work-planning-cycle stages 2 and 3; first-tmlu-agreement stages 4 and 5;
#          graduate-and-developing-employee-placement stage 4)
# rules: none in the Technical Team's catalog; pt:catalog/policy/team-keeps-its-own-tmlu-records
# Not specified because undecided: what is matched for a placed person who has no TMLU yet; whether a
# placed person is a member on placement alone; what follows for planned work that no member's commitment
# covers; whether the member's confirmation is the approval or the Work coordinator also approves.
# See Open questions in capabilities/commitment-matching.md.
Feature: Commitment matching
  Matching planned work to the commitments members have made in their TMLUs.

  Background:
    Given the Technical Team has planned work to match
    And the members' commitments are recorded in the team's own TMLU records

  Scenario: Planned work is matched to a commitment the member confirms
    Given a match between a piece of planned work and a member's commitment has been proposed
    When the member whose commitment it is confirms the match
    And the Work coordinator approves it
    Then the planned work is matched to that member's commitment
    And the match is available to the Work coordinator for planning and tracking the team's work

  Scenario: A proposed match does not stand until the member has confirmed it
    Given an AI agent has compared the planned work with the recorded commitments and proposed a match
    And the member whose commitment it is has not confirmed the match
    When the matches are read
    Then that planned work is not matched to the member's commitment
    And the matches already confirmed and approved stand

  Scenario: Planned work that no commitment covers is shown as unmatched
    Given a piece of planned work that no member's recorded commitment covers
    When the planned work is compared with the recorded commitments
    Then that planned work is shown to the Work coordinator as unmatched
    And no member's commitment is matched to it

  Scenario: Matching changes no TMLU and no allocation
    Given a piece of planned work does not fit a member's recorded commitments
    When the planned work is matched
    Then the member's TMLU is unchanged
    And the allocation of responsibilities is unchanged
