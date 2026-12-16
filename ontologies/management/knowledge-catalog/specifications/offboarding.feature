# id: mgmt:catalog/specification/offboarding
# status: accepted
# version: 1.0.0
# steward: mgmt:role/employment-and-separation-officer
# capability: mgmt:capability/offboarding
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources, Employment & separation;
#          Decisions from review, "Where is a team member's resignation handled?"),
#          ontologies/management/knowledge-graph/graph.yaml (description; mode reason; edges to Payroll &
#          benefits, Workplace technology & support and the teams' Membership & hiring),
#          ontologies/management/domain-models/journey-map.md (collective-separation, stage 8),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2, 4;
#          Shared Operations 14; Strategy & Governance 8),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Management 15),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflicts 1, 2),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-05, mgmt4-065; mgmt4-010)
# rules: mgmt:catalog/invariant/only-management-ends-employment, mgmt:catalog/policy/employment-and-payroll-records-kept
# Not covered, because undecided: from whom a death reaches offboarding; what follows
# with the person for equipment that is not returned (only the 30-day overdue rule is covered); a close-out with pay, benefits or equipment outstanding; what the leaver
# signal carries beyond the person reference and the leaving date (mgmt5-009). No law on what is owed to a person who leaves is
# stated: it is not in the RAG.
# See Open questions in capabilities/offboarding.md.
Feature: Offboarding

  Scenario Outline: The employment of a person who leaves is closed out once a person approves it
    Given an employee is leaving by <way of leaving>
    And the ending of pay and benefits and the recovery of company equipment have been passed on
    When the Employment and separation officer approves the close-out
    Then the person's employment is closed out
    And the employment record is kept

    Examples:
      | way of leaving                               |
      | a resignation passed on by the member's team |
      | retirement                                   |
      | a termination that has been carried out      |
      | death                                        |

  @proposed
  Scenario: A close-out that has not been approved does not stand
    Given a close-out has been prepared for a person who is leaving
    When no person holding the accountable role has approved it
    Then the person's employment is not recorded as closed out

  Scenario: Pay, benefits and equipment are ended and recovered where they sit
    Given an employee is leaving
    When offboarding starts for that person
    Then the ending of the person's pay and benefits is passed to Payroll & benefits
    And the recovery of devices and the closing of accounts are asked of Workplace technology & support
    And offboarding itself pays nothing and recovers nothing

  Scenario: A resignation reaches offboarding from the member's own team
    Given a team member has resigned
    When the member's team passes the resignation on for the employment side
    Then offboarding starts for that person
    And the team's side of the resignation stays with the team

  Scenario Outline: Offboarding hands over final pay for every leaver
    Given an employee is leaving by <way of leaving>
    When offboarding starts for that person
    Then offboarding hands the final pay to Payroll & benefits
    And final pay is handed over once only, by offboarding
    And the leaver signal is given to joiner-and-leaver setup, which sends the one signal to Identity & access management

    Examples:
      | way of leaving                               |
      | a resignation passed on by the member's team |
      | retirement                                   |
      | a termination that has been carried out      |
      | death                                        |

  Scenario: A retirement follows the resignation route
    Given a team member is retiring
    When the retirement is handled
    Then it starts in the member's own team in Membership & hiring, as a resignation does
    And it is passed to Employment & separation for the employment side

  Scenario: A C-suite member's resignation starts in the member's team
    Given a member who holds a C-suite position resigns
    When the resignation is handled
    Then it starts in the member's own team in Membership & hiring and passes to Employment & separation
    And if the position is the CEO or CTO founder role, the resignation is also taken to the board through Governance

  Scenario: Exit feedback is asked before access is recovered
    Given an employee is leaving
    When offboarding gives the leaver signal
    Then the person has first been asked for exit feedback, which the person may decline
    And no exit feedback is collected as part of offboarding itself

  Scenario: Access is revoked when the departure takes effect and closures wait for the legal hold check
    Given an employee is leaving
    And the handover of the person's work is not finished
    When the departure takes effect
    Then the person's access is revoked at once
    And neither the handover nor the hold check delays the revocation
    And no account is closed, licence released or device wiped until the legal hold check clears
    And a sole-held account first goes into break-glass custody in Workplace technology & support

  Scenario: The leaver signal reaches Governance and signing authority is removed at once
    Given an employee who holds signing authority is leaving
    When offboarding gives the leaver signal
    Then the leaver signal also goes to Governance
    And the person's signing authority is removed at once

  Scenario Outline: The member's team learns of every departure from Employment & separation
    Given a team member is leaving by <way of leaving>
    When the departure is established
    Then the member's team is told the fact of the departure, never the reason
    And the team sends no leaver signal itself

    Examples:
      | way of leaving |
      | retirement     |
      | death          |

  Scenario: In a termination the team is told when the member is told
    Given a termination of a team member has been decided
    When the member has not yet been told
    Then the member's team is not told of the departure
    And the team is told when the member is told, never before

  Scenario: A team's removal of a member starts no offboarding
    Given a team has removed a member from the team
    And no termination of that person has been decided and carried out
    When offboarding is asked for on the removal alone
    Then no offboarding starts
    And the person is still an employee of Durion

  # The Board, P-05, mgmt4-065 and mgmt4-010, fourth open register (11 December 2026).
  Scenario: A device left pending too long comes back for a decision
    Given a leaver's device was recorded as not returned
    And its asset status was decided in Employment & separation as still pending
    When 30 calendar days have passed since it was recorded as not returned
    Then the device is flagged as overdue in Workplace technology & support and the asset status is asked for again in Employment & separation
    And the device stays locked remotely
    And recovered or written off is decided in Employment & separation
    And the asset status goes back as one fact carrying only the device id and the status
