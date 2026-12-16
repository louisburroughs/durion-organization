# id: pt:catalog/specification/architecture-and-framework-selection
# status: accepted
# version: 1.0.0
# steward: pt:role/product-engineer
# capability: pt:capability/architecture-and-framework-selection
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; mgmt:rag/organizational-operating-model; pt:catalog/invariant/consensus-not-voting; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 16); ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 3); ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 2)
# Roles are from the Product Team, Technical Team and Management Team graphs (accepted, approval round 4a). No times are stated because none is recorded.
# That an AI agent researches and drafts and does not record a choice by itself rests on the graph's candidate mode (AI-assisted) and its reason.
# Not specified because undecided: where the decision is recorded; whether the team may build to a departure while its
#          request is with Standards.
Feature: Architecture and framework selection
  Choosing and recording the product's architectures and frameworks within the
  approved standards, and asking for an exception to a standard where the team
  needs one.

  # Product Team decisions-steward-survey.md, Product Development 16.
  Scenario: Engineers decide a choice inside the product
    Given an architecture or framework choice stays inside the product
    And it changes neither cost, vendors nor the whole product
    When the engineers agree it
    Then the choice is recorded without a team consensus

  # Product Team decisions-steward-survey.md, Product Development 16.
  Scenario: A choice that changes cost, vendors or the whole product needs team consensus
    Given an architecture choice changes the product's cost, its vendors or the whole product
    When the choice is to be recorded
    Then it is recorded only once the team has agreed it by consensus
    And the team's consensus record is linked as the business decision it implements

  # Product Team decisions-steward-survey.md, Product Development 16.
  Scenario: Hosting is chosen here and bought through Purchasing
    Given the team needs hosting or a provider for its product
    When the choice is made
    Then it is made as an architecture choice, with the team's consensus
    And the hosting or provider is then bought through Purchasing & outside services

  # Graph description; operating model ("Keep technical architecture decisions in ADRs, with links to the business decisions they implement").
  Scenario: A choice within the approved standards is recorded with the business decision it implements
    Given the team has agreed an architecture or framework for its product
    And the choice stays within the approved standards
    When the Product engineer records the choice
    Then the architecture decision is recorded with a link to the business decision it implements
    And the team builds to it

  # Product Team decisions-steward-survey.md, Product Ontology 3.
  Scenario: Architecture decision records stay in Product engineering's ADR set and link to Domain Decision Records both ways
    Given an architecture decision rests on a business rule decided in a Domain Decision Record
    When the architecture decision is recorded
    Then it is kept in Product engineering's own ADR set and not in the Model decision record
    And it links to the Domain Decision Record, and the Domain Decision Record links back

  # Technical decisions-steward-survey.md, Architecture & Standards 2.
  Scenario: Sharing architecture decision records with the Technical Team is voluntary
    Given the team has recorded architecture decisions
    When the team chooses to share them with the Technical Team
    Then they feed Decision input to standards
    And the team is not required to share them

  # Context map, design principle 3; operating model, the Technical Team section.
  Scenario: A reference architecture is advice, and only an approved standard binds
    Given the Technical Team offers a reference architecture or a framework
    And no approved standard requires it
    Then the team may choose it or choose otherwise
    And a choice that departs from it needs no exception

  # Decisions from review: "Who proposes retiring an approved standard, and who decides an exception to one?"
  Scenario: A choice that departs from an approved standard goes to Standards as a request for an exception
    Given the team finds that an approved standard does not fit its product
    And the team has agreed to ask for an exception
    When the Product engineer states the need and its reason
    Then a request for an exception is passed to Standards in the Management Team
    And the team does not decide the exception itself
    And the departure is not recorded as the product's choice while Standards has not decided

  # Fourth open register pt4-070 (with tech-architecture-standards' consent); row Product engineering | technical standards (tech3-032).
  Scenario: A request for a standard, a revision or a retirement goes to Technical standards as advice
    Given the team sees the need for a new technical standard, or for one to be revised or retired
    When the Product engineer or the Team governance liaison states the need and the team's reasons
    Then the request is passed to Technical standards in the Technical Team
    And no approval or consensus record was needed first
    And the request decides nothing and is not a request for an exception

  # Outcome of pt:journey/standards-exception (candidate).
  Scenario: Standards' decision on an exception is applied in the product
    Given Standards has decided on the team's request after the Technical Team's advice
    When the exception is granted
    Then the choice is recorded together with the exception granted
    When the exception is refused
    Then the product is built to the standard

  # Graph mode reason: "AI researches options and drafts the record."
  @proposed
  Scenario: An AI agent's draft is not the product's choice
    Given an AI agent has researched the options and drafted an architecture decision
    Then the draft is not recorded as the product's choice by the AI agent alone
