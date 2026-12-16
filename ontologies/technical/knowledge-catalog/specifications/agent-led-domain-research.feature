# id: tech:catalog/specification/agent-led-domain-research
# status: accepted
# version: 1.0.0
# steward: tech:role/agent-methods-engineer
# capability: tech:capability/agent-led-domain-research
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Domain agent methods; purpose rules),
#          ontologies/technical/domain-models/context-map.md (rows "knowledge-engineering method", "domain agent methods"),
#          ontologies/technical/domain-models/journey-map.md (Developing an ontology engineering method, stage 4),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason),
#          guidelines/product-ontology/README.md (rules 2, 5, 6, 18), guidelines/product-ontology/02-lifecycle.md (step 4),
#          guidelines/product-ontology/03-knowledge-authority.md, guidelines/product-ontology/07-domain-agents.md (Research, Jurisdiction),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 11; AI & Agent Engineering 10)
# rules: pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog,
#        tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
# Second confirmation cycle (10 December 2026, Q-120; open-register tech-041): last scenario added (no approval
# before the sandbox trial; no separate test is invented).
# Not covered, because undecided: what a revision of an ontology engineering method obliges the research method to
# change; on whose domains a version is tried; whether it covers practitioner evidence.
# See Open questions in capabilities/agent-led-domain-research.md.
Feature: Agent-led domain research

  Scenario: Evidence a domain agent gathers is cited and kept as evidence, not policy
    Given a Product Team applies the approved research method
    When a domain agent gathers an external fact about the team's domain
    Then the fact is cited with its source
    And a useful document becomes a RAG candidate with its provenance and licence
    And the finding is evidence that becomes knowledge only when a human steward approves it into the catalog

  Scenario: A domain agent researches only from the sources allowed for its domain
    Given a Product Team keeps an allow-list of sources for each of its domain agents
    When a domain agent needs a source that is not on its list
    Then the source is not used

  Scenario: A point that binds the product is sourced from a regulator, the law or a standards body and names its jurisdiction
    Given a domain agent researches a point that would bind the product
    When it cites what it found
    Then it prefers a regulator, the law itself or a standards body over a practitioner site
    And it names the jurisdiction, the US first and then where Canada differs
    And it does not present one country's rule as universal

  Scenario: A version of the research method does not reach Product Teams until the Agent methods engineer approves it
    Given a version of the research method has been drafted with AI
    When the Agent methods engineer has not approved it, or has declined it
    Then it is not available to Product Teams
    And a version approved earlier is unchanged

  Scenario: The approved research method binds no team and researches no team's domain for it
    Given the Agent methods engineer has approved a version of the research method
    When it is made available to Product Teams
    Then each team applies it by its own choice
    And the Technical Team runs no domain agent for a team and puts nothing into any team's RAG or catalog

  Scenario: A version of the research method is not approved before its trial has run
    Given a version of the research method has been drafted
    And its trial in a tools-development sandbox has not run
    When it is put to the Agent methods engineer for approval
    Then it is not approved
    And a version approved earlier is unchanged
