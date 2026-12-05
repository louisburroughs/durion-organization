# id: mgmt:catalog/specification/tmlu-procedure-stewardship
# status: draft
# steward: TBD
# capability: mgmt:capability/tmlu-procedure-stewardship
# sources: ontologies/management/domain-models/domain-map.md (Governance; Decisions from review, "Who owns the TMLU procedures?"),
#          ontologies/management/domain-models/context-map.md (sections 1 and 3),
#          ontologies/technical/domain-models/journey-map.md (tech:journey/first-tmlu-agreement, stage 4),
#          ontologies/management/knowledge-graph/graph.yaml (candidate)
# rules: mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance,
#        pt:catalog/policy/team-keeps-its-own-tmlu-records
# Not covered, because undecided: the content of the procedures; who decides a change; when and how custody
# of an original passes to Governance; a case that does not lead to termination; a Management Team member's
# TMLU; retention of an original. See Open questions in capabilities/tmlu-procedure-stewardship.md.
Feature: TMLU procedure stewardship

  Scenario: Business Support's TMLU facilitation receives the TMLU procedures in force
    Given TMLU procedures are in force
    When Business Support's TMLU facilitation asks for the TMLU procedures
    Then it receives the TMLU procedures in force

  Scenario: A drafted change to the TMLU procedures is not in force until it is approved
    Given a change to the TMLU procedures has been drafted
    And the Governance rules steward has not approved it
    When the TMLU procedures are asked for
    Then the TMLU procedures in force are given, without the drafted change

  Scenario: A newly agreed TMLU stays in the team's own TMLU records
    Given a team has agreed a member's first TMLU
    And no case that may lead to termination concerns the member
    When the team records the TMLU
    Then the TMLU is held in the team's own TMLU records
    And Governance holds no original and no copy of it

  Scenario: The original TMLU is held in Governance for a case that leads to termination
    Given Employment & separation has opened a case that may lead to termination
    And the original TMLU of the member concerned is held in Governance
    When Employment & separation asks for the original TMLU
    Then the original TMLU is supplied to Employment & separation for the termination case

  Scenario: An original TMLU is supplied to the termination case only
    Given the original TMLU of a member is held in Governance
    When anyone other than Employment & separation asks for the original or its content
    Then nothing of the original is given
