# id: pt:catalog/specification/capability-and-specification-writing
# status: accepted
# version: 1.0.0
# steward: pt:role/contract-and-tool-curator
# capability: pt:capability/capability-and-specification-writing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode reason, contributing roles,
#          relation to Catalog stewardship & change control); ontologies/product-team/domain-models/journey-map.md
#          (Building the ontology of an existing product, stage 12); operating model, step 3;
#          guidelines/product-ontology/08-how-to-build.md (step 15, a method, not a ratified rule)
# rules: pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog, pt:catalog/policy/catalog-updated-before-behavior-changes
# Decided 10 December 2026 (third open register): stories and specifications travel on a two-way row between Catalog
# stewardship & change control and Product engineering (pt3-043.12); the Catalog steward brings meaning to approval
# and the approval is the team's (R-44). See Open questions in capabilities/capability-and-specification-writing.md.
Feature: Capability and specification writing

  Scenario: Stories are organized into capabilities placed in the domain model
    Given the product's user stories are available
    When they are organized into capabilities
    Then each capability is something the business can do, not a screen or an endpoint
    And the Domain modeler has placed each capability in its subdomain

  Scenario: Each capability has a traceability record
    Given a capability has been placed in its subdomain
    When its traceability record is written
    Then the record names its actors, goal, preconditions and exceptions
    And it links the capability's specification, contract, journeys, owning domain and rules

  Scenario: A specification stands only once its acceptance criteria are approved
    Given a specification has been written with acceptance criteria in Gherkin
    And each scenario names a business outcome
    When the Contract and tool curator approves its acceptance criteria
    Then the specification is prepared for approval as meaning in Catalog stewardship & change control
    And it is not part of the approved catalog until its meaning is approved in Catalog stewardship & change control

  Scenario: A specification whose acceptance criteria are not approved does not go forward
    Given a specification has been written with acceptance criteria in Gherkin
    When the Contract and tool curator has not approved its acceptance criteria
    Then it is not prepared for approval as meaning
    And it stays a draft

  Scenario: Writing a specification makes no rule
    Given a scenario depends on a rule
    When the specification is written
    Then the rule is named and passed to rule classification
    And no rule is made or approved by writing the specification
