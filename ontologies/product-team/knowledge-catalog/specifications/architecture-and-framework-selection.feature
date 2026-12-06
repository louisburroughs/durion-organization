# id: pt:catalog/specification/architecture-and-framework-selection
# status: draft
# steward: TBD
# capability: pt:capability/architecture-and-framework-selection
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; mgmt:rag/organizational-operating-model; pt:catalog/invariant/consensus-not-voting
# Roles are candidates from the Product Team, Technical Team and Management Team graphs. No times are stated because none is recorded.
# That an AI agent researches and drafts and does not record a choice by itself rests on the graph's candidate mode (AI-assisted) and its reason.
# Not specified because undecided: which choices need the whole team's consensus and which the engineers make; where the
#          decision is recorded; whether the team may build to a departure while its request is with Standards; whether
#          the choice of hosting and providers is made here.
Feature: Architecture and framework selection
  Choosing and recording the product's architectures and frameworks within the
  approved standards, and asking for an exception to a standard where the team
  needs one.

  # Graph description; operating model ("Keep technical architecture decisions in ADRs, with links to the business decisions they implement").
  Scenario: A choice within the approved standards is recorded with the business decision it implements
    Given the team has agreed an architecture or framework for its product
    And the choice stays within the approved standards
    When the Product engineer records the choice
    Then the architecture decision is recorded with a link to the business decision it implements
    And the team builds to it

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

  # Outcome of pt:journey/standards-exception (candidate).
  Scenario: Standards' decision on an exception is applied in the product
    Given Standards has decided on the team's request after the Technical Team's advice
    When the exception is granted
    Then the choice is recorded together with the exception granted
    When the exception is refused
    Then the product is built to the standard

  # Graph mode reason: "AI researches options and drafts the record."
  Scenario: An AI agent's draft is not the product's choice
    Given an AI agent has researched the options and drafted an architecture decision
    Then the draft is not recorded as the product's choice by the AI agent alone
