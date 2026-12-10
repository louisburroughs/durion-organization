# id: pt:catalog/specification/tmlu-record-keeping
# status: draft
# steward: TBD
# capability: pt:capability/tmlu-record-keeping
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
# Not covered, because undecided: the retention period; who in the team may see a record; what becomes of a record when a member leaves;
# whether the team keeps a copy of an original it hands over; producing records for a case.
# See capabilities/tmlu-record-keeping.md.
Feature: TMLU record keeping

  # Second-register confirmation 2 (10 December 2026).
  Scenario: The original goes to Governance only when a termination case starts
    Given the team keeps the original of a member's TMLU in its own TMLU records
    When a termination case concerning the member starts and Governance asks for the original
    Then the team hands the original to Governance
    And the team records only the fact that it was handed over
    And no original is handed over while no termination case concerning the member has started

  Scenario: A member's negotiated TMLU is recorded in the team's own TMLU records
    Given a member of the Product Team and the team have negotiated the member's commitments
    And the team has agreed them by consensus, with the member as a decider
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
