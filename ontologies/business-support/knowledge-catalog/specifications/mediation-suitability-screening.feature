# id: bss:catalog/specification/mediation-suitability-screening
# status: accepted
# version: 1.0.0
# steward: bss:role/mediator
# capability: bss:capability/mediation-suitability-screening
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# Roles named here are roles from the graph, accepted in approval round 4a.
# Written for mgmt:journey/escalated-deadlock-resolution, stage 2. The capability is a
# proposal (label: Conflict coaching suitability check; the id keeps the earlier name).
# No scenario covers a matter that holds both a disagreement and a complaint, or what Business
# Support must do when the person does not report: both are open questions in the capability
# entry. What is kept of a check (team, date, result, no person or content; shown on
# escalation only) follows ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md
# (conflict 3, answer A), which replaces the reading of Coaching & Advice 2. The wording of
# the result for a complaint follows ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-006).
# No scenario states any law.
Feature: Conflict coaching suitability check
  Before and during conflict coaching the Conflict coach checks whether the matter is
  a disagreement that coaching and advice can help with, or a conduct or wage complaint.

  Scenario: A disagreement goes on to conflict coaching
    Given people in a disagreement have asked for conflict coaching
    When the Conflict coach judges the matter to be a disagreement that coaching and advice can help with
    Then conflict coaching goes on
    And any resolution stays the people's own

  Scenario: A conduct or wage complaint is not taken into conflict coaching
    Given people have asked for conflict coaching
    When the Conflict coach judges the matter to be a conduct or wage complaint
    Then conflict coaching does not take the complaint
    And the person is told that such complaints are received in Human Resources
    And the decision to report stays with the person
    And nothing that was said is passed on

  Scenario: A complaint about a Management Team member is pointed to Governance
    Given people have asked for conflict coaching
    When the Conflict coach judges the matter to be a conduct or wage complaint about a Management Team member who does not work in Governance and is not a C-level executive
    Then the person is told that such complaints are received in Governance
    And the decision to report stays with the person

  Scenario: A complaint about someone working in Governance is pointed to Employment & separation
    Given people have asked for conflict coaching
    When the Conflict coach judges the matter to be a conduct or wage complaint about a Management Team member who works in Governance
    Then the person is told that it is a report about Governance, received at complaint intake in Employment & separation
    And the decision to report stays with the person

  Scenario: A complaint about a C-level executive is pointed to the board of directors
    Given people have asked for conflict coaching
    When the Conflict coach judges the matter to be a conduct or wage complaint about a C-level executive
    Then the person is told that such reports are received by the board of directors
    And the decision to report stays with the person

  Scenario: A complaint that comes up during conflict coaching is checked in the same way
    Given the Conflict coach is coaching people in a disagreement
    When something a person raises is a conduct or wage complaint
    Then the Conflict coach does not receive, investigate or decide the complaint
    And the person is told where such complaints are received

  Scenario: Nobody outside the engagement learns what the check found
    Given the Conflict coach has judged a matter raised in conflict coaching
    When somebody outside the engagement asks what was said or whether a complaint was raised
    Then nothing that was said is passed on

  Scenario: Only the fact of the check is kept, with no person or content
    Given the Conflict coach has made a check
    When Coaching & Advice keeps the check for the process history
    Then it keeps that a check was made, on which team and date, and its result
    And the result may be that conflict coaching was not the applicable step
    And no person, no content and no reasons are kept
    And the team and the Management Team keep nothing of it

  Scenario: The result for a complaint names no kind of complaint
    Given the Conflict coach has judged the matter to be a conduct or wage complaint
    When Coaching & Advice keeps the check for the process history
    Then the result reads only "not the applicable step: referred to the complaint route"
    And it gives the team and the date
    And it does not mention the complaint's kind, person, content or reasons

  Scenario: The fact of a check is shown on escalation only
    Given Coaching & Advice has kept the fact of a check
    When the matter escalates to the Management Team and the Management Team asks which steps have been taken
    Then the fact is shown in the list of steps
    And without an escalation it is shown to nobody
