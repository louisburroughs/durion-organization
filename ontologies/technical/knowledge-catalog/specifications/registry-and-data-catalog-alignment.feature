# id: tech:catalog/specification/registry-and-data-catalog-alignment
# status: accepted
# version: 1.0.0
# steward: tech:role/semantic-registry-curator
# capability: tech:capability/registry-and-data-catalog-alignment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 3 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/context-map.md (Business Support Team, "data catalog, stewardship";
#          external parties, "knowledge formats"),
#          ontologies/business-support/domain-models/journey-map.md (Bringing a business data asset under governance,
#          stage 4),
#          ontologies/technical/domain-models/journey-map.md (Aligning the registry with the data catalog, outcome and
#          stages 1 to 3),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          bss:catalog/contract/data-catalog-maintenance
# rules: tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them;
#        bss:catalog/policy/data-catalog-leaves-product-ontologies-with-their-teams
# decisions: ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 5),
#            ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 17),
#            ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-056), open-register-2/FINAL-SET.md (tech2-052)
# Not covered, because undecided: licence and decision records; assets with no registered model; review
# points. See Open questions in capabilities/registry-and-data-catalog-alignment.md.
Feature: Registry and data catalog alignment

  Scenario: The comparison uses the fields both sides share
    Given the registry exposes identifier, label, meaning, owning side, data asset reference and status
    And the data catalog exposes asset id, label, meaning, location, owning subdomain, classification, personal-data marking and status
    When the registry entry is compared with the data catalog entry
    Then the comparison uses identifier, label, meaning, owner and status
    And no storage format is required of either side

  @proposed
  Scenario: A field one side does not expose is not reported as agreeing
    Given the data catalog entry for an asset does not expose its meaning
    When the registry entry is compared with the data catalog entry
    Then the meaning is not reported as agreeing
    And the side that lacks the field is asked to expose it

  Scenario: The Data steward approves only catalog changes that settle a disagreement or change owner, classification or meaning
    Given a comparison has listed a difference on the data catalog's side
    When the catalog side changes an asset's owner, classification or meaning, or settles a disagreement between two records
    Then the change takes effect only with the Data steward's approval
    And a routine catalog entry is recorded without prior approval and sampled afterwards

  Scenario: The registry entry and the data catalog entry for an asset are compared and differences are listed
    Given a business data asset under governance has a data catalog entry and a registered model
    When the Semantic registry curator's agent compares the registry entry with the data catalog entry
    Then where they agree, the agreement is recorded
    And every difference is listed for the Semantic registry curator and the Data steward

  @proposed
  Scenario: A proposed alignment of the registry changes nothing until the Semantic registry curator approves it
    Given the agent has proposed an alignment of a registry entry with the data catalog
    When the Semantic registry curator has not yet approved it
    Then the registry entry is unchanged
    And once the curator approves it, the registry entry is aligned and the approval is recorded with it

  @proposed
  Scenario: A declined alignment does not stand
    Given the agent has proposed an alignment of a registry entry with the data catalog
    When the Semantic registry curator declines it
    Then the registry entry is unchanged
    And the difference stays listed

  Scenario: Alignment makes and changes no data catalog entry
    Given a difference lies on the data catalog's side
    When the registry and the data catalog are aligned
    Then no data catalog entry has been made or changed by alignment
    And the difference is listed for the Data steward

  Scenario: Alignment never changes the meaning of a registered model
    Given a difference could be settled only by changing a registered model's meaning
    When the registry and the data catalog are aligned
    Then the model is unchanged
    And the difference is listed with the model's governing team named

  Scenario: A difference changes neither side automatically and the governing team is told
    Given the registry entry and the data catalog entry for an asset disagree
    When they are compared
    Then neither the registry nor the data catalog is changed automatically
    And the difference is listed
    And the model's governing team is told

  Scenario: A data asset's retirement triggers a comparison
    Given a business data asset with a registered model is retired in the data catalog
    When the retirement is known to the Shared semantic model registry
    Then the registry entry is compared with the data catalog
    And any difference is listed and the model's governing team is told

  Scenario: The owning record's side changes
    Given the registry lists a business data asset by reference
    And the reference differs from the data catalog entry that owns the asset
    When the difference is settled
    Then the data catalog stays the record of the business data asset
    And the registry's reference follows the data catalog once the Semantic registry curator approves it
    And the registry records no business data asset of its own
