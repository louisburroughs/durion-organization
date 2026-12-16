# id: tech:catalog/specification/conduct-and-conflict-of-interest-application
# status: accepted
# version: 1.0.0
# steward: tech:role/consensus-facilitator
# capability: tech:capability/conduct-and-conflict-of-interest-application
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/invariant/consensus-not-voting (worded for a Product Team; extended to this team by its domain map)
# sources: ontologies/technical/knowledge-graph/graph.yaml (the capability's description, mode and mode reason;
#          tech:journey/conflict-of-interest-declaration; tech:journey/team-consensus-decision, stage 2;
#          tech:journey/member-hiring, stage 6 and props.deviations);
#          ontologies/technical/domain-models/context-map.md (Management Team table, "Code of conduct and conflict-of-interest rule");
#          ontologies/management/domain-models/domain-map.md (Decisions from review: "Who sets the code of conduct and the
#          conflict-of-interest rule for consensus decisions?"; "Who owns employee relations ...?");
#          ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 7),
#          ontologies/management/domain-models/decisions-steward-survey.md (Team Management 9 as amended, Team Management 10),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Board answer 9),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-012)
# Not specified because undecided: what counts as an interest, and whether a member who has stood aside may still
#          inform the discussion (the rule's content is not recorded);
#          a candidate's side of a tie to a member; too few members remaining outside a selection; a decision taken
#          before an interest came to light; how a
#          conduct complaint reaches Employment & separation (no context-map row). See Open questions in the entry.
Feature: Conduct and conflict-of-interest application
  Applying the code of conduct and the conflict-of-interest rule in the Technical Team's own consensus decisions,
  including a member declaring an interest and standing aside.

  Scenario: The team applies the code and the rule that Governance sets
    Given a matter is before the Technical Team for a consensus decision
    When the team applies the code of conduct and the conflict-of-interest rule to the decision
    Then the code and the rule applied are the ones Governance sets
    And the team sets no code and no rule of its own

  Scenario: A member declares an interest in a matter the team is deciding
    Given a matter is before the Technical Team for a consensus decision
    And a member has an interest in the matter
    When the member declares the interest to the team
    Then the team knows of the interest before it deliberates
    And the declaration is the member's own act

  Scenario: A member stands aside where the rule requires it
    Given a member has declared an interest in a matter the team is deciding
    And the conflict-of-interest rule requires the member to stand aside
    When the member stands aside
    Then the decision is completed without that member
    And the decision is still reached by consensus, never by a vote

  Scenario: An interest in a candidate is declared when the team selects a new member
    Given the Technical Team is selecting a new member from the candidates for its vacancy
    And a member has an interest in one of the candidates
    When the member declares the interest to the team
    Then the team knows of the interest before it selects
    And the selection remains the team's own decision by consensus

  Scenario: Until Governance's rule is recorded, a member who declares an interest in a selection stands aside
    Given the Technical Team is selecting a new member from the candidates for its vacancy
    And Governance's conflict-of-interest rule is not yet recorded
    And a member has declared an interest in the selection
    When the team selects
    Then the member who declared the interest stands aside
    And the other members select by consensus

  Scenario: Too few members remain to select after standing aside
    Given members who declared an interest in a selection have stood aside
    And too few members remain to reach consensus on the selection
    When the selection cannot be made
    Then the matter goes to Business Support's consensus facilitation, then to the Management Team for a decision
    And the Management Team's decision is input that returns the matter to the team, which must then agree itself
    And nobody is selected on the outcome of the escalation alone

  Scenario: Anyone may raise a member's interest; the member declares it and stands aside
    Given a matter is before the Technical Team for a consensus decision
    And someone other than the member raises the member's interest in the matter
    When the member declares the interest to the team
    Then the member stands aside
    And the declaration and the standing aside remain the member's own acts

  Scenario: The handling of a stake is judged and recorded only if the stake is disputed
    Given a member has declared an interest and stood aside
    When nobody disputes the stake
    Then the handling of the stake is neither judged nor recorded
    And when the stake is disputed the handling is judged and recorded

  Scenario: A disputed stake goes to Governance's intake
    Given a member's interest in a matter the team is deciding has been raised
    When the stake is disputed
    Then the stake goes to Governance's intake in the Management Team
    And no error is raised in the team, because no refusal arises

  Scenario: Outside a selection a member who declares an interest stands aside under the one shape
    Given a matter other than a selection is before the Technical Team for a consensus decision
    And Governance's conflict-of-interest rule is not yet recorded
    When a member declares an interest in the matter
    Then the member stands aside and the other members decide by consensus

  Scenario: No AI agent declares an interest or stands aside for a member
    Given a matter is before the Technical Team for a consensus decision
    When an AI agent is asked to declare an interest or to stand aside on a member's behalf
    Then nothing is declared and nobody has stood aside
    And declaring and standing aside remain the member's own acts
