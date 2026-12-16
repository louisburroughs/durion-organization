# id: pt:catalog/specification/ontology-grounded-answering
# status: accepted
# version: 1.0.0
# steward: pt:role/support-specialist
# capability: pt:capability/ontology-grounded-answering
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 3 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason, role edges,
#          relation to Catalog stewardship & change control),
#          ontologies/product-team/domain-models/context-map.md (row "grounded answers"; Published language),
#          ontologies/product-team/domain-models/journey-map.md (Correcting a wrong catalog entry, stage 7;
#          Resolving a customer support request, stages 2 and 4),
#          pt:catalog/contract/catalog-stewardship-change-control-to-customer-support-grounded-answers,
#          pt:catalog/contract/catalog-error-correction (guarantees 1 and 3)
# rules: pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog,
#        pt:catalog/policy/catalog-updated-before-behavior-changes (statement 1)
# Not covered, because undecided: whether and how customers given a wrong answer are told; which customers
# received an answer resting on a given entry; what crosses with a correction notice; which role samples
# answers and how often; the route back to the catalog for a suspected wrong meaning; whether an answer
# record may name a person. See Open questions in capabilities/ontology-grounded-answering.md.
Feature: Ontology-grounded answering
  Interpreting customer questions and composing answers from the product's approved catalog.

  @proposed
  Scenario: A customer's question is answered from the published language
    Given a customer support request asks what the product does
    And the published language holds the approved entries that answer it
    When the question is interpreted and an answer is composed
    Then the answer states as what the product does only meaning from the published language
    And it records which approved entries, and which versions, it rests on

  @proposed
  Scenario: A question the published language does not answer is not answered as a rule of the product
    Given a customer support request asks something the published language does not state
    When an answer is composed
    Then evidence, a proposal or a draft entry is not given to the customer as a rule of the product
    And the question is left to the Support specialist, marked as not answered from the approved catalog
    And the meaning of no catalog entry is changed

  @proposed
  Scenario: Answers are given without waiting for a person and sampled afterwards
    Given an answer has been composed from the published language
    When it is given to the customer
    Then no person approves it first
    And it is open to sampling afterwards

  Scenario: After an approved correction, reusable answers follow the corrected entry
    Given the Catalog steward has approved a correction of an approved entry
    And Customer support has been told what was wrong in it and since when
    When the reusable answers that rest on the corrected entry are found
    Then each is recomposed from the corrected version or withdrawn
    And no reusable answer rests on the superseded version any longer

  Scenario: A correction not yet approved changes no answer
    Given a correction of an approved entry has been drafted and not approved
    When answers that rest on the entry are composed
    Then they rest on the approved version of the entry
    And the drafted correction is not used in any answer
