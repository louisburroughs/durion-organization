# id: tech:catalog/specification/practitioner-observation-method
# status: accepted
# version: 1.0.0
# steward: tech:role/practitioner-research-methodologist
# capability: tech:capability/practitioner-observation-method
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/product-team/domain-models/journey-map.md (Running a round of practitioner research, stage 2),
#          ontologies/technical/domain-models/journey-map.md (Releasing a practitioner research method),
#          ontologies/technical/domain-models/context-map.md (design principles 1 and 2; row "practitioner research methods"),
#          guidelines/product-ontology/04-practitioner-research.md ("Probe past the screen" and "From evidence to approved knowledge", Established; Safeguards, Proposed)
# rules: tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention (points 1 to 5, Proposed);
#        tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 to 3);
#        pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
# decisions: ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 8)
# Not covered, because undecided: how consent to be observed is obtained and recorded; what attributed evidence
# names; how teams learn of a new version; which
# jurisdictions apply; when observation fits better than an interview. See Open questions in
# capabilities/practitioner-observation-method.md.
Feature: Practitioner observation method

  Scenario: An approved observation method is there for a team choosing how to answer its research question
    Given the Practitioner research methodologist has approved a version of the observation method
    And the practitioner research safeguards it carries have been set
    And a Product Team has framed a research question from an open modeling choice
    When the team's Practitioner researcher chooses a research method
    Then the approved version is available with the safeguards it carries
    And whether to use it is the team's choice

  @proposed
  Scenario: A version drafted with AI help is not the method until the methodologist approves it
    Given an AI agent has drafted a revision of the observation method
    And the Practitioner research methodologist has not approved it
    When a Product Team reads the observation method
    Then the drafted revision is not offered as the method
    And the version approved before still stands

  Scenario: The method has observed work compared with what practitioners say
    Given a Product Team observes practitioners under the method
    When what practitioners say about a task differs from what they are observed doing
    Then the method has the difference recorded for investigation
    And current software is not taken to define the future process
    And the observation is taken past screens and clicks to the goal, decisions, inputs, outcomes, exceptions and constraints

  Scenario: Observations become evidence, not rules, and carry no personal details into the ontology
    Given a Product Team has observed practitioners under the method
    When its observations are turned into evidence for the domain model
    Then each finding is recorded as evidence with its provenance
    And no finding is treated as a rule until stewards and practitioners have validated the interpretation and the catalog has approved it
    And the method asks that no practitioner's personal details go into the knowledge catalog or the knowledge graph

  Scenario: The method runs no team's research and holds no research records
    Given a Product Team runs observation of practitioners under the method
    When the research ends
    Then the Technical Team has observed no practitioner and approved or stopped nothing of the team's research
    And the team holds its observation records
