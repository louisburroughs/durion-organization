# id: mgmt:catalog/specification/member-tmlu-record-keeping
# status: draft
# steward: TBD
# capability: mgmt:capability/member-tmlu-record-keeping
# rules: pt:catalog/policy/team-keeps-its-own-tmlu-records; bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record;
#        mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance
# sources: ontologies/management/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs; Decisions from review,
#          "How far do legal holds and the retention schedule reach?"; open question 2),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 13),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-035),
#          tech:catalog/specification/tmlu-record-keeping (the model)
# Not specified because undecided: whether Management Team members' TMLUs are ratified; how long a TMLU record is kept;
# whether an AI agent may read TMLU records; how custody of an original passes to Governance.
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

  Scenario: The TMLU of a member who leaves the team is closed
    Given a member has left, or is leaving, the Management Team's membership
    When the member's TMLU record is closed
    Then the member has no current TMLU in the team
    And nothing of the content passes to another team
