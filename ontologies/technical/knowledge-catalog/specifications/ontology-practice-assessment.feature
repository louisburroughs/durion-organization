# id: tech:catalog/specification/ontology-practice-assessment
# status: accepted
# version: 1.0.0
# steward: tech:role/ontology-methodologist
# capability: tech:capability/ontology-practice-assessment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode, secondary mode and mode reason; candidate),
#          ontologies/technical/domain-models/journey-map.md (Developing an ontology engineering method, stage 1;
#          Assessing the ontology practice across products; Revising the product-ontology guidelines, trigger),
#          ontologies/technical/domain-models/domain-map.md (Knowledge Engineering; purpose; Decisions from review on standards)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 to 3)
# decisions: ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 9; Experimentation & Innovation 9:
#          coverage states domain coverage and guide 6 completeness); open-register-2 CONFIRMATIONS.md (point 16)
# "Practice assessment" is a proposed name.
# Not covered, because undecided: which quality criteria apply; what a method lesson may hold; how inputs and findings cross to
# other Technical Team domains. See Open questions in capabilities/ontology-practice-assessment.md.
Feature: Ontology practice assessment

  @proposed
  Scenario: An approved assessment names the method gaps to work on
    Given an AI agent has drafted a practice assessment from the quality measurements and method lessons available to the Ontology methodologist
    When the Ontology methodologist approves the assessment, judging which gaps justify changing the methods
    Then the assessment stands as input to revising the ontology engineering methods
    And it names the method gaps the Ontology methodologist judged worth a change

  @proposed
  Scenario: A drafted assessment that is not approved starts no method change
    Given an AI agent has drafted a practice assessment
    When the Ontology methodologist declines it, or has not yet approved it
    Then the draft is not used as the assessment
    And no method revision is started from it

  Scenario: The assessment changes and requires nothing in a team's ontology
    Given an approved practice assessment finds that a method works poorly in a Product Team's ontology
    When the assessment is used to revise the methods
    Then nothing in that team's ontology is changed, approved or required by the Technical Team
    And the team stays accountable for its own ontology

  Scenario: A finding that should bind every team goes to the guidelines
    Given an approved practice assessment finds a gap that calls for a new or changed product-ontology rule
    When the Ontology methodologist decides it should become a rule
    Then it is taken to the revision of the product-ontology guidelines
    And it binds no team until the Management Team's Standards subdomain has approved it

  Scenario: A team's results are used only when the team shares them
    Given a Product Team has ontology quality results and experience with the methods
    When the team has chosen to share them on "ontology validation tooling"
    Then they may feed the practice assessment
    And the results of a team that has not chosen to share them are neither asked for nor used
