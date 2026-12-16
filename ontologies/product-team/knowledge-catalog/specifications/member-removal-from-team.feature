# id: pt:catalog/specification/member-removal-from-team
# status: accepted
# version: 1.0.0
# steward: pt:role/membership-coordinator
# capability: pt:capability/member-removal-from-team
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/domain-models/domain-map.md (Membership & hiring; "What the team decides,
#          and what is reserved"), ontologies/product-team/domain-models/journey-map.md (member-removal),
#          ontologies/management/domain-models/journey-map.md (termination, stage 1),
#          ontologies/product-team/knowledge-graph/graph.yaml, mgmt:catalog/contract/termination-decision,
#          mgmt:catalog/contract/offboarding
# rules: mgmt:catalog/invariant/only-management-ends-employment, pt:catalog/invariant/consensus-not-voting
# Decided 7 December 2026 (ontologies/product-team/domain-models/decisions-steward-survey.md, Management 10 and 12):
# a TMLU review or direct renegotiation is a condition before a removal is decided; Business Support's coaching is
# never a condition; the removal is raised and recorded first, then reviewed; a member with no TMLU skips the review
# with a recorded reason; an open review closes as overtaken; no AI agent prepares the comparison.
# Decided: the member concerned declares the stake, stands aside and is heard first (open register pt-099); a removal
# the team cannot agree on goes to facilitation, then the Management Team, whose decision binds (K-03); the original
# TMLU record stays with the team and goes to Governance only when a termination case starts (open register
# confirmation 2).
# Not covered, because undecided: what a removal leads to (termination or redeployment) and what passes to
# Employment & separation; the rest of the removed member's TMLU record (see the entry, Open questions 6).
# See capabilities/member-removal-from-team.md.
Feature: Member removal from team

  Background:
    Given a person is a member of a Product Team
    And members have raised that the member should leave the team

  Scenario: The team removes a member by consensus
    Given the removal has been recorded as raised
    And a TMLU review or a direct renegotiation has been held since
    When the team reaches consensus that the member leaves the team
    Then the person is no longer a member of the team
    And the person remains an employee of Durion Software Solutions

  Scenario: Without consensus nobody is removed
    When the team does not reach consensus that the member leaves the team
    Then the person remains a member of the team
    And no vote or tie-breaker removes the member

  Scenario: A removal ends no employment
    Given the team has removed the member by consensus
    When the removal is recorded
    Then no employment is ended by it
    And it is not passed on as a resignation
    And no offboarding starts on the removal alone

  Scenario: The removed member's responsibilities are passed on to be reallocated
    Given the team has removed the member by consensus
    When the removal is recorded
    Then the TMLU steward is told that the person is no longer a member
    And the responsibilities the person held are to be reallocated among the members

  # Steward survey, Management 12 (7 December 2026).
  Scenario: A removal is raised and recorded before it is reviewed
    When the Membership coordinator records that the removal has been raised
    Then the recorded removal is the occasion for a TMLU review of the member
    And a TMLU review of the member that was already open closes as overtaken
    And no AI agent prepares the comparison of the member's commitments for the review

  # Steward survey, Management 12 (7 December 2026).
  Scenario: A member with no TMLU skips the review with a recorded reason
    Given the removal has been recorded as raised
    And the member has no TMLU in the team's records
    When the review would be held
    Then the review is skipped
    And the reason it was skipped is recorded

  # Steward survey, Management 10 (7 December 2026).
  Scenario: A removal is not decided before resolution has been tried
    Given the removal has been recorded as raised
    And no TMLU review or direct renegotiation has been held since, and none was skipped with a recorded reason
    When the team is asked to decide the removal
    Then the removal is not decided
    And the person remains a member of the team
    And Business Support's coaching is offered but is not a condition
