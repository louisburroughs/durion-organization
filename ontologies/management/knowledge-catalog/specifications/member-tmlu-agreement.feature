# id: mgmt:catalog/specification/member-tmlu-agreement
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-responsibilities-steward
# capability: mgmt:capability/member-tmlu-agreement
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs;
#          Decisions from review, "Who owns the TMLU procedures?"; Responsibilities confirmed in review;
#          open question 2), ontologies/management/knowledge-graph/graph.yaml (mode and mode reason, candidates),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 13),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-001),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-013, mgmt3-060, P-27)
# rules: mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance, pt:catalog/policy/team-keeps-its-own-tmlu-records,
#        bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
# Management Team members have TMLUs, agreed by consensus (Coaching & Advice 13). The scenario on a proposal
# not yet ratified was removed with mgmt.undecided.management-tmlu-not-ratified (second confirmation cycle,
# Q-001, 10 December 2026).
# Not covered, because undecided: what the TMLU procedures require;
# how often a TMLU is reviewed. See Open questions in capabilities/member-tmlu-agreement.md.
Feature: Member TMLU agreement

  Scenario: A member's TMLU is agreed between the member and the team
    Given the person is a member of the Management Team
    When the member and the rest of the team negotiate the member's commitments
    Then the member has an agreed TMLU
    And the TMLU follows the same TMLU framework as every other team's

  Scenario: The agreed TMLU stays with the team
    Given a Management Team member has an agreed TMLU
    When somebody outside the team's own TMLU records asks what the TMLU says
    Then the content of the TMLU is not given
    And the original is held in Governance only for a case that leads to termination

  Scenario: An AI agent drafts and flags, and commits nobody
    Given a draft of a member's commitments has been prepared with the help of AI
    When the draft is put to the member and the rest of the team
    Then the draft binds nobody
    And only what the member and the team themselves agree becomes the member's TMLU

  # Third open register mgmt3-013 (Coaching & Advice 13), 10 December 2026.
  Scenario: A TMLU stands only on the team's consensus
    Given the member and the rest of the team have negotiated the member's commitments
    And the team has not reached consensus on them
    When the member's TMLU is to be recorded as agreed
    Then nothing stands as the member's TMLU

  # Third open register mgmt3-060, 10 December 2026.
  Scenario: The agreed TMLU names the procedures version in force when the negotiation opened
    Given a negotiation of a member's TMLU opened while a version of the TMLU procedures was in force
    When the member's TMLU is recorded as agreed
    Then the record names the version of the TMLU procedures in force when the negotiation opened

  # Third open register P-27 (mgmt3-071), The Board, 10 December 2026; needs evidence.
  Scenario: The member does not count in the team's consent on the member's own TMLU
    Given the team decides on a member's own TMLU
    When the team seeks consensus on its side of the agreement
    Then the member declares the stake and may give facts and views
    And the member does not count in the team's consent on its side
    And the member still agrees or declines as a party
