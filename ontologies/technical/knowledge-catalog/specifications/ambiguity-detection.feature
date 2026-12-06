# id: tech:catalog/specification/ambiguity-detection
# status: draft
# steward: TBD
# capability: tech:capability/ambiguity-detection
# sources: ontologies/technical/domain-models/domain-map.md (Domain agent methods; purpose rules),
#          ontologies/technical/domain-models/context-map.md (section 4, "domain agent methods"),
#          ontologies/technical/domain-models/journey-map.md (Releasing a domain agent method, stage 3),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason),
#          guidelines/product-ontology/README.md (rules 5, 6, 16 and 17), guidelines/product-ontology/02-lifecycle.md (step 6),
#          guidelines/product-ontology/07-domain-agents.md
# rules: pt:catalog/policy/domain-agents-propose-stewards-decide, pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
# Not covered, because undecided: what counts as ambiguous or conflicting; how a method version is tested for missed
# ambiguities; what happens to open questions raised under a revised method. See Open questions in
# capabilities/ambiguity-detection.md.
Feature: Ambiguity detection

  Scenario: An ambiguous or conflicting term or rule a domain agent finds is raised as an open question, not resolved
    Given a Product Team applies the approved ambiguity-detection method
    When a domain agent finds a term or rule that is ambiguous or that conflicts with another
    Then it raises the point as an open question naming the item it is about, with a few options and the one it recommends
    And it does not choose a meaning
    And the point is resolved only when a human steward decides it

  Scenario: A contradiction between agents or maps is reported as a cross-team conflict without a winner
    Given a domain agent finds that its answer contradicts another agent's, or that two maps disagree
    When it reports the contradiction under the method
    Then it reports it as a cross-team conflict for a human to resolve
    And it picks no winner
    And it says whether the answer would change a journey's stages, a capability's owner, a specification's outcome, or none of these

  Scenario: Only an ambiguity that changes the model goes to the steward now
    Given a domain agent has raised an open question under the method
    When its answer would change neither a journey's stages, nor a capability's owner, nor a specification's outcome
    Then it is parked in the owning domain map's open questions with the entries it touches
    And it is not put to the steward now

  Scenario: A version of the method does not reach Product Teams until the Agent methods engineer approves it
    Given a version of the ambiguity-detection method has been drafted with AI
    When the Agent methods engineer has not approved it, or has declined it
    Then it is not available to Product Teams
    And a version approved earlier is unchanged

  Scenario: The approved method binds no team and resolves no ambiguity for it
    Given the Agent methods engineer has approved a version of the method
    When it is made available to Product Teams
    Then each team applies it by its own choice
    And the Technical Team runs no domain agent for a team and resolves no ambiguity in any team's ontology
