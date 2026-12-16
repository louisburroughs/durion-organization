# id: bss:catalog/specification/tmlu-record-keeping
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-tmlu-record-keeper
# capability: bss:capability/tmlu-record-keeping
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Responsibilities & TMLUs; Decisions from
#          review, "Who keeps TMLU records?", "How far do legal holds and the retention schedule reach?"),
#          ontologies/business-support/domain-models/journey-map.md (new-member-onboarding, stage 5, stage 4 before open register 2, bss2-001;
#          team-records-retention-and-hold), ontologies/business-support/knowledge-graph/graph.yaml
#          (mode reason and relations of the capability), bss:catalog/contract/tmlu-negotiation;
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 5, Team Management 8,
#          Coaching & Advice 12); ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-118);
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-017, Board answer 8; bss2-060);
#          ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-17);
#          ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-05)
# rules: bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything,
#        bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
# Decided 7 December 2026 (steward survey, Team Management 5 and 8): a TMLU is agreed by consensus before it is
#          recorded; matching receives commitment facts only; evidence of delivered work goes to the record keeper.
# Decided 7 December 2026 (steward survey, Coaching & Advice 12): a legal hold needs no approval of the team's
#          TMLU steward or record keeper; Records management & retention sets the hold and the holder carries it out.
# Decided 10 December 2026 (The Board, open register 2, CONFIRMATIONS point 2): the team keeps its originals and
#          hands one to Governance only when a termination case concerning the member starts.
# Decided 10 December 2026 (The Board, open register 2 confirm-apply, BOARD-ANSWERS.md C-01 A with ROUND-3-OUTCOME.md
#          Q-036; ROUND-2-OUTCOME.md Q-033, confirmed): Employment & separation tells the team a case has started,
#          after the member, naming no grounds; the team keeps a marked copy of an original it hands over.
# Decided 11 December 2026 (The Board, open register 4, P-20 option A; FINAL-SET.md tech4-043): a TMLU record is
#          kept 3 years after the member leaves or a new TMLU replaces it, then disposed of with the approval of the
#          record keeper's role unless a legal hold applies; nobody keeps the record of their own TMLU.
# Not covered, because undecided: who in the team may see a record;
# what closing a record does; producing records for a case. See capabilities/tmlu-record-keeping.md.
Feature: TMLU record keeping

  Scenario: A new member's negotiated first TMLU is recorded in the team's own TMLU records
    Given a new member of the Business Support Team and the rest of the team have negotiated the member's commitments
    And the team has agreed the TMLU by consensus
    And the negotiated commitments have been passed on to be recorded
    When the Business Support TMLU record keeper has them recorded
    Then the commitments are held as the member's current TMLU in the team's own TMLU records
    And TMLU facilitation holds no record of them

  # Steward survey, Team Management 5 (7 December 2026); open register, bss-118 (9 December 2026). Conflict 20 applies
  # to the other teams, not to the Business Support Team's own records (The Board, answer 8, 10 December 2026).
  Scenario: A TMLU the team has not agreed by consensus is not recorded
    Given a member's commitments have been negotiated
    And the team has not agreed the TMLU by consensus (for a renegotiation, the member and the team)
    When the TMLU is to be recorded
    Then nothing is recorded as the member's TMLU
    And any current TMLU stands

  # Steward survey, Team Management 8 (7 December 2026); The Board, P-09 (10 December 2026).
  Scenario: Matching receives commitment facts only
    Given a member has a current TMLU in the team's own TMLU records
    When work-to-commitment matching asks for the member's commitments
    Then it receives only the member's capacity, availability and the names of the team responsibilities the member holds or covers
    And it receives nothing of the content of the TMLU, of what was committed or of how well

  # Open register 2, bss2-060 (10 December 2026).
  Scenario: An AI agent proposing matches reads commitment facts only
    Given an AI agent proposes matches in work-to-commitment matching
    When it reads a member's commitments
    Then it reads them only through the reading of commitment facts, under an access grant limited to that reading
    And it reads nothing of the content of the TMLU

  @proposed
  Scenario: The content of a TMLU stays in the team's own TMLU records
    Given a member has a current TMLU in the team's own TMLU records
    When another capability needs to know about the member's TMLU
    Then it learns only a fact about the record
    And it learns nothing of the commitments

  Scenario: A legal hold suspends the disposal of TMLU records
    Given a legal hold placed in Records management & retention covers TMLU records the team keeps
    When disposal of one of those records is asked for
    Then the record is kept
    And it stays kept until the hold is lifted

  # Steward survey, Coaching & Advice 12 (7 December 2026).
  Scenario: A legal hold needs no approval in the team
    Given Records management & retention tells the team that a legal hold covers TMLU records it keeps
    When the Business Support TMLU record keeper records the hold
    Then the hold is recorded as applied to those records
    And no approval of the team or of a role in it is asked for

  # The Board, P-20, option A (fourth open register, 11 December 2026; marked "needs evidence").
  Scenario: A TMLU record is not disposed of before the retention schedule allows it
    Given fewer than 3 years have passed since the member left the team or a new TMLU replaced the record
    When disposal of the TMLU record is asked for
    Then the record is kept

  # The Board, P-20, option A (fourth open register); P-44.
  Scenario: A TMLU record is disposed of three years after the member leaves or it is replaced
    Given 3 years have passed since the member left the team or a new TMLU replaced the record
    And no legal hold covers the record
    And the holder of the Business Support TMLU record keeper's role approves the disposal
    When the record is disposed of
    Then the record and any marked copy of its original are disposed of together

  # Fourth open register, tech4-043 (R-41 applied to every team); The Board, R-12.
  Scenario: Nobody keeps the record of their own TMLU
    Given the holder of the Business Support TMLU record keeper's role is the member a TMLU record concerns
    When that record is to be kept, held or disposed of
    Then the Corporate secretary covers it, or, if one person holds both roles, a member the team names by consensus
    And the team still keeps the record in its own TMLU records

  # The Board, open register 2, CONFIRMATIONS point 2, and confirm-apply C-01 A with Q-036 (10 December 2026).
  Scenario: The original goes to Governance when a termination case starts
    Given the team keeps the original of a member's TMLU
    And a termination case concerning the member has started
    And Employment & separation has told the team so, after telling the member, without stating the grounds
    When the original is asked for
    Then the team hands the original to Governance

  # Open register 2 confirm-apply, Q-033 (consented in round 2; confirmed by The Board, 10 December 2026).
  Scenario: The team keeps a marked copy of an original handed to Governance
    Given the team has handed the original of a member's TMLU to Governance for a termination case
    When the team's own TMLU records are updated
    Then they hold a copy of the original, marked as a copy
    And the record shows the fact and the date of the hand-over
    And the copy is never sent elsewhere or offered in place of the original

  # The Board, open register 2, CONFIRMATIONS point 2 (10 December 2026).
  Scenario: The original stays in the team while no termination case has started
    Given the team keeps the original of a member's TMLU
    And no termination case concerning the member has started
    When the original is asked for
    Then the original stays in the team
