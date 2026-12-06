# id: pt:catalog/specification/scope-change-initiation
# status: draft
# steward: TBD
# capability: pt:capability/scope-change-initiation
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/invariant/consensus-not-voting; mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team
# Roles are candidates from the Product Team graph. No periods, counts or thresholds are stated because none is recorded.
# "Flagged scope change" and "confirmed scope change" are proposed names (shape only).
# Not specified because undecided: where the existing product scope ends and how it is stated;
#          whether the team's consensus is needed before a scope change starts; how the domain model reaches the comparison;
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
