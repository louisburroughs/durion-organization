# id: bss:catalog/specification/escalation-process-history
# status: draft
# steward: TBD
# capability: bss:capability/escalation-process-history
# Roles named here are candidate roles from the graph; none is agreed.
# Written for mgmt:journey/escalated-deadlock-resolution, stage 4.
# No scenario covers how Business Support learns of a team's own steps (direct discussion,
# renegotiation), how an engagement is tied to an issue, whether the history may say how a
# step ended or that conflict coaching was not the applicable step, what the Management Team
# does with the history, or the Management Team's own deadlock and the Business Support
# Team's own escalated issue: all are open questions in the capability entry.
Feature: Escalation process history
  On escalation the Management Team learns from Business Support
  which earlier steps have been taken on the issue, never their content.

  Scenario: On escalation the Management Team learns which steps were taken
    Given a team has escalated an issue it could not resolve by consensus to the Management Team
    And Coaching & Advice holds the fact that conflict coaching took place on the issue
    When the Management Team asks Business Support which earlier steps have been taken
    Then the Management Team learns that conflict coaching is a step already taken
    And nothing that was said in it is passed on

  Scenario: For an escalated hiring decision, consensus facilitation is among the steps
    Given a team has escalated a hiring decision it could not reach by consensus
    And Coaching & Advice holds the fact that a facilitated discussion of it took place
    When the Management Team asks Business Support which earlier steps have been taken
    Then the Management Team learns that consensus facilitation is a step already taken

  Scenario: The process history never carries what was said
    Given a team has escalated an issue to the Management Team
    When somebody asks what was said in conflict coaching or in a facilitated discussion
    Then nothing that was said is passed on
    And only the steps already taken are told

  Scenario: Without an escalation nothing is told
    Given no issue of a team has been escalated to the Management Team
    When somebody outside an engagement asks which steps the team's members have taken with Coaching & Advice
    Then nothing about the engagement is told

  Scenario: The process history is a list of steps and not a judgement
    Given a team has escalated an issue to the Management Team
    When the Management Team asks Business Support whether the team did enough or what should be decided
    Then the Consensus facilitator gives no judgement
    And the resolution of the issue stays with the Management Team
