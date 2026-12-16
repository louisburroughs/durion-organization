# id: pt:catalog/specification/evidence-handoff
# status: accepted
# version: 1.0.0
# steward: pt:role/practitioner-researcher
# capability: pt:capability/evidence-handoff
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode reason, contributing role);
#          ontologies/product-team/domain-models/context-map.md (row "evidence");
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product,
#          stage 14; Running a round of practitioner research, stage 6); Product Team glossary ("Research records");
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 2 and 4)
# rules: pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
# Decided 7 December 2026: evidence is handed over before agreement, as evidence (Product Ontology 2); practitioner
# evidence is attributed to a pseudonymous research record in the RAG, and names stay in the restricted research store
# (Product Ontology 4).
# Decided 9 December 2026: evidence whose source is later withdrawn stays as handed over (open register pt-006).
# Not covered, because undecided: what follows when the review afterwards
# finds a package incomplete. See Open questions in
# capabilities/evidence-handoff.md.
Feature: Evidence handoff

  Scenario: Gathered evidence is handed to the catalog with its provenance
    Given evidence has been gathered for a rule found without support
    And where each piece of it came from is known
    When the evidence is prepared for the catalog
    Then it is handed to Catalog stewardship & change control with the provenance of each piece

  @proposed
  Scenario: Evidence whose provenance is not known is not handed over
    Given a piece of evidence has been gathered
    And where it came from is not known
    When the evidence is prepared for the catalog
    Then that piece is not handed over
    And the Practitioner researcher is told what provenance is missing

  Scenario: Handing evidence over approves no meaning
    Given evidence has been handed to Catalog stewardship & change control
    When a member or a domain agent draws on it
    Then it is treated as evidence only
    And it becomes approved knowledge only if the catalog approves the meaning it supports

  Scenario: What is handed over is the evidence, not the research records
    Given evidence has been drawn from practitioner research
    When the evidence is handed over
    Then the research records it was drawn from stay in Knowledge acquisition & practitioner research

  @proposed
  Scenario: Each handoff is reviewed by the Catalog steward after it is made
    Given evidence has been handed over without waiting on a person
    When the Catalog steward reviews the handoff
    Then the review is recorded with the handoff
    And the review does not approve the meaning the evidence supports

  Scenario: Evidence is handed over before the team has agreed the model
    Given evidence has been gathered while the product's ontology is being built
    And the team has not yet agreed the model or approved first meaning
    When the evidence is prepared for the catalog
    Then it is handed over as evidence
    And it is not treated as approved meaning

  # Basis: open register pt-006 (FINAL-SET.md)
  Scenario: Evidence handed over stays as it was when its source is withdrawn
    Given evidence has been handed over with its provenance
    And the source it rests on is later withdrawn
    When the withdrawal is recorded
    Then the evidence already handed over is not changed
    And the withdrawal is noted in Catalog version history as a note on the provenance
    And any accepted catalog entry that cites the evidence goes to Rule correctness review

  Scenario: Practitioner evidence is attributed to a pseudonymous research record
    Given evidence has been drawn from a practitioner interview or observation
    When the evidence is handed over with its provenance
    Then its provenance names a pseudonymous research record in the RAG
    And it does not name the practitioner
    And the practitioner's name stays in the restricted research store
