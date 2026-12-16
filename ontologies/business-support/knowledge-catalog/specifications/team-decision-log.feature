# id: bss:catalog/specification/team-decision-log
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-consensus-steward
# capability: bss:capability/team-decision-log
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/invariant/consensus-not-voting (as the Business Support domain map and the operating model extend it to this team)
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Consensus decisions & escalation";
#          Decisions from review: "How far do legal holds and the retention schedule reach?", "Who may request a legal hold?");
#          ontologies/business-support/domain-models/journey-map.md ("Hiring a Business Support Team member", stage 2);
#          ontologies/business-support/knowledge-graph/graph.yaml (the capability, its mode reason and its edge to Records management & retention);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4)
# Decided 7 December 2026 (steward survey, Team Management 4): a named role (the consensus steward, candidate)
#          confirms the record's wording; recording a consensus and its log entry are one act.
# Not specified because undecided: which statuses a decision has and how a decision is revisited or replaced;
#          how long the decision record is kept; whether a decision that names a person is logged;
#          whether an undecided or escalated matter is shown. See Open questions in capabilities/team-decision-log.md.
Feature: Team decision log
  Recording the team's collective decisions and their status so members can find and revisit them.

  Scenario: A decision the team reached by consensus is recorded
    Given the Business Support Team has agreed by consensus to open a vacancy
    And the Business Support consensus steward has confirmed the wording of the decision entry
    When the decision is recorded in the team decision log
    Then the team decision log holds the decision and its status
    And the members of the Business Support Team can find it

  Scenario: A decision entry does not stand until its wording is confirmed
    Given a decision entry has been drafted for a decision of the Business Support Team
    And the Business Support consensus steward has not confirmed its wording
    When a member looks for the decision in the team decision log
    Then the drafted decision entry is not shown as the team's record

  # Steward survey, Team Management 4 (7 December 2026).
  Scenario: Recording a consensus and its log entry are one act
    Given the Business Support Team has reached consensus on a matter
    When the consensus is recorded
    Then the entry in the team decision log is that record
    And no second recording of the same decision is made

  Scenario: A matter without consensus is not recorded as a decision
    Given the Business Support Team has not reached consensus on a matter
    When the matter is brought to the team decision log
    Then the team decision log does not show it as a decision of the team

  Scenario: A legal hold suspends disposal of the decision record
    Given a legal hold covers the Business Support Team's decision record
    When the retention schedule would otherwise allow the record to be disposed of
    Then the decision record is not disposed of while the legal hold applies
    And the Business Support Team carries out the hold on the record it keeps
