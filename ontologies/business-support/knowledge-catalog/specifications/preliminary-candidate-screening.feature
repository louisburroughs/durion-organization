# id: bss:catalog/specification/preliminary-candidate-screening
# status: accepted
# version: 1.0.0
# steward: bss:role/candidate-screener
# capability: bss:capability/preliminary-candidate-screening
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# Roles named here are roles from the graph, accepted in approval round 4a.
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 1 and 2; Team Management 2); ontologies/product-team/domain-models/decisions-steward-survey.md (Management 4)
# rules: bss:catalog/policy/screening-is-advisory, pt:catalog/policy/team-selects-its-own-members, pt:catalog/invariant/consensus-not-voting, mgmt:catalog/policy/hiring-within-corporate-procedures
Feature: Preliminary candidate screening
  Candidates are filtered at a team's request and the screened shortlist is
  handed back, with the reasons each candidate passed, for the team to decide.
  The hiring decision is the team's.

  Scenario: A team asks for screening and gets the result back
    Given a Product Team has an open role
    And the team has asked Business Support to screen candidates for it
    When the candidates for the role have been filtered
    Then the result is handed back to the requesting team
    And the hiring decision is made by the team

  Scenario: The requesting team receives the screened candidates with reasons
    Given a team has asked Business Support to screen candidates for its open role
    And the candidates for the role have been filtered
    When the screened candidates are handed over
    Then the requesting team holds the screened candidates
    And for each of them the reasons it passed the filter

  Scenario: Candidates put forward by a recruiting partner are screened with the rest
    Given a Product Team has asked Business Support to screen candidates for its open role
    And a recruiting partner the team has engaged sends a candidate shortlist
    When the shortlist is received in Candidate screening support
    Then the partner's candidates are filtered for the same role
    And the result handed back to the team covers them

  Scenario: Screening does not decide who is hired
    Given the result of a screening has been handed back to the requesting team
    When the team selects the person it will hire
    Then the selection is the team's own decision
    And Business Support has neither selected a candidate nor rejected one on the team's behalf

  Scenario: No request, no screening
    Given a Product Team has an open role
    And the team has not asked Business Support to screen candidates
    When the team runs its own hiring
    Then no screening is carried out for that role
    And the team does not need a screening result to make its hiring decision

  Scenario: Screening does not include a background check
    Given a team has asked for preliminary screening of its candidates
    When the candidates are screened
    Then no background check is carried out as part of the screening

  Scenario: The handover carries nothing from a background check
    Given a team has asked for preliminary screening of its candidates
    When the screened candidates are handed over with reasons
    Then no reason rests on a background check
    And no result of a background check is handed over

  Scenario: A screening request comes straight to Candidate screening support
    Given a team has an open role
    When the team asks Business Support to screen candidates for it
    Then the request is taken in by Candidate screening support
    And it does not pass through Service request intake

  Scenario: The delivered screening is recorded as usage without candidate data
    Given a team has asked for screening of its candidates
    When the screened candidates have been handed back to the team
    Then Service usage recording records that a screening was delivered to the team
    And the service desk holds no candidate data

  Scenario: Candidate screening support keeps the records the screening creates
    Given a team has asked for screening of its candidates
    When candidates are filtered and the result is handed back
    Then the applicant records the screening creates are held in Candidate screening support
    And Candidate screening support carries out Records management & retention's rules on them

  Scenario: Screening does not include a reference check
    Given a team has asked for preliminary screening of its candidates
    When the request asks for a reference check, or for the result of one with the shortlist
    Then no reference check is carried out as part of the screening
    And no result of a reference check is handed over
    And any reference check is left to the team's own selection

  Scenario: Screening starts only against checked criteria
    Given a team has asked for preliminary screening of its candidates
    And the screening criteria have been agreed with the team
    When screening is to start
    Then the criteria have been checked against the published hiring practices and US federal equal-employment rules
    And no candidate is filtered against criteria that have not been checked
