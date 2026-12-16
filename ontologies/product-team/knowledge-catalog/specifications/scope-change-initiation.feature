# id: pt:catalog/specification/scope-change-initiation
# status: accepted
# version: 1.0.0
# steward: pt:role/roadmap-steward
# capability: pt:capability/scope-change-initiation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/invariant/consensus-not-voting; mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 1 and 16; Product Ontology 13)
# Roles are from the Product Team graph, accepted in approval round 4a. No periods, counts or thresholds are stated because none is recorded.
# "Flagged scope change" and "confirmed scope change" are proposed names (shape only).
# Not specified because undecided: where the existing product scope ends and how it is stated;
#          how the domain model reaches the comparison;
#          what becomes of a candidate whose flag is declined; whether a handed-on scope change can be withdrawn.
Feature: Scope change initiation
  Recognising when an improvement changes the product's scope
  and starting that change with the domain model.

  # Journey: pt:journey/product-scope-change, stage 1. Graph mode reason. Context map: "A change of scope starts with the model".
  Scenario: A confirmed scope change starts with the model
    Given a candidate improvement has been compared with the domain model
    And it has been flagged as changing what the product covers
    When the Roadmap steward confirms the flagged scope change
    Then the confirmed scope change is handed to Domain modeling & context mapping
    And it is not placed in the roadmap as an improvement

  # Graph mode reason: "a role holder confirms before the change starts".
  Scenario: A flag alone starts nothing
    Given an AI agent has flagged a candidate improvement as a scope change
    And the Roadmap steward has not confirmed it
    When the scope changes to model are looked for
    Then the flagged scope change is not among them
    And nothing has been handed to Domain modeling & context mapping

  # Graph mode reason (confirmation by a role holder).
  Scenario: A declined flag does not stand
    Given a candidate improvement has been flagged as a scope change
    When the Roadmap steward declines the flag
    Then no scope change starts
    And nothing is handed to Domain modeling & context mapping

  # Rules: pt invariants/consensus-not-voting; mgmt policies/venture-authorization-reserved-to-the-management-team (point 3). Journey stages 3 to 6.
  Scenario: Starting a scope change decides nothing
    Given the Roadmap steward has confirmed a scope change
    When it is handed to Domain modeling & context mapping
    Then the agreed roadmap is unchanged
    And the Product Team has not yet decided the scope change
    And the product mandate is neither replaced nor changed

  # Decisions from the steward survey, Product Evolution 1 and 16.
  Scenario: The Roadmap steward starts a scope change without waiting for consensus
    Given a candidate improvement has been flagged as changing what the product covers
    And the team has not been asked to agree it by consensus
    When the Roadmap steward confirms the flagged scope change
    Then the scope change starts with the model and may be traced for its impact to inform the team's decision
    And the scope change is agreed only later, by the team's consensus
    And no version of meaning is recorded and nothing is in force until approval and release

  # Decisions from the steward survey, Product Ontology 13.
  Scenario: A rule needing remodeling is taken in as a scope change
    Given a business rule has been found in Catalog stewardship & change control to need remodeling
    When the rule is sent to Product roadmap & improvement
    Then the rule is taken in as a candidate scope change and compared with the domain model
    And it starts with the model only once the Roadmap steward confirms it
