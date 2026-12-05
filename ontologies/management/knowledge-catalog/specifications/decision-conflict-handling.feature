# id: mgmt:catalog/specification/decision-conflict-handling
# status: draft
# steward: TBD
# capability: mgmt:capability/decision-conflict-handling
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, relations and candidate mode),
#          ontologies/management/domain-models/domain-map.md (Governance; Consensus decisions & escalation; Decisions from
#          review: "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?"; 5 December 2026),
#          ontologies/management/domain-models/journey-map.md (mgmt-member-hiring stage 6; mgmt-consensus-decision stages 2 and 3)
# rules: none in a catalog. The conflict-of-interest rule is set in Governance and is not yet a catalog entry.
# Not covered, because undecided: what the rule says (whether a member with a stake takes part in the discussion or in the
# consensus, and what is recorded); how a stake comes to light; a disputed stake; a stake held by the consensus
# facilitator; a stake found after the decision; a stake every member shares; a candidate's stake. See Open questions in
# capabilities/decision-conflict-handling.md.
# The last scenario rests on the capability's candidate mode (human-only), which is not agreed.
Feature: Decision conflict handling
  Recognizing a Management Team member's personal stake in one of the team's own decisions and handling that member's
  part in the decision under the conflict-of-interest rule set in Governance.

  Scenario: A member's personal stake is handled under Governance's rule
    Given a matter is before the Management Team for its own collective decision
    And a member has a personal stake in the matter
    When the Management Team consensus facilitator recognizes the stake
    Then the member's part in the decision is handled under the conflict-of-interest rule set in Governance
    And the team applies no rule of its own in its place

  Scenario: A personal stake in a candidate is handled as part of selecting a new member
    Given the Management Team is selecting a new member for its vacancy
    And a member has a personal stake in a candidate
    When the stake is recognized
    Then the member's part in the selection is handled under the conflict-of-interest rule set in Governance
    And the selection remains the team's own consensus decision

  Scenario: Handling a stake never decides the matter
    Given a member's personal stake in a matter has been handled
    When the handling ends
    Then the matter is still to be decided by the team's consensus
    And no candidate is selected by the handling of the stake

  Scenario: A decision with no personal stake proceeds unchanged
    Given a matter is before the Management Team for its own collective decision
    And no member's personal stake in the matter is found
    When the team takes the matter to its consensus decision
    Then no member's part in the decision is changed

  Scenario: A person judges a colleague's stake
    Given a member may have a personal stake in a matter
    When the stake is judged
    Then a person judges it
    And no AI agent judges the stake or handles the member's part in the decision
