# id: pt:catalog/specification/conflict-of-interest-handling
# status: accepted
# version: 1.0.0
# steward: pt:role/consensus-facilitator
# capability: pt:capability/conflict-of-interest-handling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason),
#          ontologies/product-team/domain-models/context-map.md ("Code of conduct and conflict-of-interest
#          rule"), ontologies/product-team/domain-models/journey-map.md (consensus-decision, stage 2;
#          tmlu-agreement, stage 3), ontologies/management/domain-models/domain-map.md (Decisions from
#          review, "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?");
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Management other 18),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-099),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-27, P-40),
#          ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-24)
# rules: mgmt:catalog/policy/code-of-conduct-and-conflict-of-interest-rule-set-in-governance,
#        pt:catalog/invariant/consensus-not-voting
# Not covered, because undecided: the rest of the conflict-of-interest rule's content; an undeclared stake; a stake found after the decision. See
# capabilities/conflict-of-interest-handling.md.
Feature: Conflict of interest handling

  Background:
    Given a matter is before a Product Team for a consensus decision

  Scenario: A member's personal stake is known to the team before it decides
    Given a member has a personal stake in the matter
    When the member declares the stake
    Then the team knows of the stake before it decides the matter
    And the conflict-of-interest rule set in Governance is the rule applied to it

  Scenario: The team applies Governance's rule and sets none of its own
    When the team is asked to set or change the conflict-of-interest rule for its own decisions
    Then no rule of the team's own stands
    And the rule set in Governance is the one the team applies

  @proposed
  Scenario: A possible stake found by a check is not a declared interest
    Given a check of the matter against known stakes shows a member may have a stake in it
    When the member has not declared the stake
    Then the possible stake is put to the member and to the Consensus facilitator
    And nothing is recorded as the member's declared interest

  Scenario: Handling a stake does not replace consensus
    Given a member has declared a personal stake in the matter
    When the matter is decided
    Then it is a decision of the team only by consensus
    And no vote or tie-breaker settles it

  # Steward survey, Management other 18 (7 December 2026).
  Scenario: A member with a personal stake stands aside
    Given a member has declared a personal stake in the matter
    And the other members do not share the stake
    When the team decides the matter
    Then the member stands aside from the decision
    And the team decides by consensus without that member

  # Steward survey, Management other 18 (7 December 2026).
  Scenario: A decision every decider shares in goes ahead with every stake declared
    Given every member deciding the matter has a stake in it, as in a bonus allocation
    When every member has declared the stake
    Then the decision goes ahead by consensus
    And nobody stands aside for the shared stake

  # Open register, pt-099 (9 December 2026).
  Scenario: A candidate stands aside from the decision on their own selection
    Given a candidate is a member deciding the matter of their own selection
    When the team decides the selection
    Then the candidate stands aside from the decision

  # Open register, pt-099 (9 December 2026).
  Scenario: The member whose removal is decided declares the stake, stands aside and is heard first
    Given the team decides the removal of a member
    When the member declares the stake
    Then the member is heard first
    And the member stands aside from the decision

  # The Board, P-27 (third open register, 10 December 2026); K-24.
  Scenario: A member's own TMLU is a stake the member declares, and the member still agrees as a party
    Given the team agrees a member's own TMLU
    When the member takes part as a party to it
    Then the member declares the stake
    And the member does not count when the team consents on its side
    And the member still agrees or declines as a party to the TMLU
    And no member is barred from a TMLU they are party to
