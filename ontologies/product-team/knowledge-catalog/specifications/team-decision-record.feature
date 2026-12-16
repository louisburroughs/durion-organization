# id: pt:catalog/specification/team-decision-record
# status: accepted
# version: 1.0.0
# steward: pt:role/consensus-facilitator
# capability: pt:capability/team-decision-record
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# rules: pt:catalog/invariant/consensus-not-voting
# sources: ontologies/product-team/domain-models/domain-map.md (Management domain: "Consensus decisions & escalation";
#          Decisions from review: "How far do legal holds and the retention schedule reach?");
#          ontologies/product-team/domain-models/journey-map.md ("Setting the bonus structure and sending bonuses for payout", stage 3);
#          ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode reason and its edge to Records management & retention)
# Decided 7 December 2026 (ontologies/product-team/domain-models/decisions-steward-survey.md, Management 7): the record
#          holds every decision that binds the team, including received ones, each with a stable id; a decision is
#          reopened only by consensus. (Finance 4): the record holds only the bonus structure and the split, never
#          a member's allocation. (Go-to-Market 10, 12): the team's consensus on a launch and on a product brand is
#          held here and readable by Marketing. (Go-to-Market 20): it is the business-decision record an
#          architecture decision record links to.
# Not specified because undecided: how a replaced decision points to its successor and whether it has a status;
#          who confirms the wording; how long the decision record is kept; whether a declared personal stake is
#          shown; whether an undecided or
#          escalated matter is shown. See Open questions in capabilities/team-decision-record.md.
Feature: Team decision record
  Keeping a record of the team's decisions, including those taken within limits set by the
  Management Team, so members can find and revisit them.

  Scenario: A decision the team reached by consensus is recorded
    Given the Product Team has agreed by consensus its bonus structure and the split
    And the wording of the decision entry has been confirmed as stating what the members agreed
    When the decision is recorded in the team decision record
    Then the team decision record holds the decision
    And the members of the Product Team can find it

  @proposed
  Scenario: A decision entry does not stand until its wording is confirmed
    Given a decision entry has been drafted for a decision of the Product Team
    And its wording has not been confirmed as stating what the members agreed
    When a member looks for the decision in the team decision record
    Then the drafted decision entry is not shown as the team's record

  Scenario: A matter without consensus is not recorded as a decision
    Given the Product Team has not reached consensus on its bonus structure
    When the matter is brought to the team decision record
    Then the team decision record does not show it as a decision of the team

  Scenario: A legal hold suspends disposal of the decision record
    Given a legal hold covers the Product Team's decision record
    When the retention schedule would otherwise allow the record to be disposed of
    Then the decision record is not disposed of while the legal hold applies
    And the Product Team carries out the hold on the record it keeps

  # Steward survey, Management 7 (7 December 2026).
  Scenario: A received decision that binds the team is recorded
    Given the Management Team has declared an emergency and taken a decision that binds the Product Team
    When the decision reaches the team
    Then the team decision record holds it, marked as received and with its sender
    And it is not shown as a decision the team reached by consensus

  # Steward survey, Management 7 (7 December 2026).
  Scenario: Every recorded decision has a stable id
    Given a decision is held in the team decision record
    When another record links to the decision
    Then the link uses the decision's stable id
    And the id does not change while the decision is held

  # Steward survey, Management 7 (7 December 2026).
  Scenario: A recorded decision is reopened only by consensus
    Given a decision is held in the team decision record
    And the decision is found to have rested on wrong information
    When a member asks to reopen it
    Then the recorded decision stands until the team reaches consensus to reopen it

  # Steward survey, Finance 4 (7 December 2026).
  Scenario: The record holds the bonus structure and the split, never a member's allocation
    Given the Product Team has agreed by consensus its bonus structure and the split
    When a drafted entry would state the bonus allocation of a named member
    Then the allocation is not recorded in the team decision record
    And the allocation stays in Profit participation allocation's own record
    And the structure and the split are recorded

  # Steward survey, Go-to-Market 10 and 12 (7 December 2026).
  Scenario: A launch or product brand decision is readable by Marketing
    Given the Product Team has reached consensus on a launch or on a product brand
    When the decision is recorded in the team decision record
    Then Marketing can read the decision
    And a product brand stands as the team's from the moment its consensus is recorded
