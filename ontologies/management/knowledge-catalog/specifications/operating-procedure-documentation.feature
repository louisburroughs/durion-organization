# id: mgmt:catalog/specification/operating-procedure-documentation
# status: accepted
# version: 1.0.0
# steward: mgmt:role/governance-rules-steward
# capability: mgmt:capability/operating-procedure-documentation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (description and mode reason; candidate),
#          ontologies/management/domain-models/journey-map.md (Revising an operating rule),
#          mgmt:rag/organizational-operating-model (Management ontology and corporate constitution),
#          CLAUDE.md (How knowledge moves through the layers; Working agreements),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 3)
# Not covered, because undecided: who the named owner of a rule is; whether the owner's approval of the
# wording is a step beyond the Management Team's agreement; a decided rule that contradicts an existing entry.
# See Open questions in capabilities/operating-procedure-documentation.md.
Feature: Operating procedure documentation

  Scenario: An agreed rule comes into force when it is published
    Given the capability that sets an operating rule has drafted a change to it
    And the Management Team has agreed the change
    When the change is published in the organization ontology's knowledge catalog
    Then the changed rule is in force from its publication
    And it was not in force before

  Scenario: A change need is passed to the capability that sets the rule
    Given a need to change an operating rule is raised here
    When it is taken in
    Then it is passed to the capability that sets the rule, which drafts the change
    And nothing is drafted or published here on the need alone

  @proposed
  Scenario: A decided rule is documented with a named owner and published
    Given an operating rule has been decided
    And the rule has a named owner
    And the text of the rule has been written from the recorded decision
    When the named owner approves the text
    Then the rule is in the organization ontology's knowledge catalog with its named owner
    And the rule is published

  @proposed
  Scenario: Text the named owner has not approved is not authoritative
    Given the text of an operating rule has been written
    And the named owner has not approved the text
    When someone reads the knowledge catalog for the rule
    Then the written text is not given as the rule

  Scenario: A rule nobody has decided is not documented as a rule
    Given a draft of an operating rule exists
    And no decision on the rule is recorded
    When the draft is put forward for documentation
    Then the draft is not published as an operating rule

  Scenario: No personal data is documented
    Given the text of an operating rule or procedure is being written
    When the text would name a person or hold a fact about a person
    Then that fact is left out of the knowledge catalog
    And the rule is described by kinds of fact only
