# id: bss:catalog/specification/escalation-process-history
# status: accepted
# version: 1.0.0
# steward: bss:role/consensus-facilitator
# capability: bss:capability/escalation-process-history
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# Roles named here are roles from the graph, accepted in approval round 4a.
# Written for mgmt:journey/escalated-deadlock-resolution, stage 4. What is told, and when,
# follows the steward survey, Coaching & Advice 1 and 2. No scenario covers how Business Support
# learns of a team's own steps (direct discussion, renegotiation), how an engagement is tied to
# an issue, or what the Management Team does with the history: both are open questions in the
# capability entry. The Management Team's own deadlock is settled (bss4-042) and not yet a scenario.
# The fact of a suitability check follows OUTCOME.md (conflict 3, answer A), and the steps
# required follow conflict 4: ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md.
Feature: Escalation process history
  On escalation the Management Team learns from Business Support
  which earlier steps have been taken on the issue, never their content.

  Scenario: On escalation the Management Team learns which steps were taken
    Given a team has escalated an issue it could not resolve by consensus to the Management Team
    And Coaching & Advice holds the fact that conflict coaching took place on the issue
    When the Management Team asks Business Support which earlier steps have been taken
    Then the Management Team learns that conflict coaching is a step already taken
    And nothing that was said in it is passed on

  Scenario: For any escalated matter, consensus facilitation is among the steps
    Given a team has escalated a matter it could not settle by consensus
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

  Scenario: The process history never says whether the people settled
    Given a team has escalated an issue to the Management Team
    And Coaching & Advice holds the fact that conflict coaching took place on the issue
    When the Management Team asks whether the people settled in conflict coaching
    Then whether they settled is not told
    And only that conflict coaching is a step already taken is told

  Scenario: The fact of a suitability check is shown, with no person or content
    Given a team has escalated an issue to the Management Team
    And Coaching & Advice holds the fact that a conflict coaching suitability check was made, with its team, date and result
    And the result is that conflict coaching was not the applicable step
    When the Management Team asks which earlier steps have been taken
    Then the fact of the check and its result are shown in the list of steps
    And no person, no content and no reasons are shown

  Scenario: Only consensus facilitation is reported as required
    Given a team has escalated a matter and no facilitated discussion of it took place
    When the Management Team asks which earlier steps have been taken
    Then consensus facilitation is reported as the step required before escalation
    And direct discussion is not reported as required
    And Business Support does not verify direct discussion

  Scenario: No escalation is blocked for want of direct discussion
    Given a team has escalated a matter after a facilitated discussion
    And nothing is held about direct discussion
    When the Management Team asks which earlier steps have been taken
    Then no step is reported as missing
    And the escalation is neither refused nor delayed by Business Support

  Scenario: The process history is a list of steps and not a judgement
    Given a team has escalated an issue to the Management Team
    When the Management Team asks Business Support whether the team did enough or what should be decided
    Then the Consensus facilitator gives no judgement
    And the resolution of the issue stays with the Management Team
