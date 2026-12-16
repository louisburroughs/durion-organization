# id: pt:catalog/specification/customer-need-synthesis
# status: accepted
# version: 1.0.0
# steward: pt:role/customer-insight-steward
# capability: pt:capability/customer-need-synthesis
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason, role edges),
#          ontologies/product-team/domain-models/context-map.md (row "feedback & needs"),
#          ontologies/product-team/domain-models/journey-map.md (Agreeing the product roadmap, stage 2;
#          Researching customer problems, stage 4),
#          pt:catalog/contract/feedback-collection-and-consolidation, pt:catalog/contract/customer-discovery-research
# rules: pt:catalog/invariant/consensus-not-voting
# Not covered, because undecided: what a stated need must contain; whether it may name a person; a
# disagreement between the Customer insight steward and the Roadmap steward; a need beyond the existing
# scope; revising or withdrawing a stated need.
# See Open questions in capabilities/customer-need-synthesis.md.
Feature: Customer need synthesis

  Scenario: Needs drafted from consolidated feedback reach the roadmap once confirmed
    Given the body of feedback holds feedback on a customer problem
    And a need has been drafted from it
    When the Customer insight steward confirms the drafted need
    Then it is a stated need
    And it is available to Product roadmap & improvement for the Roadmap steward to take in

  @proposed
  Scenario: A drafted need does not reach the roadmap until a person has confirmed it
    Given a need has been drafted from the body of feedback
    And the Customer insight steward has not confirmed it
    When the roadmap is to act on it
    Then it is not a stated need and does not reach Product roadmap & improvement

  @proposed
  Scenario: A drafted need the Customer insight steward declines is not stated
    Given a need has been drafted from the body of feedback
    When the Customer insight steward declines it
    Then it is not a stated need
    And the feedback it was drafted from stays in the body of feedback

  Scenario: Discovery findings are stated as needs here
    Given customer discovery research has recorded findings on a customer problem
    When a need is drafted from the findings and the Customer insight steward confirms it
    Then it is a stated need available to Product roadmap & improvement

  Scenario: A stated need informs the roadmap and decides nothing
    Given a stated need is available to Product roadmap & improvement
    When it is asked to order the roadmap or to stand as the team's decision
    Then it does neither
    And the roadmap is decided by the team's consensus
