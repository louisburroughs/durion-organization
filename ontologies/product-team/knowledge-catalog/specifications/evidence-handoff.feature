# id: pt:catalog/specification/evidence-handoff
# status: draft
# steward: TBD
# capability: pt:capability/evidence-handoff
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode reason, contributing role);
#          ontologies/product-team/domain-models/context-map.md (row "evidence");
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product,
#          stage 14; Running a round of practitioner research, stage 6); Product Team glossary ("Research records")
# rules: pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
# Not covered, because undecided: whether provenance may name a practitioner; evidence whose source is later
# withdrawn; what follows when the review afterwards finds a package incomplete. See Open questions in
# capabilities/evidence-handoff.md.
Feature: Evidence handoff

  Scenario: Gathered evidence is handed to the catalog with its provenance
    Given evidence has been gathered for a rule found without support
    And where each piece of it came from is known
    When the evidence is prepared for the catalog
    Then it is handed to Catalog stewardship & change control with the provenance of each piece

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

  Scenario: Each handoff is reviewed by the Catalog steward after it is made
    Given evidence has been handed over without waiting on a person
    When the Catalog steward reviews the handoff
    Then the review is recorded with the handoff
    And the review does not approve the meaning the evidence supports
