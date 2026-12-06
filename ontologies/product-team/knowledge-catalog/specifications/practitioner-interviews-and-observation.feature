# id: pt:catalog/specification/practitioner-interviews-and-observation
# status: draft
# steward: TBD
# capability: pt:capability/practitioner-interviews-and-observation
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode reason, relations);
#          ontologies/product-team/domain-models/journey-map.md (Running a round of practitioner research;
#          Building the ontology of an existing product, stage 14); guidelines/product-ontology/04-practitioner-research.md
# rules: pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog,
#        tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention
# Not covered, because undecided: how consent is obtained and recorded; how practitioners are recruited;
# which US state or Canadian law applies; too few participants or a withdrawal; what attributed evidence names.
# See Open questions in capabilities/practitioner-interviews-and-observation.md.
Feature: Practitioner interviews and observation

  Scenario: Interviews and observation answer a research question with findings held as evidence
    Given the Domain modeler has framed a research question from an open modeling choice
    And the safeguards applied to the research have been recorded
    When the Practitioner researcher interviews and observes practitioners, with AI help
    Then the findings on the goal, value, decisions, inputs, outcomes, exceptions and constraints behind the work are recorded as evidence with provenance
    And no finding is treated as a rule of the product

  Scenario: A difference between what practitioners say and what they do is investigated
    Given practitioners describe one way of doing the work
    And they are observed doing it another way
    When the findings are recorded
    Then the difference is recorded as a finding to investigate
    And the product's current software is not taken to define how the work should be done

  Scenario: Interpretations are not approved knowledge until stewards and practitioners validate them
    Given candidate concepts and rules have been drawn from the findings
    When stewards and practitioners have not validated them
    Then they go forward as evidence only
    And none of them is approved knowledge in the catalog

  Scenario: A person leads the research relationship
    Given interviews or observation of practitioners are to be held
    When the sessions are run
    Then the Practitioner researcher leads the relationship with the practitioners
    And AI helps to run, transcribe and analyse the sessions without leading them alone

  Scenario: Findings leave the research without practitioners' personal details
    Given findings are recorded from the research records
    When the findings are passed on as evidence
    Then they carry no practitioner's personal details
    And the research records stay in Knowledge acquisition & practitioner research
