# id: pt:catalog/specification/tmlu-record-keeping
# status: accepted
# version: 1.0.0
# steward: pt:role/tmlu-steward
# capability: pt:capability/tmlu-record-keeping
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/domain-models/domain-map.md (Responsibilities & TMLUs; Decisions from
#          review, "How far do legal holds and the retention schedule reach?"),
#          ontologies/product-team/domain-models/journey-map.md (tmlu-agreement, stage 4;
#          tmlu-record-retention), ontologies/product-team/knowledge-graph/graph.yaml,
#          pt:catalog/contract/tmlu-negotiation
# rules: pt:catalog/policy/team-keeps-its-own-tmlu-records,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Decided 7 December 2026 (ontologies/product-team/domain-models/decisions-steward-survey.md, Management 8 and 9):
# a TMLU is recorded only after the team's consensus with the member as a decider; TMLU facilitation is told only
# the fact that a facilitated first TMLU was recorded.
# Decided 10 December 2026 (ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md, point 2):
# each team keeps its own originals; Governance receives an original only when a termination case starts, from the
# member's team, and the person covering the governance role stores it.
# Decided 10 December 2026 (open-register-2/confirm-apply: Q-033; Q-036 with The Board's answer C-01): the team keeps a
# copy marked as a copy; Employment & separation tells the team that a case has started, after the member has been
# told; Governance sends no routine request.
# Decided (open-register-3, P-44 and R-41): a copy is kept exactly as long as the record it belongs to and is
# disposed of with it.
# Not covered, because undecided: the record's own retention period; who in the team may see a record;
# what becomes of a record when a member leaves; producing records for a case.
# See capabilities/tmlu-record-keeping.md.
Feature: TMLU record keeping

  # Second-register confirmation 2; open-register-2 Q-036 and The Board's answer C-01 (10 December 2026).
  Scenario: The original goes to Governance only when a termination case starts
    Given the team keeps the original of a member's TMLU in its own TMLU records
    And a termination case concerning the member has started and the member has been told
    When Employment & separation tells the team that the case has started and the original is to go to Governance
    Then the team hands the original to Governance
    And the team records the fact and the date of the hand-over
    And no original is handed over while no termination case concerning the member has started

  # Open-register-2 Q-033 (10 December 2026).
  Scenario: The team keeps a marked copy of an original it hands over
    Given the team has handed a member's original TMLU to Governance for a termination case
    When the hand-over is recorded
    Then the team keeps a copy in its own TMLU records, marked as a copy
    And the copy is never sent elsewhere
    And the copy is never offered in place of the original

  Scenario: A member's negotiated TMLU is recorded in the team's own TMLU records
    Given a member of the Product Team and the team have negotiated the member's commitments
    And the team has agreed them by consensus and the member has agreed to them as a party
    And the negotiated commitments have been passed on to be recorded
    When the TMLU steward has them recorded
    Then the commitments are held as the member's current TMLU in the team's own TMLU records
    And no other team holds a record of them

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

  Scenario: A TMLU record is not disposed of before the retention schedule allows it
    Given the retention schedule sets no period for TMLU records, or the period has not passed
    When disposal of a TMLU record is asked for
    Then the record is kept

  # Steward survey, Management 8 (7 December 2026).
  Scenario: A TMLU is recorded only after the team's consensus
    Given a member and the team have negotiated the member's commitments, first or revised
    And the team has not agreed them by consensus
    When the TMLU steward asks for them to be recorded
    Then nothing is recorded as the member's TMLU
    And any current TMLU of the member stands

  # Steward survey, Management 9 (7 December 2026).
  Scenario: Business Support's TMLU facilitation is told only that a facilitated first TMLU was recorded
    Given Business Support's TMLU facilitation supported the negotiation of a member's first TMLU
    When the agreed first TMLU is recorded in the team's own TMLU records
    Then TMLU facilitation is told that the first TMLU has been recorded
    And it is told nothing of the TMLU's content
