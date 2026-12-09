# id: pt:catalog/specification/knowledge-graph-authoring
# status: draft
# steward: TBD
# capability: pt:capability/knowledge-graph-authoring
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason);
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 17);
#          guidelines/product-ontology/08-how-to-build.md (step 18);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 2)
# rules: none in the catalog; guidelines rule 11 (Proposed)
# Decided 7 December 2026 (Product Ontology 2): concept nodes wait for approved meaning.
# Not covered, because undecided: which node and edge types a product graph may use; whether candidate
# capabilities and roles are nodes; what follows a fault found by the checks. See Open questions in
# capabilities/knowledge-graph-authoring.md.
Feature: Knowledge graph authoring

  Scenario: A graph change stands only once the Domain modeler has approved it
    Given AI has prepared a change to the product's knowledge graph
    When the Domain modeler has not approved it
    Then the change is not merged
    And the knowledge graph is unchanged

  Scenario: A concept node is drawn from the catalog entry it stands for
    Given the catalog holds an entry for a concept
    When the concept is added to the knowledge graph
    Then its node has the same id as the catalog entry
    And the node resolves to that entry

  Scenario: The catalog's concepts only become concept nodes
    Given a concept the catalog holds no entry for
    When a graph change would add a node for it
    Then no concept node is added for it

  Scenario: A concept whose meaning is not approved gets no concept node
    Given the catalog holds a proposed entry for a concept
    And its meaning has not been approved
    When a graph change would add a concept node for it
    Then no concept node is added for it

  Scenario: A graph-only node names what defines it
    Given a graph-only node is to be added for something that is not a document
    When the graph change is prepared
    Then the node names the concept or asset that defines it

  Scenario: The graph change is checked before it is put for approval
    Given a change to the knowledge graph has been prepared
    When it is checked with the validation tooling
    Then the result of the checks is before the Domain modeler when the change is put for approval
