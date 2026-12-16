# id: pt:catalog/specification/commitment-and-capacity-matching
# status: accepted
# version: 1.0.0
# steward: pt:role/work-coordinator
# capability: pt:capability/commitment-and-capacity-matching
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/policy/team-keeps-its-own-tmlu-records, pt:catalog/invariant/consensus-not-voting
# sources: ontologies/product-team/domain-models/domain-map.md (Management domain, "Project management");
#          ontologies/product-team/domain-models/context-map.md (link "who does what");
#          ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason of the capability; candidates)
# Not specified because undecided: what the capability gives the operating budget (pt:journey/operating-budget-setting,
#          stage 2), what a member's capacity is, what follows for unmatched work, how notice of a leave reaches the team.
Feature: Commitment and capacity matching
  Matching planned work to the responsibilities and commitments members have taken on.

  Background:
    Given a Product Team that manages its own projects
    And the team has planned work to match

  Scenario: Planned work is matched to a commitment the member accepts
    Given a member whose commitments are recorded in the team's own TMLU records
    And a match of planned work to one of the member's commitments has been proposed
    When the member accepts the match
    Then the planned work is matched to the member's commitment
    And the match is available for planning and tracking the team's work
    # Conflict 9 (OUTCOME.md): the member's agreement is the approval; the Work coordinator's approval is optional recording.

  Scenario: A proposed match does not stand until the member has accepted it
    Given a match of planned work to a member's commitment has been proposed
    When the member has not accepted the match
    Then the planned work is not matched to the member
    And the matches already accepted stand

  Scenario: Planned work that no commitment covers is shown as unmatched
    Given planned work that no member's recorded commitment covers
    When the planned work is set against the members' commitments
    Then the work is shown to the Work coordinator as unmatched
    And no commitment is matched to it

  Scenario: Matching changes no TMLU and no allocation
    Given planned work that a member could take only by changing the member's commitments
    When the planned work is set against the members' commitments
    Then the member's TMLU is unchanged
    And the allocation of the team's responsibilities is unchanged
