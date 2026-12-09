# id: tech:catalog/specification/ambiguity-criteria-writing
# status: draft
# steward: TBD
# capability: tech:capability/ambiguity-criteria-writing
# sources: ontologies/technical/domain-models/domain-map.md (Ontology engineering methods; Domain agent methods),
#          ontologies/technical/domain-models/journey-map.md (Releasing a domain agent method),
#          guidelines/product-ontology/07-domain-agents.md,
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-040)
# rules: pt:catalog/policy/domain-agents-propose-stewards-decide
# Proposed capability; role and mode are Proposals. Not covered, because undecided: the content of the criteria
# (policy content, tech-093).
Feature: Ambiguity criteria writing

  Scenario: Criteria are written before a method version is designed
    Given the knowledge-engineering method is available from Ontology engineering methods
    When criteria for ambiguous or conflicting terms and rules are drafted with AI
    Then they go to the Ontology methodologist for approval
    And no version of the ambiguity-detection method is designed on them until they are approved

  Scenario: Draft criteria are not available until approved
    Given criteria have been drafted
    When the Ontology methodologist has not approved them, or has declined them
    Then they are not available to Domain agent methods
    And criteria approved earlier are unchanged

  Scenario: Criteria decide no meaning
    Given the criteria are approved
    When a domain agent applies them under the ambiguity-detection method
    Then the agent raises what it finds as an open question
    And a human steward decides the meaning

  Scenario: The knowledge-engineering method is not available
    Given the knowledge-engineering method is not available
    When criteria are to be drafted
    Then nothing is drafted
    And Ontology engineering methods is asked for the method first
