# id: tech:catalog/specification/ambiguity-detection
# status: accepted
# version: 1.0.0
# steward: tech:role/agent-methods-engineer
# capability: tech:capability/ambiguity-detection
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Domain agent methods; purpose rules),
#          ontologies/technical/domain-models/context-map.md (section 4, "domain agent methods"),
#          ontologies/technical/domain-models/journey-map.md (Releasing a domain agent method, stage 3),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason),
#          guidelines/product-ontology/README.md (rules 5, 6, 16 and 17), guidelines/product-ontology/02-lifecycle.md (step 6),
#          guidelines/product-ontology/07-domain-agents.md,
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 10),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-040, tech-041, tech-071),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-84, tech3-067),
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-26, tech4-078)
# rules: pt:catalog/policy/domain-agents-propose-stewards-decide, pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
# The kinds of ambiguity and the pass mark of the missed-ambiguity test follow P-84 (The Board, 10 December 2026;
# draft); the three kinds that must always be found follow P-26 (The Board, 11 December 2026; draft).
# Not covered, because undecided: what happens to open questions raised under a revised method. See Open questions in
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

  Scenario: No method version is designed before the Ontology methodologist has written the ambiguity criteria
    Given the Ontology methodologist has not written the criteria for ambiguous or conflicting terms and rules
    When a version of the ambiguity-detection method is to be designed
    Then no version is designed
    And the criteria are asked for first

  Scenario: A method version is approved only after it passes a trial and a missed-ambiguity test
    Given a version of the ambiguity-detection method has been designed against the Ontology methodologist's criteria
    And it has not passed both a trial and a missed-ambiguity test in Domain agent methods
    When the Agent methods engineer is asked to approve it
    Then it is not approved
    And it is not available to Product Teams

  Scenario: A domain agent flags the six kinds of ambiguity
    Given a Product Team applies the approved ambiguity-detection method
    When a domain agent finds a term with two meanings, an undefined term, a rule without an actor, a condition or a limit, a contradiction, a "where" written as a "who", or a rule with no named jurisdiction
    Then it flags the point as an ambiguity and raises it as an open question

  Scenario: The missed-ambiguity test is run on seeded passages
    Given a version of the ambiguity-detection method has passed its trial
    When it is run on passages seeded with known cases of the six kinds of ambiguity
    Then it passes only if it finds every seeded case of three of the kinds and at least 80% of the other seeded cases
    And a version that does not pass is not approved

  Scenario: Every seeded contradiction, actorless rule and unnamed jurisdiction must be found
    Given a version of the ambiguity-detection method is run on seeded passages
    And it finds at least 80% of the seeded cases of the other three kinds
    When it misses one seeded case of a contradiction, of a rule without an actor, condition or limit, or of a rule with no named jurisdiction
    Then it does not pass the missed-ambiguity test
    And it is not approved

  Scenario: The missed-ambiguity test applies to this method only
    Given a version of the agent-led domain research, the rule proposal or the agent-conducted interview method is to be approved
    When the Agent methods engineer is asked to approve it
    Then it needs its trial in a tools-development sandbox or its pilot
    And no missed-ambiguity test is asked for
