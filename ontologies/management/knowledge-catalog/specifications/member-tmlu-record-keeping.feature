# id: mgmt:catalog/specification/member-tmlu-record-keeping
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-responsibilities-steward
# capability: mgmt:capability/member-tmlu-record-keeping
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/policy/team-keeps-its-own-tmlu-records; bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record;
#        mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance
# sources: ontologies/management/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs; Decisions from review,
#          "How far do legal holds and the retention schedule reach?"; open question 2),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 13),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-035),
#          tech:catalog/specification/tmlu-record-keeping (the model),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-064),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-065),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-001, Q-033),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-036; C-01)
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-29, P-44, R-17; The Board, 10 December 2026)
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-043: R-41 applies to every team)
# See Open questions in capabilities/member-tmlu-record-keeping.md.
Feature: Member TMLU record keeping
  Keeping the Management Team's own TMLU records current and held in the team, and carrying out the retention
  schedule and any legal hold on them.

  Scenario: An agreed TMLU is held in the team's own TMLU records
    Given the member and the team have agreed the member's TMLU
    When the TMLU is recorded
    Then it is held in the Management Team's own TMLU records as the member's current TMLU
    And Business Support holds no TMLU record

  Scenario: Nothing is recorded as a member's TMLU before it is agreed
    Given a member and the team have negotiated the member's commitments
    And the member and the team have not agreed the TMLU
    When the negotiated commitments are to be recorded as the member's TMLU
    Then nothing is recorded as the member's TMLU
    And the member's current TMLU, if there is one, stands

  Scenario: The content of a TMLU stays in the team's own records
    Given a member has a current TMLU in the Management Team's own TMLU records
    When another capability needs to know about the member's TMLU
    Then it learns only a fact about the record
    And it does not receive the content of the TMLU

  Scenario: A legal hold suspends the disposal of TMLU records
    Given Records management & retention has told the team that a legal hold covers TMLU records it keeps
    When one of those records would otherwise be disposed of
    Then the record is kept while the hold applies

  Scenario: A TMLU record is not disposed of before the retention schedule allows it
    Given the period the retention schedule sets for a TMLU record has not passed
    When disposal of the record is asked for
    Then the record is kept

  Scenario: A disposal is approved by a person before it takes effect
    Given the retention schedule allows a TMLU record to be disposed of and no legal hold covers it
    And a list of such records has been prepared with AI help
    When a person has not approved the disposal
    Then nothing is disposed of

  Scenario: Custody of the original passes to Governance only when a termination case opens
    Given a member has a current TMLU in the Management Team's own TMLU records
    And no termination case concerning the member has opened
    When the original is asked for
    Then nothing passes to Governance
    And the record stays in the team's own TMLU records

  # Open register mgmt2-065, amended by Board answer 10 (10 December 2026); second confirmation cycle, Q-036 and C-01.
  Scenario: The original passes to Governance when a termination case opens and the team keeps a copy
    Given a member has a current TMLU in the Management Team's own TMLU records
    And Employment & separation has told the team, after telling the member, that a termination case concerning the member has started
    When the original is handed over
    Then the original is kept in Governance, within the Management Team
    And the team keeps a copy and records only the fact of the hand-over

  # Third open register R-41; fourth open register tech4-043 (a), 11 December 2026.
  Scenario: The member concerned never keeps the original of their own TMLU
    Given a termination case concerning a member has started
    And that member holds the role keeping TMLU originals
    When the original is handed over
    Then the Corporate secretary covers the role and keeps the original
    And if one person holds both roles, the team names another member by consensus to keep it

  # Second confirmation cycle, Q-033 (10 December 2026).
  Scenario: The copy of a handed-over original is marked as a copy and stays in the team
    Given the team has handed a member's original TMLU to Governance for a termination case
    When the team's own TMLU records are read
    Then the team's copy is marked as a copy
    And the record shows the fact and date of the hand-over
    And the copy is never sent elsewhere or offered in place of the original

  Scenario: The original is never kept by the person it concerns
    Given a termination case has opened concerning a member who holds the governance role
    When the original is handed over
    Then the person newly covering the governance role collects and stores the original
    And the member it concerns does not keep it

  # Open register mgmt2-064 (10 December 2026).
  Scenario: An AI agent reads only the facts of a TMLU record
    Given an AI agent, with a person accountable, prepares a disposal list or a commitment match
    When it reads a member's TMLU record
    Then it reads only that a TMLU exists, its status and dates, whether it is closed, its retention status, any legal hold, and the member's capacity and availability
    And it does not read the content of the TMLU

  Scenario: The TMLU of a member who leaves the team is closed
    Given a member has left, or is leaving, the Management Team's membership
    When the member's TMLU record is closed
    Then the member has no current TMLU in the team
    And nothing of the content passes to another team

  # Third open register P-29 (mgmt3-073), The Board, 10 December 2026; needs evidence.
  Scenario: A TMLU record is kept three years after it closes or is replaced
    Given a member's TMLU record closed, or was replaced by a new TMLU, less than three years ago
    When disposal of the record is asked for
    Then the record is kept
    And once three years have passed it is disposed of only with a person's approval and only if no legal hold applies

  # Third open register P-44 (mgmt3-085), The Board, 10 December 2026.
  Scenario: The copy of an original is disposed of with its record
    Given the team keeps a marked copy of an original it handed to Governance
    When the TMLU record the copy belongs to is disposed of under the retention schedule and the hold check
    Then the copy is disposed of together with it
    And the copy is never kept longer or shorter than its record

  # The Board's role answer R-17 (mgmt3-094), 10 December 2026; a point to confirm for personal data.
  Scenario: Every Management Team member may read every member's TMLU
    Given a member has a current TMLU in the Management Team's own TMLU records
    When another member of the Management Team asks to read it
    Then the member may read its content inside the team's own records
    And nobody outside the team receives the content
