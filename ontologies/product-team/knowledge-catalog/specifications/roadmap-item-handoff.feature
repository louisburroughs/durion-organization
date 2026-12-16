# id: pt:catalog/specification/roadmap-item-handoff
# status: accepted
# version: 1.0.0
# steward: pt:role/roadmap-steward
# capability: pt:capability/roadmap-item-handoff
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/invariant/consensus-not-voting; pt:catalog/contract/roadmap-prioritization; pt:catalog/contract/work-planning; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 3 and 18)
# Roles are from the Product Team graph, accepted in approval round 4a. No periods, counts or thresholds are stated because none is recorded.
# "Drafted roadmap item" is a proposed name (shape only).
# The form of the intended result: third open register P-55 (pt3-060), 10 December 2026
#          (ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md).
# Not specified because undecided: what else a defined item holds; what
#          happens to items already handed on when a new order is agreed; what follows when a draft cannot be made to say
#          what the team meant.
Feature: Roadmap item handoff
  Turning agreed roadmap items into defined items the team can plan into work.

  # Third open register, P-55 (pt3-060).
  Scenario: An intended result states its five parts
    Given the Roadmap steward has confirmed a drafted roadmap item of the agreed roadmap
    When the item's intended result is stated
    Then it names one measure and where the measure is read from
    And it gives the measure's value at hand-off, the target, and when after release it is checked
    And it holds no personal data, only aggregates
    And an intended result that lacks any of these is treated as not stated

  # Decisions from the steward survey, Product Evolution 18.
  Scenario: An item is handed on only with a measurable intended result
    Given the Product Team has agreed its roadmap by consensus
    And the Roadmap steward has confirmed a drafted roadmap item
    And the item states no measurable intended result
    When the item is to be handed to Project management
    Then it is not handed on
    And once its measurable intended result is stated it is handed on, and Improvement outcome review can later compare against it

  # Decisions from the steward survey, Product Evolution 3.
  Scenario: An imposed change is handed on with its binding date
    Given an imposed change that is not a declared mandatory change has been placed in the agreed roadmap
    And the change carries a binding date
    When the item for it is handed on
    Then the roadmap item carries the binding date to Project management
    And a declared mandatory change is not handed on here but goes to Mandatory change planning

  # Journey: pt:journey/roadmap-cycle stage 8. Context map: "roadmap items". Graph mode reason.
  Scenario: Confirmed roadmap items are handed to Project management
    Given the Product Team has agreed its roadmap by consensus
    And a drafted roadmap item has been prepared for each agreed improvement to be planned
    When the Roadmap steward confirms that each drafted item says what the team meant
    Then the roadmap items are handed to Project management to be planned into work

  # Graph mode and mode reason (candidates).
  @proposed
  Scenario: A drafted roadmap item is not handed on until it is confirmed
    Given a drafted roadmap item
    And the Roadmap steward has not confirmed it
    When the items are handed to Project management
    Then the drafted item is not among them

  # Graph mode (candidate).
  @proposed
  Scenario: A declined drafted item is not handed on
    Given a drafted roadmap item
    When the Roadmap steward declines it
    Then the draft does not stand
    And it is not handed to Project management

  # Rules: pt invariants/consensus-not-voting. pt:catalog/contract/roadmap-prioritization guarantee 2.
  Scenario: Only items of the agreed roadmap are handed on
    Given an improvement that is not in the roadmap the team has agreed
    When it is put forward to be handed to Project management
    Then it is not handed on as a roadmap item

  # Rules: pt invariants/consensus-not-voting. Domain map: Project management.
  Scenario: Handing off changes no roadmap and plans no work
    Given the Product Team has an agreed roadmap
    When roadmap items from it are handed to Project management
    Then the agreed roadmap is unchanged in its order and in what the team agreed
    And no work has been planned or matched to a member by the handoff
