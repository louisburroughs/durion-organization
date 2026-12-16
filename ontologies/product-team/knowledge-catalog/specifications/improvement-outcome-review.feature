# id: pt:catalog/specification/improvement-outcome-review
# status: accepted
# version: 1.0.0
# steward: pt:role/roadmap-steward
# capability: pt:capability/improvement-outcome-review
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/journey-map.md; ontologies/product-team/domain-models/context-map.md; pt:catalog/invariant/consensus-not-voting; pt:catalog/contract/roadmap-prioritization; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 18)
# Roles are from the Product Team graph, accepted in approval round 4a. No periods, counts or thresholds are stated because none is recorded.
# "Drafted outcome conclusion" and "outcome judgement" are proposed names (shape only).
# The form of the intended result: third open register P-55 (pt3-060), 10 December 2026
#          (ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md).
# Not specified because undecided: which evidence beyond the named measure must be present;
#          how the release reaches the review; whether the team agrees a judgement by consensus.
Feature: Improvement outcome review
  Checking, after an improvement or a new release reaches customers, whether it achieved
  what the roadmap intended, and feeding the result back into the roadmap.

  # Third open register, P-55 (pt3-060).
  Scenario: The conclusion reads the named measure against its baseline and target
    Given a roadmap improvement has been released to customers
    And its roadmap item named one measure and its source, the baseline at hand-off, the target and when it is checked
    When the time the item stated for the check has come
    Then a drafted outcome conclusion compares the measure, read from its stated source, with the baseline and the target
    And the conclusion names no person and holds only aggregates

  # Journeys: pt:journey/improvement-outcome-review stage 4; pt:journey/roadmap-cycle stage 4. Graph mode reason.
  Scenario: An accepted conclusion is recorded and fed back into the roadmap
    Given a roadmap improvement has been released to customers
    And its roadmap item stated a measurable intended result when it was handed on
    And a drafted outcome conclusion compares what the improvement achieved with that intended result
    When the Roadmap steward accepts the conclusion
    Then the outcome judgement is recorded in Product roadmap & improvement
    And it is available to Roadmap prioritization for the next roadmap round

  # Decisions from the steward survey, Product Evolution 18.
  Scenario: A kaizen walk is not reviewed here
    Given a kaizen walk has been held
    When a review of its outcome is asked for in Product roadmap & improvement
    Then no outcome conclusion is drafted for it here
    And its review sits in Business Support's Team & individual coaching

  # Graph mode and mode reason (candidates).
  @proposed
  Scenario: A drafted conclusion is not the judgement until it is accepted
    Given a drafted outcome conclusion for a released improvement
    And the Roadmap steward has not accepted it
    When the outcomes of earlier improvements are reviewed for a roadmap round
    Then the draft is not given as an outcome judgement
    And nothing from it is fed back into the roadmap

  # Graph mode (candidate).
  @proposed
  Scenario: A declined conclusion does not stand
    Given a drafted outcome conclusion for a released improvement
    When the Roadmap steward declines it
    Then the draft does not stand as an outcome judgement
    And nothing from it is fed back into the roadmap

  # Rules: pt invariants/consensus-not-voting. Context map: "The roadmap is a collective decision".
  Scenario: An outcome judgement does not change the roadmap by itself
    Given an outcome judgement finds that an improvement did not achieve what was intended
    When the judgement is fed back into the roadmap
    Then the agreed roadmap is unchanged until the Product Team reaches consensus on a new order
    And the judgement is evidence for the prioritization, not a decision of the team

  # Journey trigger of pt:journey/improvement-outcome-review.
  Scenario: An improvement not yet released is not reviewed
    Given a roadmap improvement has not been released to customers
    When an outcome review of it is asked for
    Then no outcome conclusion is drafted for it
