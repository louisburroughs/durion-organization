# id: pt:catalog/specification/conflict-of-interest-handling
# status: draft
# steward: TBD
# capability: pt:capability/conflict-of-interest-handling
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason),
#          ontologies/product-team/domain-models/context-map.md ("Code of conduct and conflict-of-interest
#          rule"), ontologies/product-team/domain-models/journey-map.md (consensus-decision, stage 2;
#          tmlu-agreement, stage 3), ontologies/management/domain-models/domain-map.md (Decisions from
#          review, "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?")
# rules: mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance,
#        pt:catalog/invariant/consensus-not-voting
# Not covered, because undecided: what the conflict-of-interest rule requires of a member with a stake
# (its content is not recorded); a decision in which every member has a stake; the member whose own
# matter it is; an undeclared stake; a stake found after the decision. No scenario says what happens to
# the decision once a stake is known. See capabilities/conflict-of-interest-handling.md.
Feature: Conflict of interest handling

  Background:
    Given a matter is before a Product Team for a consensus decision

  Scenario: A member's personal stake is known to the team before it decides
    Given a member has a personal stake in the matter
    When the member declares the stake
    Then the team knows of the stake before it decides the matter
    And the conflict-of-interest rule set in Governance is the rule applied to it

  Scenario: The team applies Governance's rule and sets none of its own
    When the team is asked to set or change the conflict-of-interest rule for its own decisions
    Then no rule of the team's own stands
    And the rule set in Governance is the one the team applies

  Scenario: A possible stake found by a check is not a declared interest
    Given a check of the matter against known stakes shows a member may have a stake in it
    When the member has not declared the stake
    Then the possible stake is put to the member and to the Consensus facilitator
    And nothing is recorded as the member's declared interest

  Scenario: Handling a stake does not replace consensus
    Given a member has declared a personal stake in the matter
    When the matter is decided
    Then it is a decision of the team only by consensus
    And no vote or tie-breaker settles it
