# id: bss:catalog/specification/tmlu-procedure-guidance
# status: accepted
# version: 1.0.0
# steward: bss:role/tmlu-facilitator
# capability: bss:capability/tmlu-procedure-guidance
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# Roles named here are roles from the graph, accepted in approval round 4a.
# Written for tech:journey/first-tmlu-agreement, stage 2. The service is settled for every team
# (decisions row bss-065; Coaching & Advice 6). Uncertain cases and the review of AI's explanation follow the steward
# survey, Coaching & Advice 7; approval before the explanation reaches the team follows the
# Technical Team's steward survey, Team Management 11. No scenario says what the TMLU procedures require (their content
# is not recorded), what makes a case unusual, how a question reaches Governance, or what
# happens when the procedures change: all are open questions in the capability entry.
Feature: TMLU procedure guidance
  The Management Team's TMLU procedures are explained to a team that asks,
  and the team is helped to apply them. The procedures stay Governance's.

  Scenario: A team's question is answered from the TMLU procedures
    Given the TMLU procedures have reached TMLU facilitation from Governance
    And a team has asked what the TMLU procedures require
    When the question is answered
    Then the explanation states only what the TMLU procedures say
    And the team applies the procedures itself

  Scenario: No explanation is given on assumed procedures
    Given the TMLU procedures have not reached TMLU facilitation from Governance
    When a team asks what the TMLU procedures require
    Then no explanation is given
    And the team is told that the procedures have not been received

  Scenario: A question the procedures do not answer is not answered by a guess
    Given the TMLU procedures have reached TMLU facilitation from Governance
    When a team asks a question the TMLU procedures do not answer
    Then the team is told that the procedures do not answer it
    And the question is one for Governance, which owns the procedures

  Scenario: A person helps with an unusual case
    Given the TMLU procedures have reached TMLU facilitation from Governance
    When a team's question is an unusual case, or it cannot be told whether it is one
    Then the case passes with no stop to a person in the TMLU facilitator role
    And the TMLU facilitator helps the team apply the procedures
    And the team applies the procedures itself

  Scenario: A person approves the explanation AI drafts before it reaches the team
    Given AI has drafted an explanation of the TMLU procedures for a team's question
    When the explanation is to be given to the team
    Then a person in the TMLU facilitator role approves it against the TMLU procedures first
    And no explanation reaches the team before it is approved
    And the approval is of the explanation only, never of the team's TMLU

  Scenario: Guidance changes no procedure and approves no TMLU
    Given a team is negotiating a TMLU
    When the team asks for a procedure to be changed or waived, or for the TMLU to be approved as following the procedures
    Then no procedure is changed or waived
    And no approval is given, and none is needed from Business Support
