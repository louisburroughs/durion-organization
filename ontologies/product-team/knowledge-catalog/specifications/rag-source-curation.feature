# id: pt:catalog/specification/rag-source-curation
# status: accepted
# version: 1.0.0
# steward: pt:role/practitioner-researcher
# capability: pt:capability/rag-source-curation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason);
#          ontologies/product-team/domain-models/journey-map.md (Bringing a reference source into the RAG and
#          keeping it current); ontologies/technical/domain-models/journey-map.md (Turning agent methods into
#          reusable tooling, stage 6)
# rules: pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog,
#        pt:catalog/policy/reference-material-rights-not-assumed
# Not covered, because undecided: who clears a licence for non-software reference material; how often a source
# is reviewed; what curation does when a team
# adopts agent tooling. Decided 9 December 2026 (open register pt-006): entries resting on a withdrawn source. See Open questions in capabilities/rag-source-curation.md.
Feature: RAG source curation

  @proposed
  Scenario: A source is held as evidence only once a person confirms its licence and accepts it
    Given a reference source has been found and summarised, with where it comes from
    When the Practitioner researcher confirms its licence and accepts it as evidence
    Then the source is recorded in the RAG manifest with its provenance and its licence
    And it is held in the product's RAG as evidence

  Scenario: A source whose right to be held is not established is not held
    Given a reference source has been found
    And no licence for it has been confirmed
    When it is considered for the RAG
    Then it is not held in the product's RAG

  Scenario: A source in the RAG is evidence, not a rule
    Given a source is held in the product's RAG
    When a member or a domain agent draws on it
    Then it is used as evidence only
    And it is not treated as a rule of the product until the catalog approves the meaning

  @proposed
  Scenario: Each review of a source's currency is recorded
    Given a source is held in the product's RAG
    When the Practitioner researcher reviews whether it is current
    Then the date of the review is recorded with the source

  Scenario: A superseded or unlicensed source is withdrawn
    Given a source is held in the product's RAG
    And it has been superseded or is no longer licensed
    When the Practitioner researcher approves its withdrawal
    Then the source is removed from the product's RAG

  # Basis: open register pt-006 (FINAL-SET.md)
  Scenario: A withdrawal leaves handed-over evidence as it was
    Given evidence has been handed over from a source held in the product's RAG
    When the source is withdrawn
    Then the evidence already handed over is not changed
    And the withdrawal is noted in Catalog version history as "source withdrawn on" the date
    And the Catalog steward is told
