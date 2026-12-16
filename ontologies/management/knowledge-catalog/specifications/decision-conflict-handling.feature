# id: mgmt:catalog/specification/decision-conflict-handling
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-consensus-facilitator
# capability: mgmt:capability/decision-conflict-handling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, relations and candidate mode),
#          ontologies/management/domain-models/domain-map.md (Governance; Consensus decisions & escalation; Decisions from
#          review: "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?"; 5 December 2026),
#          ontologies/management/domain-models/journey-map.md (mgmt-member-hiring stage 6; mgmt-consensus-decision stages 2 and 3),
#          ontologies/management/domain-models/decisions-steward-survey.md (Team Management 9 and 10, as amended in review)
# rules: none in a catalog. The conflict-of-interest rule is set in Governance and is not yet a catalog entry.
# Decided 10 December 2026 (The Board, third open register P-40, mgmt3-080; P-27, mgmt3-071): what standing aside covers,
# and a member's stake in its own TMLU (see Member TMLU agreement).
# Not covered, because undecided: what counts as a stake (the rule's content); a disputed stake of a C-level executive who works in Governance (the decision names both
# routes and does not say which comes first); a stake found after the decision; a stake every member shares; a candidate's
# stake. See Open questions in capabilities/decision-conflict-handling.md.
# The last scenario rests on the capability's candidate mode (human-only), which is not agreed.
Feature: Decision conflict handling
  Recognizing a Management Team member's personal stake in one of the team's own decisions and handling that member's
  part in the decision under the conflict-of-interest rule set in Governance.

  Scenario: A member declares a personal stake and stands aside
    Given a matter is before the Management Team for its own collective decision
    And a member has a personal stake in the matter
    When the member, or anyone else, raises the stake
    Then the member declares it
    And the member stands aside under the conflict-of-interest rule set in Governance
    And the team applies no rule of its own in its place

  Scenario: An undisputed stake is not judged
    Given a member has declared a personal stake and stood aside
    And nobody disputes the stake
    When the matter goes on to the team's consensus decision
    Then nobody judges the stake
    And no handling of it is recorded beyond the declaration

  Scenario: A disputed stake goes to Governance's intake
    Given a personal stake in a matter before the team is disputed
    And the member concerned does not work in Governance and is not a C-level executive
    When the dispute is passed on
    Then it goes to Governance's intake, under Governance's conflict-of-interest rule
    And the team does not settle the dispute by its own consensus

  Scenario: A disputed stake of someone working in Governance goes to Employment & separation
    Given a personal stake in a matter before the team is disputed
    And the member concerned works in Governance and is not a C-level executive
    When the dispute is passed on
    Then it goes to complaint intake in Employment & separation
    And it does not go to Governance's intake

  Scenario: A disputed stake of a C-level executive goes to the board
    Given a personal stake in a matter before the team is disputed
    And the member concerned is a C-level executive who does not work in Governance
    When the dispute is passed on
    Then it goes to the board, as recorded for a C-level subject

  Scenario: Another member holds the facilitator role when the facilitator has the stake
    Given the member who holds the Management Team consensus facilitator role has a personal stake in a matter
    When the stake is declared
    Then another member holds the consensus facilitator role for the case

  Scenario: A personal stake in a candidate is handled as part of selecting a new member
    Given the Management Team is selecting a new member for its vacancy
    And a member has a personal stake in a candidate
    When the member declares the stake
    Then the member stands aside under the conflict-of-interest rule set in Governance
    And the selection remains the team's own consensus decision

  Scenario: Handling a stake never decides the matter
    Given a member's personal stake in a matter has been declared
    When the member has stood aside
    Then the matter is still to be decided by the team's consensus
    And no candidate is selected by the handling of the stake

  Scenario: A decision with no personal stake proceeds unchanged
    Given a matter is before the Management Team for its own collective decision
    And no member's personal stake in the matter is raised
    When the team takes the matter to its consensus decision
    Then no member's part in the decision is changed

  @proposed
  Scenario: A person declares and raises a stake
    Given a member may have a personal stake in a matter
    When the stake is raised or declared
    Then a person raises or declares it
    And no AI agent judges the stake or handles the member's part in the decision

  # Third open register P-40 (mgmt3-080), The Board, 10 December 2026.
  Scenario: A member who stands aside gives facts, then leaves
    Given a member has declared a personal stake in a matter before the team
    When the team discusses the matter
    Then the member may give facts when asked
    And the member then leaves the discussion and takes no part in the consensus
    And the team's record notes in one line that the member stood aside and why
