# id: tech:catalog/specification/ambiguity-criteria-writing
# status: accepted
# version: 1.0.0
# steward: tech:role/ontology-methodologist
# capability: tech:capability/ambiguity-criteria-writing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-040, tech-041, tech-071),
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 10),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-84), ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-26)
# rules: pt:catalog/policy/domain-agents-propose-stewards-decide;
#        tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 to 3)
# The mode is a proposal of 9 December 2026 (FINAL-SET.md tech-040); the capability and its roles were accepted in approval rounds 3 and 4a.
# Not covered, because undecided: kinds of ambiguity beyond the six set by P-84, and whether "two maps that disagree" is one; re-checking of questions after a revision.
# See Open questions in capabilities/ambiguity-criteria-writing.md.
Feature: Ambiguity criteria writing

  Scenario: Approved criteria are available to the ambiguity-detection method
    Given an AI agent has drafted criteria for ambiguous or conflicting terms and rules from the ontology engineering methods
    When the Ontology methodologist approves the criteria
    Then the criteria are available to Domain agent methods
    And the ambiguity-detection method can be tested against them

  @proposed
  Scenario: Drafted or declined criteria are not used
    Given an AI agent has drafted criteria
    When the Ontology methodologist declines them, or has not yet approved them
    Then the criteria are not used by the ambiguity-detection method
    And any earlier approved criteria stand

  Scenario: No method version is approved without criteria
    Given no approved ambiguity criteria exist
    When a version of the ambiguity-detection method is to be approved
    Then it is not approved
    And the Ontology methodologist writes the criteria first

  Scenario: The criteria decide no meaning
    Given approved criteria name a kind of ambiguity
    When a domain agent finds a term with two meanings
    Then the agent raises it as an open question
    And no meaning is picked by the criteria

  Scenario: The missed-ambiguity test is not extended to the other methods
    Given approved ambiguity criteria exist
    When another domain agent method such as rule proposal or agent-led domain research is released
    Then no missed-ambiguity test is run for it from these criteria
    And it is tried by the existing pilot and sandbox trial
