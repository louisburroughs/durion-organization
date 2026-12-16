# id: tech:catalog/specification/tmlu-record-keeping
# status: accepted
# version: 1.0.0
# steward: tech:role/tmlu-steward
# capability: tech:capability/tmlu-record-keeping
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/policy/team-keeps-its-own-tmlu-records; bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs;
#          Decisions from review, "How far do legal holds and the retention schedule reach?"),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and relations of the capability),
#          ontologies/technical/domain-models/journey-map.md (first-tmlu-agreement stage 4;
#          transfer-to-product-team stage 5; team-records-retention-and-hold),
#          tech:catalog/contract/tmlu-negotiation (guarantee 2),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 1, 9 and 10;
#          Talent Development 4 and other 12),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 12),
#          ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (2 and 16),
#          ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-24); P-44;
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 20)
# Not specified because undecided: whether each revision restarts the retention period (P-24 sets 3 years, draft); how a hold or a disposal is confirmed to
# Records management. See Open questions in capabilities/tmlu-record-keeping.md.
Feature: TMLU record keeping
  Keeping the Technical Team's own TMLU records current and accessible to the team, and carrying out the
  retention schedule and any legal hold on them.

  Scenario: An agreed TMLU is held in the team's own TMLU records
    Given the member and the affected colleagues have agreed a member's TMLU
    When the TMLU is recorded
    Then it is held in the Technical Team's own TMLU records as the member's current TMLU
    And no whole-team consensus was needed for it
    And Business Support holds no TMLU record

  Scenario: Nothing is recorded as a member's TMLU before the team has agreed it
    Given a member and the team have negotiated the member's commitments
    And the member and the affected colleagues have not agreed the TMLU
    When the negotiated commitments are to be recorded as the member's TMLU
    Then nothing is recorded as the member's TMLU
    And the member's current TMLU, if there is one, stands

  Scenario: The content of a TMLU stays in the team's own records
    Given a member has a current TMLU in the Technical Team's own TMLU records
    When another capability needs to know about the member's TMLU
    Then it learns only a fact about the record
    And it does not receive the content of the TMLU

  Scenario: A legal hold suspends the disposal of TMLU records
    Given Records management & retention has told the team that a legal hold covers TMLU records it keeps
    When one of those records would otherwise be disposed of
    Then the record is kept while the hold applies

  Scenario: A legal hold needs no approval from the TMLU steward
    Given Records management & retention has told the team that a legal hold covers TMLU records it keeps
    When the hold is applied to the team's TMLU records
    Then the holder carries it out
    And no approval from the TMLU steward is needed

  Scenario: A TMLU record is not disposed of before the retention schedule allows it
    Given the period the retention schedule sets for a TMLU record has not passed
    When disposal of the record is asked for
    Then the record is kept

  Scenario: A first TMLU is recorded before the TMLU procedures are in force
    Given no TMLU procedures are in force
    And the member and the affected colleagues have agreed the member's first TMLU
    When the TMLU is recorded
    Then it is held in the team's own TMLU records as the member's current TMLU
    And it stands until it is reviewed against the procedures at its next review

  Scenario: Custody of the original passes to Governance when a termination case opens
    Given a member has a current TMLU in the Technical Team's own TMLU records
    And Employment & separation has told the team that a termination case concerning the member has started, after telling the member
    When the team hands over the original
    Then the team sends the original to Governance
    And the person covering the governance role stores it
    And the team keeps a copy in its own TMLU records, marked as a copy, with the fact and date of the hand-over
    And the copy is never sent elsewhere or offered in place of the original

  Scenario: No original passes to Governance without a termination case
    Given a member has a current TMLU in the Technical Team's own TMLU records
    And no termination case concerning the member has opened
    When the original is asked for
    Then nothing passes to Governance
    And the record stays in the team's own TMLU records

  Scenario: Only the member, the affected colleagues and the record holder read a TMLU
    Given a member has a current TMLU in the Technical Team's own TMLU records
    And another member of the team is neither that member nor an affected colleague, and does not hold the TMLU record
    When that other member asks for the content of the TMLU
    Then nothing of the content is given
    And only a fact about the record may be given

  Scenario: No AI agent reads TMLU content for gap and dependency analysis
    Given a member has a current TMLU in the Technical Team's own TMLU records
    When an AI agent asks for the content of the TMLU for the team's gap and dependency analysis
    Then nothing of the content is given
    And only a fact about the record may be given

  Scenario: The TMLU of a member who transfers out is closed before the outcome is reported
    Given a member is transferring out of the Technical Team
    And the membership change is recorded
    When the member's TMLU record is closed
    Then the member's Technical Team TMLU ends
    And the record stays closed in the team's own TMLU records
    And nothing of it passes to the receiving team, which negotiates a new TMLU with the member
    And Advancement and transfer reporting is told only that the TMLU is closed, before the outcome is reported
