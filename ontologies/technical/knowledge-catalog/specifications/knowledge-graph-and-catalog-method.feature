# id: tech:catalog/specification/knowledge-graph-and-catalog-method
# status: accepted
# version: 1.0.0
# steward: tech:role/ontology-methodologist
# capability: tech:capability/knowledge-graph-and-catalog-method
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 3),
#          ontologies/technical/domain-models/domain-map.md (Knowledge Engineering; purpose; Decisions from review on standards),
#          ontologies/technical/domain-models/context-map.md (open host service), guidelines rules 2 and 5, guide 3,
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 10)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 to 3)
# "Method revision" is a proposed name.
# Not covered, because undecided: the node and edge types of a product graph; the quality criteria; which
# Product Team subdomain receives the method. The ambiguity criteria are written in tech:capability/ambiguity-criteria-writing (tech-040). See Open questions in capabilities/knowledge-graph-and-catalog-method.md.
Feature: Knowledge graph and catalog method

  Scenario: An approved method version is offered to Product Teams
    Given an AI agent has drafted a method revision saying how agreed meaning moves into the knowledge graph and the catalog
    When the Ontology methodologist approves the revision
    Then the revised method is available to Product Teams
    And no team is required to follow it

  @proposed
  Scenario: A drafted revision is not offered until it is approved
    Given an AI agent has drafted a method revision
    And the Ontology methodologist has not approved it
    When a Product Team asks for the current method
    Then the team is given the last approved method version
    And the drafted revision is not shown as the method

  Scenario: The method moves no meaning into a team's catalog
    Given a Product Team has adopted the method while building the ontology of the product it already runs
    When the Domain modeler applies the method to the product's domain model
    Then only meaning the team's steward has approved is moved into the product's catalog and graph
    And the Technical Team has approved, written or changed nothing in the team's ontology

  Scenario: A revision that should become a rule goes to the guidelines
    Given an approved method revision would change what every product ontology must do
    When the Ontology methodologist decides it should bind teams
    Then it is taken to the revision of the product-ontology guidelines
    And it binds no team until the Management Team's Standards subdomain has approved it

  Scenario: The ambiguity criteria are written before a domain agent method is trialled
    Given a version of a domain agent method is to be trialled in Domain agent methods
    And the Ontology methodologist has not written the ambiguity criteria
    When the trial and the missed-ambiguity test are to start
    Then no ambiguity criterion is handed to Domain agent methods on an assumption
    And the Ontology methodologist writes the criteria first, in Ambiguity criteria writing
