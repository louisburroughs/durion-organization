# id: pt:catalog/specification/improvement-outcome-review
# status: draft
# steward: TBD
# capability: pt:capability/improvement-outcome-review
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/journey-map.md; ontologies/product-team/domain-models/context-map.md; pt:catalog/invariant/consensus-not-voting; pt:catalog/contract/roadmap-prioritization
# Roles are candidates from the Product Team graph. No periods, counts or thresholds are stated because none is recorded.
# "Drafted outcome conclusion" and "outcome judgement" are proposed names (shape only).
# Not specified because undecided: how an intended result is expressed; which evidence must be present and how long after release;
#          how the release reaches the review; whether the team agrees a judgement by consensus.
Feature: Improvement outcome review
  Checking, after an improvement or a new release reaches customers, whether it achieved
  what the roadmap intended, and feeding the result back into the roadmap.

  # Journeys: pt:journey/improvement-outcome-review stage 4; pt:journey/roadmap-cycle stage 4. Graph mode reason.
  Scenario: An accepted conclusion is recorded and fed back into the roadmap
    Given a roadmap improvement has been released to customers
    And what the roadmap intended for it has been stated
    And a drafted outcome conclusion compares what the improvement achieved with what was intended
    When the Roadmap steward accepts the conclusion
    Then the outcome judgement is recorded in Product roadmap & improvement
    And it is available to Roadmap prioritization for the next roadmap round

  # Graph mode and mode reason (candidates).
  Scenario: A drafted conclusion is not the judgement until it is accepted
    Given a drafted outcome conclusion for a released improvement
    And the Roadmap steward has not accepted it
    When the outcomes of earlier improvements are reviewed for a roadmap round
    Then the draft is not given as an outcome judgement
    And nothing from it is fed back into the roadmap

  # Graph mode (candidate).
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
