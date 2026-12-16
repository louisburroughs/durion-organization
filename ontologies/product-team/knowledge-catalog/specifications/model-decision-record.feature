# id: pt:catalog/specification/model-decision-record
# status: accepted
# version: 1.0.0
# steward: pt:role/domain-modeler
# capability: pt:capability/model-decision-record
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode reason, relations);
#          ontologies/product-team/domain-models/context-map.md ('agreed model');
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stages 7, 8 and 13);
#          guidelines/product-ontology/03-knowledge-authority.md (Decision records; DDR parts are Proposed);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 3)
# rules: pt:catalog/invariant/consensus-not-voting, pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog, tech:catalog/policy/engineering-principles-domain-modelling (EP-DOM-16)
# Decided 7 December 2026 (Product Ontology 3): each business rule's decision is recorded here as a Domain Decision
# Record; ADRs stay in Product engineering's ADR set and link to the records both ways.
# Not covered, because undecided: how a record is revisited or superseded; who confirms a record once its authors have left; how long records
# are kept. See Open questions in capabilities/model-decision-record.md.
Feature: Model decision record

  Scenario: A record of a modeling choice stands once the people who made the choice confirm it
    Given a modeling or context-boundary choice has been made
    And a model decision record has been drafted from the modeling discussion, stating the context, the options considered, the choice and the reasons
    When the people who made the choice confirm that it states their reasons correctly
    Then the record stands as the model decision record of that choice
    And it is filed with the agreed model in Catalog stewardship & change control

  Scenario: A drafted record that has not been confirmed is not the record
    Given a model decision record has been drafted with AI help
    When the people who made the choice have not confirmed that it states their reasons
    Then the draft is not the model decision record of that choice
    And nothing is filed with the agreed model

  Scenario: Recording the reasons changes no choice and approves no meaning
    Given a model decision record stands for a modeling choice
    When the record is filed with the agreed model
    Then the modeling choice is the one the team made, unchanged by the record
    And no meaning is approved into the catalog by the record

  Scenario: A business rule's decision is recorded as a Domain Decision Record
    Given a decision behind a business rule has been made
    When its reasons are recorded
    Then they are recorded here as a Domain Decision Record
    And the record stands once the people who made the decision confirm it

  Scenario: An architecture decision is linked, not recorded here
    Given an architecture decision implements a modeling choice or a business rule's decision
    When the decision is to be recorded
    Then it is recorded in Product engineering's ADR set, not here
    And the model decision record and the ADR each link to the other
