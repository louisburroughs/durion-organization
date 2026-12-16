# id: pt:catalog/specification/roadmap-prioritization
# status: accepted
# version: 1.0.0
# steward: pt:role/roadmap-steward
# capability: pt:capability/roadmap-prioritization
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/invariant/consensus-not-voting; mgmt:catalog/contract/strategy-to-product-roadmap-improvement-strategic-themes; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 3, Finance 6, Management 7)
# Roles are from the Product Team graph, accepted in approval round 4a. No periods, counts or thresholds are stated because none is recorded.
# "Prioritization proposal" and "agreed roadmap" are proposed names (shape only).
# Not specified because undecided: what a roadmap must contain and the period it covers; which inputs must be present
#          before an order is proposed; where the line of the existing product scope falls; whether a strategic theme
#          binds the roadmap; what counts as deadlock beyond P-17 (the route is decided: E-0 to E-3, K-03).
Feature: Roadmap prioritization
  Deciding and ordering the improvements to the product within its existing scope,
  as a collective team decision informed by strategy, feedback and analysis.

  # Journey: pt:journey/roadmap-cycle, stages 6 and 7. Rules: pt invariants/consensus-not-voting.
  Scenario: The team agrees the order of improvements by consensus
    Given the Roadmap steward has prepared a prioritization proposal for improvements within the product's existing scope
    And the proposal is informed by the strategic themes, the stated customer needs and the usage insights at hand
    When the Product Team reaches consensus on the proposed order
    Then the proposed order is the agreed roadmap
    And the agreed roadmap is kept in Product roadmap & improvement

  # Rules: pt invariants/consensus-not-voting (points 1 and 2). Graph: the Roadmap steward has no authority over the final decision.
  Scenario: A proposed order is not the roadmap until the team has agreed it
    Given the Roadmap steward has prepared a prioritization proposal
    And the Product Team has not reached consensus on it
    When the roadmap is asked for
    Then the proposed order is not given as the agreed roadmap
    And neither the Roadmap steward, a majority of the members nor an AI agent makes it the roadmap

  # Rules: pt invariants/consensus-not-voting (point 3).
  Scenario: Without consensus the roadmap stays as it was
    Given the Product Team has an agreed roadmap
    And the Roadmap steward has prepared a new prioritization proposal
    When the Product Team does not reach consensus on the new order
    Then the earlier agreed roadmap is unchanged
    And the matter stays undecided in the team

  # Domain map: Product roadmap & improvement, "within its existing scope". Graph: pt:capability/scope-change-initiation.
  Scenario: An improvement beyond the product's existing scope is not ordered as an improvement
    Given an improvement is known to go beyond the product's existing scope
    When the Roadmap steward prepares a prioritization proposal
    Then the improvement is not placed in the proposed order
    And it is taken up as a scope change in Product roadmap & improvement

  # Catalog: mgmt:catalog/contract/strategy-to-product-roadmap-improvement-strategic-themes (Permitted interactions; Error behaviour).
  Scenario: Strategic themes inform the roadmap and do not approve it
    Given the Management Team has set no strategic themes
    When the Product Team reaches consensus on a proposed order
    Then the proposed order is the agreed roadmap
    And the Management Team neither approves nor declines the roadmap through the strategic themes

  # Decisions from the steward survey, Product Evolution 3.
  Scenario: An imposed change is re-prioritized only on Product engineering's assessment
    Given a mandatory cross-team change, a retired standard or an ending AI model affects the product
    And the assessment of the change from Product engineering is not yet in hand
    When the Roadmap steward is to propose a new order for the change
    Then no order is proposed for it
    And once the assessment is in hand, the team orders the change by consensus
    And a declared mandatory change goes on to Mandatory change planning, and any other to Roadmap item handoff with its binding date

  # Decisions from the steward survey, Finance 6.
  Scenario: The agreed roadmap feeds the forecast
    Given the Product Team has an agreed roadmap
    When the team's draft budget is prepared
    Then the agreed roadmap goes to Revenue and cost forecasting
    And it reaches the draft budget only through the forecast

  # Decisions from the steward survey, Management 7.
  Scenario: An agreed roadmap is reopened only by consensus
    Given the Product Team has an agreed roadmap
    When a member asks for the roadmap to be changed
    Then the agreed roadmap stays as it is
    And it is changed only when the Product Team reaches consensus on a new order
