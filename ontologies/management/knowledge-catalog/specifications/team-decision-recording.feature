# id: mgmt:catalog/specification/team-decision-recording
# status: draft
# steward: TBD
# capability: mgmt:capability/team-decision-recording
# rules: pt:catalog/invariant/consensus-not-voting (as the Management domain map extends consensus to this team)
# sources: ontologies/management/domain-models/domain-map.md (Team Management: "Consensus decisions & escalation";
#          Decisions from review: "How far do legal holds and the retention schedule reach?", "Who may request a legal hold?");
#          ontologies/management/domain-models/journey-map.md ("Setting the people strategy and workforce plan", stage 5);
#          ontologies/management/knowledge-graph/graph.yaml (the capability, its mode reason and its edges to
#          Project management and to Records management & retention)
# Not specified because undecided: how an outcome the CEO or the CTO decides after a deadlock is recorded;
#          whether a decision that names a person or concerns employment is recorded, and with what;
#          how a recorded decision is revisited or replaced; how long the decision record is kept;
#          whether every member must confirm a record; what passes to Project management as work to plan.
#          See Open questions in capabilities/team-decision-recording.md.
Feature: Team decision recording
  Keeping a record of the Management Team's own decisions and the reasoning behind them so members and
  later work can rely on them.

  Scenario: A decision the team reached by consensus is recorded with its reasoning
    Given the Management Team has agreed the people strategy and the workforce plan by consensus
    And the members have confirmed that the drafted record says what they decided
    When the decision is recorded
    Then the team's decision record holds the decision and the reasoning behind it
    And the members of the Management Team can find it
    And later work can rely on it

  Scenario: A drafted record does not stand until the members have confirmed it
    Given a record has been drafted for a decision of the Management Team
    And the members have not confirmed that it says what they decided
    When later work looks for the decision in the team's decision record
    Then the drafted record is not shown as the team's record

  Scenario: A matter without consensus is not recorded as a decision the team reached
    Given the Management Team has not reached consensus on a matter
    When the matter is brought to be recorded
    Then the team's decision record does not show it as a decision the team reached by consensus

  Scenario: A legal hold suspends disposal of the decision record
    Given a legal hold covers the Management Team's decision record
    When the retention schedule would otherwise allow the record to be disposed of
    Then the decision record is not disposed of while the legal hold applies
    And the Management Team carries out the hold on the record it keeps
