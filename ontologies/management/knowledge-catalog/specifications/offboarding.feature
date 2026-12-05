# id: mgmt:catalog/specification/offboarding
# status: draft
# steward: TBD
# capability: mgmt:capability/offboarding
# sources: ontologies/management/domain-models/domain-map.md (Human Resources, Employment & separation;
#          Decisions from review, "Where is a team member's resignation handled?"),
#          ontologies/management/knowledge-graph/graph.yaml (description; mode reason; edges to Payroll &
#          benefits, Workplace technology & support and the teams' Membership & hiring),
#          ontologies/management/domain-models/journey-map.md (collective-separation, stage 8)
# rules: mgmt:catalog/invariant/only-management-ends-employment, mgmt:catalog/policy/employment-and-payroll-records-kept
# Not covered, because undecided: from whom a retirement or a death reaches offboarding; equipment
# that is not returned; a close-out with pay, benefits or equipment outstanding; what the person's
# team is told; which of offboarding and termination execution hands over final pay and gives the
# leaver signal. No law on what is owed to a person who leaves is stated: it is not in the RAG.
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

  Scenario: A team's removal of a member starts no offboarding
    Given a team has removed a member from the team
    And no termination of that person has been decided and carried out
    When offboarding is asked for on the removal alone
    Then no offboarding starts
    And the person is still an employee of Durion
