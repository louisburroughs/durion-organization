# id: pt:catalog/specification/domain-agent-scoping
# status: accepted
# version: 1.0.0
# steward: pt:role/domain-modeler
# capability: pt:capability/domain-agent-scoping
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode reason, contributing roles);
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product,
#          stage 21); guidelines/product-ontology/07-domain-agents.md and 08-how-to-build.md, step 9 (Proposed);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 9)
# rules: pt:catalog/policy/domain-agents-propose-stewards-decide, pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
# Decided 7 December 2026 (Product Ontology 9): the approved AI agent standards cover the product's production agent;
# the agents that draft the ontology follow guide 7.
# Not covered, because undecided: whether an agent may conduct practitioner interviews; who the steward is per
# domain. See Open questions in capabilities/domain-agent-scoping.md.
Feature: Domain agent scoping

  Scenario: Each domain of the domain map has one domain agent scoped to its subdomains
    Given the product's domain map has been agreed
    When the domain agents are scoped
    Then each domain has one domain agent
    And each agent's scope is that domain's subdomains, as the domain map states them

  Scenario: Each agent's contract states how it works with the steward
    Given a domain agent has been scoped
    When its contract is written
    Then the contract states its inputs, the drafts it produces and what it reads as rules
    And it states how the agent asks the steward and when it escalates

  Scenario: An agent's contract stands only once the Domain modeler approves it
    Given an agent's contract has been drafted
    When the Domain modeler has not approved it and its escalation limits
    Then the contract does not stand
    And the agent is not set to work under it

  Scenario: No agent's contract lets the agent decide meaning
    Given an agent's contract is drafted
    When it would let the agent approve its own drafts or the product's meaning
    Then the contract is not approved
    And the agent's drafts go to the steward for choices and approval

  Scenario: An agent whose domain changed is rescoped from the new domain map
    Given a domain agent works to a scope taken from the domain map
    When the domain map changes that domain's subdomains
    Then the agent's scope is drafted again from the new domain map
    And the new scope stands only once the Domain modeler approves it

  Scenario: Drafting agents are scoped to guide 7, not to the production agent standards
    Given an agent's contract is drafted for an agent that drafts the ontology
    When the rules it must follow are stated
    Then the contract follows guide 7 of the product ontology guidelines
    And the approved AI agent standards are not applied to it, as they cover the product's production agent
