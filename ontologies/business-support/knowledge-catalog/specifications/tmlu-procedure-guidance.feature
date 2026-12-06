# id: bss:catalog/specification/tmlu-procedure-guidance
# status: draft
# steward: TBD
# capability: bss:capability/tmlu-procedure-guidance
# Roles named here are candidate roles from the graph; none is agreed.
# Written for tech:journey/first-tmlu-agreement, stage 2. The sources settle the service for
# a Product Team only. No scenario says what the TMLU procedures require (their content is
# not recorded), what makes a case unusual, how a question reaches Governance, or what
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
    When a team's question is recognised as an unusual case
    Then the TMLU facilitator helps the team apply the procedures
    And the team applies the procedures itself

  Scenario: Guidance changes no procedure and approves no TMLU
    Given a team is negotiating a TMLU
    When the team asks for a procedure to be changed or waived, or for the TMLU to be approved as following the procedures
    Then no procedure is changed or waived
    And no approval is given, and none is needed from Business Support
