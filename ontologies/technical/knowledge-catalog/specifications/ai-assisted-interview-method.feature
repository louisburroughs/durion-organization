# id: tech:catalog/specification/ai-assisted-interview-method
# status: accepted
# version: 1.0.0
# steward: tech:role/practitioner-research-methodologist
# capability: tech:capability/ai-assisted-interview-method
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/journey-map.md (Equipping a new product ontology, stage 5),
#          ontologies/technical/domain-models/context-map.md (design principles 1 and 2; rows "practitioner research methods" and "interview & observation agents"),
#          guidelines/product-ontology/04-practitioner-research.md ("Probe past the screen" and "From evidence to approved knowledge", Established; Safeguards, Proposed),
#          mgmt:rag/organizational-operating-model
# rules: tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention;
#        tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies;
#        pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
# Not covered, because undecided: how and when consent is obtained and recorded in an interview; which US states' or
# Canadian law applies; what "attributed" evidence names; how teams and Domain agent methods learn of a changed method.
# See Open questions in capabilities/ai-assisted-interview-method.md.
Feature: AI-assisted interview method

  Scenario: A new Product Team sets up its practitioner research with the method the methodologist has set
    Given the Practitioner research methodologist has set the AI-assisted interview method
    And the practitioner research safeguards have been set
    When a newly authorized Product Team sets up its practitioner research
    Then the method is available to the team's Practitioner researcher with the practitioner research methods
    And the method states the practitioner research safeguards it carries

  Scenario: The method directs interviews past screens to the business behind the work
    Given a Product Team plans interviews of domain practitioners with the method
    When the Practitioner researcher reads the method
    Then it asks that interviews follow the knowledge needs found in the team's domain model, capabilities and specifications
    And it asks the interviewer to probe for the goal, value, decisions, inputs, outcomes, exceptions and constraints behind each task
    And it asks that what practitioners say is compared with what they are observed to do

  Scenario: Interview findings are evidence until the catalog accepts them
    Given a Product Team has held interviews with the method
    When the team records what it found
    Then the findings are recorded as evidence in the team's RAG
    And they become approved knowledge only after human stewards and practitioners validate the interpretations through the team's catalog

  @proposed
  Scenario: An interview guide drafted with AI help is not the method until the methodologist sets it
    Given an AI agent has drafted a revised interview guide
    And the Practitioner research methodologist has not set it
    When a Product Team reads the method
    Then the drafted revision is not part of it
    And the method set before still stands

  Scenario: The method runs no team's research and holds no research records
    Given a Product Team runs practitioner interviews with the method
    When the interviews end
    Then the Technical Team has approved, stopped or run nothing of the team's research
    And the team holds the research records under the practitioner research safeguards
