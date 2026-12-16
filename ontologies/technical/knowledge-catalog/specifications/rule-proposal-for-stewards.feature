# id: tech:catalog/specification/rule-proposal-for-stewards
# status: accepted
# version: 1.0.0
# steward: tech:role/agent-methods-engineer
# capability: tech:capability/rule-proposal-for-stewards
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Domain agent methods; purpose rules; Decisions from review,
#          "Reverse engineer existing product"), ontologies/technical/domain-models/context-map.md (section 4,
#          "domain agent methods"), ontologies/product-team/domain-models/journey-map.md (Building the ontology of an
#          existing product, stages 13 and 14), ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason),
#          guidelines/product-ontology/README.md (rules 5 and 6), guidelines/product-ontology/03-knowledge-authority.md,
#          guidelines/product-ontology/07-domain-agents.md
# rules: pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
# Second confirmation cycle (10 December 2026, Q-120): last scenario added (no approval before the sandbox trial).
# Not covered, because undecided: whether a proposal
# carries the decision behind the rule into Model decision record; what happens to proposals drafted under a revised
# method. See Open questions in capabilities/rule-proposal-for-stewards.md.
Feature: Rule proposal for stewards

  Scenario: A candidate rule a domain agent drafts is a labelled proposal with its kind and its basis
    Given a Product Team applies the approved rule-proposal method
    When a domain agent drafts a candidate rule
    Then the rule is labelled as a proposal and kept apart from facts and cited evidence
    And it is classified as an external constraint, a domain invariant, an application policy or a configurable policy
    And it states what it builds on and what must be decided to adopt it

  Scenario: An external constraint or invariant with no cited source stays an open question
    Given a domain agent drafts a candidate rule as an external constraint or a domain invariant
    And no source the team holds supports it
    When the proposal is put to the team's stewards
    Then it is not put forward as an external constraint or an invariant
    And it is raised as an open question for evidence to be gathered

  Scenario: A rule found in an existing product stays a proposal until a human steward decides it
    Given a rule has been drawn from an existing product's code, decision records, stories or business-rule documents
    When a domain agent puts it to the team's stewards under the method
    Then it is a proposal, not a rule of the product
    And it enters the team's catalog only when a human steward approves its meaning
    And no rule enters a catalog because an agent proposed it

  Scenario: A version of the method does not reach Product Teams until the Agent methods engineer approves it
    Given a version of the rule-proposal method has been drafted with AI
    When the Agent methods engineer has not approved it, or has declined it
    Then it is not available to Product Teams
    And a version approved earlier is unchanged

  Scenario: The approved method binds no team and decides no meaning
    Given the Agent methods engineer has approved a version of the method
    When it is made available to Product Teams
    Then each team applies it by its own choice
    And the Technical Team runs no domain agent for a team and approves no rule in any team's catalog

  Scenario: A version is not approved before its trial has run
    Given a version of the rule-proposal method has been drafted
    And its trial in a tools-development sandbox has not run
    When it is put to the Agent methods engineer for approval
    Then it is not approved
    And a version approved earlier is unchanged
