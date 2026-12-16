# id: pt:catalog/specification/scope-change-modeling
# status: accepted
# version: 1.0.0
# steward: pt:role/domain-modeler
# capability: pt:capability/scope-change-modeling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason; roles;
#          pt:journey/product-scope-change stages 1 to 5; pt:journey/scope-change-remodeling stages 2 and 4);
#          ontologies/product-team/domain-models/context-map.md ("scope changes", "proposed ontology", "agreed model");
#          ontologies/product-team/domain-models/domain-map.md ("What the team decides, and what is reserved");
#          pt:catalog/invariant/consensus-not-voting; guidelines/product-ontology/README.md (rules 2, 3, 4 and 5)
# rules: pt:catalog/invariant/consensus-not-voting
# The mode (AI-assisted) is a candidate.
# Decided 9 December 2026 (open register pt-078, Product Evolution 2): this capability is for changes to an existing
#          product; a proposed ontology is drafted in Strategic domain modeling.
# Not specified because undecided: where a scope change becomes a replacement of the product mandate; what happens to a reworked model when a reserved change is declined; whether
#          the reworked model is traced before the team agrees it.
# See Open questions in capabilities/scope-change-modeling.md.
Feature: Scope change modeling
  Reworking the product's domain model first, when the roadmap changes the scope of an existing product.

  # Basis: graph description and mode reason; context map, "scope changes" and "agreed model";
  #        pt:journey/product-scope-change stages 1, 2 and 5
  Scenario: A reworked model the team agrees becomes the agreed model
    Given a scope change has been confirmed in Scope change initiation
    And a model of the product's domain exists
    And the Domain modeler has drafted the reworked model for the scope change
    When the team agrees the reworked model by consensus
    Then the reworked model is the product's agreed model
    And it is available to Catalog stewardship & change control to be recorded in the catalog

  # Basis: graph description ("Rework the model first"); context map, "A change of scope starts with the model"
  Scenario: Nothing is reworked without a confirmed scope change
    Given no scope change has been confirmed in Scope change initiation
    When a rework of the model is asked for
    Then no reworked model is drafted

  # Basis: graph mode reason ("AI drafting the revised model"); guidelines rule 5 (Established)
  Scenario: A drafted rework is a draft until the team has agreed it
    Given a reworked model has been drafted
    And the team has not agreed it
    Then the reworked model is a draft
    And it is not passed to Catalog stewardship & change control as the agreed model

  # Basis: pt:catalog/invariant/consensus-not-voting, points 2 and 3
  Scenario: A vote does not agree a reworked model
    Given the members disagree on the reworked model
    When a vote or a tie-breaker is proposed to settle it
    Then no reworked model is agreed by it
    And the matter stays undecided inside the team until consensus is reached

  # Basis: domain map, "What the team decides, and what is reserved" (replacing the product mandate);
  #        pt:journey/product-scope-change, stage 4 before stage 5; context map, "agreed model"; guidelines rule 2
  Scenario: Reworking the model authorizes no change of mandate and records nothing in the catalog
    Given a reworked model has been drafted for a scope change
    Then it does not decide whether the change stays within the product mandate
    And nothing in the catalog is changed by Scope change modeling
