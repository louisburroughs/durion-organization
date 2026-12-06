# id: pt:catalog/specification/member-removal-from-team
# status: draft
# steward: TBD
# capability: pt:capability/member-removal-from-team
# sources: ontologies/product-team/domain-models/domain-map.md (Membership & hiring; "What the team decides,
#          and what is reserved"), ontologies/product-team/domain-models/journey-map.md (member-removal),
#          ontologies/management/domain-models/journey-map.md (termination, stage 1),
#          ontologies/product-team/knowledge-graph/graph.yaml, mgmt:catalog/contract/termination-decision,
#          mgmt:catalog/contract/offboarding
# rules: mgmt:catalog/invariant/only-management-ends-employment, pt:catalog/invariant/consensus-not-voting
# Not covered, because undecided: whether resolution must be attempted first; whether the member concerned
# takes part in the consensus; what a removal leads to (termination or redeployment) and what passes to
# Employment & separation; a removal the team cannot agree on; the removed member's TMLU record.
# See capabilities/member-removal-from-team.md.
Feature: Member removal from team

  Background:
    Given a person is a member of a Product Team
    And members have raised that the member should leave the team

  Scenario: The team removes a member by consensus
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
    Then Responsibilities & TMLUs learns that the person is no longer a member
    And the responsibilities the person held are to be reallocated among the members
