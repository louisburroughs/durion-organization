# id: pt:catalog/specification/actor-role-and-journey-modeling
# status: accepted
# version: 1.0.0
# steward: pt:role/domain-modeler
# capability: pt:capability/actor-role-and-journey-modeling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason; roles; relations to
#          Product design & UX, Customer feedback & discovery and Contracts & MCP tool catalog;
#          pt:journey/existing-product-ontology-build stages 11, 12, 15 and 16); guidelines/product-ontology/README.md
#          (rules 2, 5 and 9); guidelines/product-ontology/08-how-to-build.md (step 13);
#          guidelines/product-ontology/09-capabilities-and-roles.md (Roles; Journeys);
#          guidelines/product-ontology/04-practitioner-research.md (Safeguards)
# The mode (AI-led, human-approved) is a candidate.
# Not specified because undecided: which role holder confirms the draft; how personas and observed journeys reach
#          Domain modeling & context mapping.
# See Open questions in capabilities/actor-role-and-journey-modeling.md.
Feature: Actor, role and journey modeling
  Describing the product's actors and personas, the roles in its domain and the journeys through it, keeping personas,
  roles and access roles apart, and using the journeys to find missing capabilities.

  # Basis: graph mode reason; guide 8, step 13; pt:journey/existing-product-ontology-build stages 11, 15 and 16
  Scenario: Confirmed actors, roles and journeys are ready for the team's agreement
    Given a model of the product's domain exists
    And actors, personas, roles and journeys of the product's domain have been drafted from the model and the practitioner evidence
    When the Domain modeler confirms that they match the real domain
    Then they are the confirmed description of the product's actors, roles and journeys
    And the description is available for the team's agreement of the model and for meaning approval
    And no meaning is approved by the confirmation

  # Basis: graph mode reason; guidelines, rule 5 (Established)
  Scenario: A drafted description is not relied on until it is confirmed
    Given actors, roles and journeys have been drafted
    And the Domain modeler has not confirmed them
    Then they are a draft
    And a draft the Domain modeler declines does not stand

  # Basis: graph description ("keeping personas, roles and access roles apart"); guide 9, Roles; guidelines rule 9 (Established)
  Scenario: Personas and roles grant no access
    Given a persona or a role of the product's domain has been described
    When it is to be used to say what someone may do in the product
    Then it grants nothing
    And what a job may do is left to the access roles in Contracts & MCP tool catalog

  # Basis: graph description ("use the journeys to find missing capabilities"); guide 8, step 13 point 5; guide 9, Journeys
  Scenario: A journey stage with no fitting capability is marked as a gap
    Given a journey of the product's domain has been drafted
    When a stage has no fitting capability, or a question about it is still open
    Then the stage is marked with a gap
    And the open question is not answered by adding a role or a capability to the stage
    And the missing capability is available to Capability and specification writing

  # Basis: guide 9 ("A kind of person the product serves"); guide 4, Safeguards
  Scenario: A persona describes a kind of person, never a real one
    Given practitioner evidence about how people in the domain work
    When a persona is drafted from it
    Then the persona describes a kind of person the product serves
    And it carries no personal details of anyone interviewed or observed
