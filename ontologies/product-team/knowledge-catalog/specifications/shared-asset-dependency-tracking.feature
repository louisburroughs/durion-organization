# id: pt:catalog/specification/shared-asset-dependency-tracking
# status: accepted
# version: 1.0.0
# steward: pt:role/domain-modeler
# capability: pt:capability/shared-asset-dependency-tracking
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies, pt:catalog/policy/team-records-the-components-its-product-ships
# sources: ontologies/product-team/knowledge-graph/graph.yaml (candidate capability, its description, mode reason and
#          relations to the Shared semantic model registry, MCP tool generation and Contracts & MCP tool catalog);
#          ontologies/product-team/domain-models/journey-map.md (pt:journey/existing-product-ontology-build, stage 23;
#          pt:journey/shared-asset-change-response); ontologies/technical/knowledge-graph/graph.yaml
#          (tech:journey/shared-model-reuse, tech:journey/shared-model-version-update);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 16)
# Decided 7 December 2026 (Product Ontology 16): every new version, fault or withdrawal of an adopted shared model is
#          notified; faulty or withdrawn models stay findable with a warning; the team decides when to act and records
#          the risk; recording the dependency after adoption is order only.
# Not specified because undecided: registry statuses for faulty, superseded or withdrawn models; the versioning
#          convention; how code-side effects reach Product engineering.
Feature: Shared asset dependency tracking
  Recording which shared semantic models, generators and validation tooling versions the product ontology depends on,
  and acting when one of them is changed, withdrawn or found faulty.

  Scenario: The shared assets the ontology depends on are recorded with their versions
    Given the product ontology uses a shared semantic model the team has adopted, an MCP generator and validation tooling from the Technical Team
    When its shared asset dependencies are recorded
    Then the dependency record holds each of them with the version the product ontology uses

  Scenario: A notice about a shared asset is matched to the dependency record
    Given the dependency record holds a version of a shared semantic model
    When the Technical Team notifies that the model is changed, withdrawn or found faulty
    Then the parts of the product ontology that depend on it are identified from the dependency record
    And a response is put to the Domain modeler

  Scenario: A response to a changed, withdrawn or faulty asset is carried out only once approved
    Given a response to a notice about a shared asset has been proposed
    And the Domain modeler has not approved it
    Then the response is not carried out
    And the dependency record is unchanged

  Scenario: The product keeps its recorded version until the team chooses to move
    Given the governing team has released a new version of a shared model the product depends on
    When the team has not decided to move to it
    Then the dependency record still holds the version the product uses
    And once the team's decision to move is approved the record holds the new version

  Scenario: A changed generator is passed on for regeneration of the MCP catalog
    Given the dependency record holds the version of an MCP generator
    When the Domain modeler approves the response to a change in that generator
    Then the change is passed to Contracts & MCP tool catalog for the MCP catalog to be regenerated
    And the dependency record regenerates nothing itself

  Scenario: Every new version, fault or withdrawal is put to the team
    Given the dependency record holds a version of a shared semantic model the team adopted
    When the governing team releases a new version of it, finds it faulty or withdraws it
    Then the notice is matched to the dependency record
    And it is put to the Domain modeler, an ordinary new version included

  Scenario: A faulty or withdrawn model stays findable with a warning and the team records the risk
    Given a shared semantic model the product depends on has been found faulty or withdrawn
    When the team has not yet decided to act
    Then the model stays findable in the dependency record with a warning
    And if the team stays on it for now, the risk it accepts is recorded
