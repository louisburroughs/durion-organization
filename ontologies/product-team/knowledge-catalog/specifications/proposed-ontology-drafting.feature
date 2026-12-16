# id: pt:catalog/specification/proposed-ontology-drafting
# status: accepted
# version: 1.0.0
# steward: pt:role/venture-proposer
# capability: pt:capability/proposed-ontology-drafting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/domain-models/domain-map.md (Product Evolution; New product & ontology proposals;
#          What the team decides, and what is reserved); ontologies/product-team/domain-models/context-map.md
#          (New product & ontology proposals to Domain modeling & context mapping, "proposed ontology"; Product roadmap
#          & improvement to Domain modeling & context mapping, "scope changes"); ontologies/product-team/knowledge-graph/graph.yaml
#          (mode and mode reason; roles); ontologies/management/domain-models/journey-map.md; guidelines/product-ontology/README.md;
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 1, 2 and 7)
# Roles are from the Product Team graph, accepted in approval round 4a. The mode (AI-led, human-approved) is a candidate.
# Not specified because undecided: what a proposed ontology must contain; an idea whose place inside or outside the
#          existing product's scope is unclear; what becomes of it when the proposal is declined; drafting when the
#          Technical Team or the Management Team proposes.
# See Open questions in capabilities/proposed-ontology-drafting.md.
Feature: Proposed ontology drafting
  Outlining the proposed ontology that a new product would start from.

  # Journey: mgmt:journey/new-venture-to-running-team, stage 1; pt:journey/new-product-proposal, stage 3
  # Basis: graph mode reason; context map, "proposed ontology"
  Scenario: An outline the Venture proposer approves is the proposed ontology
    Given an idea for a new product outside the existing product's scope has been taken up in New product & ontology proposals
    And an outline of the ontology the new product would start from has been drafted from the idea and the product ontology guidelines
    When the Venture proposer reviews the outline and approves it
    Then the outline is the proposed ontology
    And the proposed ontology can support the new venture proposal
    And the proposed ontology is available to Domain modeling & context mapping

  # Basis: decisions from the steward survey, Product Evolution 1 and 2
  Scenario: The outline is drafted in Strategic domain modeling and kept as a draft with the proposing team
    Given an idea for a new product outside the existing product's scope has been taken up in New product & ontology proposals
    When the outline of its ontology is drafted
    Then Strategic domain modeling drafts it, not Scope change modeling
    And the Domain modeler drafts it without waiting for the team's consensus
    And it is kept as status draft in the proposing team's product ontology repository
    And it moves to the new product's own repository only once the Management Team authorizes the venture

  # Basis: graph mode reason ("a role holder reviews it before it supports a proposal")
  Scenario: An outline that is not approved supports no proposal
    Given an outline of the ontology a new product would start from has been drafted
    And the Venture proposer has not approved the outline
    Then the outline is not the proposed ontology
    And it does not support a new venture proposal
    And it is not passed to Domain modeling & context mapping as the proposed ontology

  # Basis: domain map (the Management Team decides whether to authorize a new venture); guidelines, rules 2 and 5 (Established)
  Scenario: The proposed ontology authorizes nothing and approves no meaning
    Given the Venture proposer has approved the proposed ontology
    When the proposed ontology supports a new venture proposal
    Then no new venture is authorized by it
    And the decision whether to authorize the venture remains the Management Team's
    And the proposed ontology remains a draft model that approves no meaning in any product's catalog

  # Basis: domain map (Product roadmap & improvement: within the existing scope); context map, "scope changes"
  Scenario: An idea inside the existing product's scope is not given a proposed ontology
    Given an idea that falls inside the existing product's scope
    When a proposed ontology is asked for it
    Then no proposed ontology is drafted for it
    And the idea is handled in Product roadmap & improvement as an improvement of the existing product
