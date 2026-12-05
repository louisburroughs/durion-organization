# id: bss:catalog/specification/tmlu-record-keeping
# status: draft
# steward: TBD
# capability: bss:capability/tmlu-record-keeping
# sources: ontologies/business-support/domain-models/domain-map.md (Responsibilities & TMLUs; Decisions from
#          review, "Who keeps TMLU records?", "How far do legal holds and the retention schedule reach?"),
#          ontologies/business-support/domain-models/journey-map.md (new-member-onboarding, stage 4;
#          team-records-retention-and-hold), ontologies/business-support/knowledge-graph/graph.yaml
#          (mode reason and relations of the capability), bss:catalog/contract/tmlu-negotiation
# rules: bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything,
#        bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
# Not covered, because undecided: whether the team agrees a TMLU by consensus before it is recorded; the
# retention period; who in the team may see a record; what closing a record does; custody of the original
# in a termination case; producing records for a case. See capabilities/tmlu-record-keeping.md.
Feature: TMLU record keeping

  Scenario: A new member's negotiated first TMLU is recorded in the team's own TMLU records
    Given a new member of the Business Support Team and the rest of the team have negotiated the member's commitments
    And the negotiated commitments have been passed on to be recorded
    When the Business Support TMLU record keeper has them recorded
    Then the commitments are held as the member's current TMLU in the team's own TMLU records
    And TMLU facilitation holds no record of them

  Scenario: The content of a TMLU stays in the team's own TMLU records
    Given a member has a current TMLU in the team's own TMLU records
    When another capability needs to know about the member's TMLU
    Then it learns only a fact about the record
    And it learns nothing of the commitments

  Scenario: A legal hold suspends the disposal of TMLU records
    Given a legal hold placed in Records management & retention covers TMLU records the team keeps
    And the Business Support TMLU record keeper has approved applying it to those records
    When disposal of one of those records is asked for
    Then the record is kept
    And it stays kept until the hold is lifted

  Scenario: A TMLU record is not disposed of before the retention schedule allows it
    Given the retention schedule sets no period for TMLU records, or the period has not passed
    When disposal of a TMLU record is asked for
    Then the record is kept
