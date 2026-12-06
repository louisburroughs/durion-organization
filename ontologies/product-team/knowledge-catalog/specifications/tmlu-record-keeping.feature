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
# Not covered, because undecided: whether the team agrees a TMLU by consensus before it is recorded; the
# retention period; who in the team may see a record; what becomes of a record when a member leaves;
# custody of the original in a termination case; producing records for a case.
# See capabilities/tmlu-record-keeping.md.
Feature: TMLU record keeping

  Scenario: A member's negotiated TMLU is recorded in the team's own TMLU records
    Given a member of the Product Team and the team have negotiated the member's commitments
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
