# id: mgmt:catalog/specification/team-decision-recording
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-consensus-facilitator
# capability: mgmt:capability/team-decision-recording
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/invariant/consensus-not-voting (as the Management domain map extends consensus to this team)
# sources: ontologies/management/domain-models/domain-map.md (Team Management: "Consensus decisions & escalation";
#          Decisions from review: "How far do legal holds and the retention schedule reach?", "Who may request a legal hold?");
#          ontologies/management/domain-models/journey-map.md ("Setting the people strategy and workforce plan", stage 5);
#          ontologies/management/knowledge-graph/graph.yaml (the capability, its mode reason and its edges to
#          Project management and to Records management & retention);
#          ontologies/management/domain-models/decisions-steward-survey.md (Team Management 1);
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 8)
# Narrowed (conflict 8, A): this capability keeps the Team decision record. It does not record the team's own
#          outcome as a second act: the consensus outcome is itself the entry (Consensus decision-making).
# Not specified because undecided: how an outcome the CEO or the CTO decides after a deadlock is entered;
#          whether a decision that names a person or concerns employment is entered, and with what;
#          how long the decision record is kept; what passes to Project management as work to plan.
#          See Open questions in capabilities/team-decision-recording.md.
Feature: Team decision recording
  Keeping the Management Team's decision record: the store of its decisions, with stable ids, entries for
  binding decisions received from outside the team, correction on the record, and reopening only by consensus.

  Scenario: The team's consensus outcome is the entry, with no separate recording act
    Given the Management Team has reached consensus on a matter of its own
    When the consensus outcome is made
    Then the team's decision record holds that outcome as an entry with a stable id
    And no separate act of recording follows
    And the members of the Management Team can find it

  Scenario: A matter without consensus has no entry as a decision the team reached
    Given the Management Team has not reached consensus on a matter
    When the record is looked at for the matter
    Then the team's decision record does not show it as a decision the team reached by consensus

  Scenario: A binding decision received from outside the team is entered with a stable id
    Given a decision that binds the Management Team has been received from outside the team
    When the decision is entered in the team's decision record
    Then the entry has a stable id
    And the entry shows that the decision was received and not reached by the team's consensus

  Scenario: A correction is made on the record
    Given the team's decision record holds an entry
    When the entry is found to be wrongly recorded
    Then the correction is made on the record
    And the entry keeps its stable id

  Scenario: A decision is reopened only by consensus
    Given the team's decision record holds a decision
    When a member asks for the decision to be reopened
    Then the decision is reopened only if the team reaches consensus to reopen it
    And until then the entry stands as it is

  Scenario: A legal hold suspends disposal of the decision record
    Given a legal hold covers the Management Team's decision record
    When the retention schedule would otherwise allow the record to be disposed of
    Then the decision record is not disposed of while the legal hold applies
    And the Management Team carries out the hold on the record it keeps
