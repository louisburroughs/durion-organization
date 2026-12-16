# id: pt:catalog/specification/bounded-context-mapping
# status: accepted
# version: 1.0.0
# steward: pt:role/domain-modeler
# capability: pt:capability/bounded-context-mapping
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/domain-models/domain-map.md (Product Ontology; Domain modeling & context mapping);
#          ontologies/product-team/domain-models/context-map.md ("agreed model"; Technical Team, "ontology methods,
#          coaching"); ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason; roles;
#          pt:journey/existing-product-ontology-build stages 7, 8 and 15; pt:journey/scope-change-remodeling stages 2
#          and 4); pt:catalog/invariant/consensus-not-voting; guidelines/product-ontology/README.md (rules 2, 5 and 7;
#          "How to read the rules"); guidelines/product-ontology/02-lifecycle.md (step 2; context-mapping guidance)
# rules: pt:catalog/invariant/consensus-not-voting; tech:catalog/policy/engineering-principles-domain-modelling (EP-DOM-01, EP-DOM-04)
# The mode (AI-assisted) is a candidate.
# Decided 7 December 2026 (Product Ontology 1): the context map needs the team's consensus.
# Not specified because undecided: whether the context map travels as part of the "agreed model"; how a product's
#          map and the organization's team maps are kept in step.
# See Open questions in capabilities/bounded-context-mapping.md.
Feature: Bounded context mapping
  Defining the product's bounded contexts and the relationships and integration patterns between them.

  # Basis: graph mode reason; guide 2, step 2 (Established); pt:journey/existing-product-ontology-build stages 8 and 15;
  #        context map, "agreed model"
  Scenario: A context map the team agrees becomes part of the agreed model
    Given a model of the product's domain exists
    And the Domain modeler has drafted the product's bounded contexts, the relationships between them and the integration pattern of each
    And the draft has been checked against the context-mapping design rules
    When the team agrees the context map by consensus
    Then the context map is part of the agreed model
    And it is available to Catalog stewardship & change control to be recorded in the catalog

  # Basis: graph mode reason ("AI proposes maps"); guidelines, rule 5 (Established)
  Scenario: A drafted context map is a draft until the team has agreed it
    Given a context map of the product has been drafted
    And the team has not agreed it
    Then the context map is a draft
    And it is not passed to Catalog stewardship & change control as part of the agreed model

  # Basis: guide 2, context-mapping guidance (Proposed); guidelines README, "How to read the rules"
  @proposed
  Scenario: A link that departs from a design rule stands only with its reason recorded
    Given a drafted link departs from a context-mapping design rule
    And no reason for the departure has been recorded
    Then the departure is shown to the Domain modeler as a finding of the check
    And the link is not put to the team as part of the context map until the reason is recorded

  # Basis: pt:catalog/invariant/consensus-not-voting, points 2 and 3
  Scenario: A vote does not agree a context map
    Given the members disagree on a context boundary or an integration pattern
    When a vote or a tie-breaker is proposed to settle it
    Then no context map is agreed by it
    And the matter stays undecided inside the team until consensus is reached

  # Basis: guide 2, step 2 and rule 7 (Established); context map ("Agreed models are recorded in the catalog")
  Scenario: Drawing the context map writes no contract and records nothing in the catalog
    Given the team has agreed the product's context map
    Then nothing in the catalog is changed by Bounded context mapping
    And no cross-domain contract is written by it
    And each link is left for Contract definition to realize in a cross-domain contract
