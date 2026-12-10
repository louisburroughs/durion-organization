# id: mgmt:catalog/specification/tmlu-procedure-stewardship
# status: draft
# steward: TBD
# capability: mgmt:capability/tmlu-procedure-stewardship
# sources: ontologies/management/domain-models/domain-map.md (Governance; Decisions from review, "Who owns the TMLU procedures?"),
#          ontologies/management/domain-models/context-map.md (sections 1 and 3),
#          ontologies/technical/domain-models/journey-map.md (tech:journey/first-tmlu-agreement, stage 4),
#          ontologies/management/knowledge-graph/graph.yaml (candidate),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 3, 4),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-065; Board answer 10),
#          ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (2),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-01),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-036, Q-050),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-033, Q-051)
# rules: mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance,
#        pt:catalog/policy/team-keeps-its-own-tmlu-records
# Not covered, because undecided: the content of the procedures beyond the interim points; a case that does not
# lead to termination; retention of an original; who covers the governance role (a role question).
# See Open questions in capabilities/tmlu-procedure-stewardship.md.
Feature: TMLU procedure stewardship

  Scenario: Business Support's TMLU facilitation receives the TMLU procedures in force
    Given TMLU procedures are in force
    When Business Support's TMLU facilitation asks for the TMLU procedures
    Then it receives the TMLU procedures in force

  Scenario: Interim TMLU procedures are in force until the full procedures are published
    Given the full TMLU procedures have not been published
    When a team or Business Support's TMLU facilitation asks for the TMLU procedures
    Then it receives the interim TMLU procedures Governance has issued
    And the negotiation and facilitation of TMLUs are not held back for the full procedures

  Scenario: The interim procedures say how a negotiated TMLU becomes agreed
    Given the interim TMLU procedures are in force
    When a team asks how a negotiated TMLU becomes agreed
    Then the procedures say that the member and the colleagues affected agree it
    And that the team confirms it by consensus
    And that a facilitation without agreement ends as one, with conflict coaching as the next step

  Scenario: In a rebuild, TMLUs are agreed before hiring returns to the team
    Given a Product Team is being rebuilt and its first members have been formed
    When the interim TMLU procedures are applied to it
    Then the formed members hold the team's side of each TMLU
    And the TMLUs are agreed before hiring returns to the team

  Scenario: A drafted change to the TMLU procedures is not in force until it is agreed and published
    Given a change to the TMLU procedures has been drafted
    And the Management Team has not agreed it, or Operating procedure documentation has not published it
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

  Scenario: A Management TMLU original passes to Governance when a termination case opens
    Given a Management Team member's TMLU is kept in the Management Team's Responsibilities & TMLUs
    When Employment & separation opens a case that may lead to the member's termination
    Then the original passes to Governance in one hand-over
    And the Management Team keeps a copy and records only the fact of the hand-over
    And before the case opened Governance held nothing of the TMLU

  Scenario: The holder of the governance role never keeps their own original
    Given a case that may lead to termination concerns the member who holds the governance role
    When the original of that member's TMLU is to be taken into Governance's custody
    Then the person newly covering the governance role collects and stores it
    And the member it concerns does not collect or keep it

  # ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (2)
  Scenario: Any team's original passes to Governance only when a termination case starts
    Given a member of a Product Team or of the Business Support Team has an original TMLU kept by that team
    When no case that may lead to the member's termination is open
    Then the team keeps the original and Governance holds nothing of it
    When Employment & separation opens a case that may lead to the member's termination
    Then the member's team hands the original over to Governance
    And the person covering the governance role stores it
