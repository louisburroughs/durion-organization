# id: tech:catalog/specification/team-decision-record-keeping
# status: accepted
# version: 1.0.0
# steward: tech:role/consensus-facilitator
# capability: tech:capability/team-decision-record-keeping
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/invariant/consensus-not-voting; bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# sources: ontologies/technical/domain-models/domain-map.md (Team Management: "Consensus decisions & escalation";
#          Decisions from review: "How far do legal holds and the retention schedule reach?");
#          ontologies/technical/domain-models/journey-map.md ("Setting the research agenda", stage 4;
#          "Retaining and holding the team's own records", stages 2 and 3);
#          ontologies/technical/knowledge-graph/graph.yaml (the capability, its mode reason and its edge to Records management & retention)
# Not specified because undecided: whether an entry stands before it is reviewed or confirmed; what the review
#          does with a wrong entry; how a recorded decision is revisited or replaced; how long the record is kept;
#          whether outcomes the team did not reach itself, or declared interests, are recorded; who may read it.
#          See Open questions in capabilities/team-decision-record-keeping.md.
Feature: Team decision record keeping
  Recording the Technical Team's collective decisions so members can find and revisit them,
  and carrying out the retention schedule and any legal hold on those records.

  Scenario: The team's agreement of the research agenda is recorded
    Given the Technical Team has reached consensus on the agenda draft as its agreed research agenda
    When the decision is recorded in the team's decision record
    Then the team's decision record holds the decision on the research agenda
    And the members of the Technical Team can find it

  Scenario: A matter without consensus is not recorded as a decision
    Given the Technical Team has not reached consensus on the agenda draft
    When the matter is brought to the team's decision record
    Then the team's decision record does not show it as a decision of the team

  Scenario: An escalation's outcome on a hiring decision is not recorded as the team's decision
    Given an escalation has returned a hiring decision to the Technical Team with the Management Team's input
    When the outcome is brought to the team's decision record
    Then the team's decision record does not show the outcome as a decision of the team

  Scenario: A legal hold suspends disposal of the decision record
    Given a legal hold from Records management & retention covers the Technical Team's decision record
    When the retention schedule would otherwise allow the record to be disposed of
    Then the decision record is not disposed of while the legal hold applies
    And the Technical Team carries out the hold on the record it keeps
