# id: pt:catalog/specification/strategic-domain-modeling
# status: accepted
# version: 1.0.0
# steward: pt:role/domain-modeler
# capability: pt:capability/strategic-domain-modeling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/domain-models/domain-map.md (Product Ontology; Domain modeling & context mapping;
#          New product & ontology proposals); ontologies/product-team/domain-models/context-map.md (Domain modeling &
#          context mapping to Catalog stewardship & change control, "agreed model"; Technical Team, "ontology methods,
#          coaching"; New product & ontology proposals to Domain modeling & context mapping, "proposed ontology");
#          ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason; roles);
#          pt:catalog/invariant/consensus-not-voting; guidelines/product-ontology/README.md (rules 2 and 5);
#          guidelines/product-ontology/02-lifecycle.md (step 1); pt:catalog/contract/proposed-ontology-drafting;
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 2)
# rules: pt:catalog/invariant/consensus-not-voting; tech:catalog/policy/engineering-principles-domain-modelling (EP-DOM-02, EP-DOM-05)
# The mode (AI-assisted) is a candidate.
# Decided 7 December 2026 (Product Evolution 2): this capability drafts a new product idea's ontology outline, kept as
#          status: draft in the proposing team's product ontology repository and moved to the new product's repository
#          once the venture is authorized; Scope change modeling stays for changes to an existing product.
# Decided 10 December 2026 (third open register, pt3-043.1): a draft division for a new product idea needs no team
#          consensus before it supports the outline; it stays status: draft.
# Not specified because undecided: what a model must contain to be agreed; what consensus requires; what becomes of
#          the model when a proposal is declined; what the other journeys that use the capability ask of it.
# See Open questions in capabilities/strategic-domain-modeling.md.
Feature: Strategic domain modeling
  Modelling the product's domain and dividing it into subdomains, using the Technical Team's ontology methods and coaching.

  # Basis: graph mode reason ("a strategic judgement the team makes by consensus"); context map, "agreed model";
  #        guide 2, step 1 (Established)
  Scenario: A division of the domain the team agrees by consensus is the agreed model
    Given the Domain modeler has drafted a model of the product's domain that states the business scope and divides the domain into subdomains
    And the draft was made using the Technical Team's ontology methods
    When the team agrees the division by consensus
    Then the division is the agreed model
    And the agreed model is available to Catalog stewardship & change control to be recorded in the catalog

  # Basis: graph mode reason ("AI can draft and challenge options but not own the choice"); guidelines, rule 5 (Established)
  Scenario: A drafted division is not the agreed model until the team has agreed it
    Given a division of the product's domain has been drafted
    And the team has not agreed the division by consensus
    Then the division is a draft
    And it is not passed to Catalog stewardship & change control as the agreed model
    And the Technical Team's methods and coaching have decided nothing for the team

  # Basis: pt:catalog/invariant/consensus-not-voting, points 2 and 3
  Scenario: A vote does not agree a model
    Given the members disagree on how the product's domain is divided
    When a vote or a tie-breaker is proposed to settle the division
    Then no division is agreed by it
    And the division stays undecided inside the team until consensus is reached

  # Basis: context map ("Agreed models are recorded in the catalog"); guidelines, rule 2 (Established)
  Scenario: Agreeing a model records nothing in the catalog
    Given the team has agreed a model of the product's domain by consensus
    When the agreed model is made available
    Then nothing in the catalog is changed by Strategic domain modeling
    And recording the agreed model in the catalog sits in Catalog stewardship & change control

  # Journey: pt:journey/new-product-proposal, stage 3
  # Basis: graph (Domain modeler's contribution to Proposed ontology drafting); domain map (the Management Team decides
  #        whether to authorize a new venture); pt:catalog/contract/proposed-ontology-drafting, guarantee 4
  Scenario: A draft division for a new product idea supports the outline and nothing more
    Given an idea for a new product has been taken up in New product & ontology proposals
    And the ontology the new product would start from is being outlined
    When the Domain modeler drafts a division of the new product's domain into subdomains
    Then the draft division is available for the outline of the proposed ontology
    And no new venture is authorized by it
    And it is not recorded as approved meaning in any product's catalog

  # Journey: pt:journey/new-product-proposal, stage 3
  # Basis: steward survey, Product Evolution 2
  Scenario: The outline of a proposed ontology stays a draft with the proposing team
    Given an idea for a new product has been taken up in New product & ontology proposals
    When the proposing team's Domain modeler drafts the outline of its proposed ontology
    Then the outline is kept as status draft in the proposing team's product ontology repository
    And it moves to the new product's repository only once the venture is authorized
    And Scope change modeling is not used to draft it
