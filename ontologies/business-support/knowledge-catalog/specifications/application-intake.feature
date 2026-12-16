# id: bss:catalog/specification/application-intake
# status: accepted
# version: 1.0.0
# steward: bss:role/candidate-screener
# capability: bss:capability/application-intake
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# Roles named here are roles from the graph, accepted in approval round 4a.
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 1)
# rules: bss:catalog/policy/screening-is-advisory,
#        mgmt:catalog/policy/hiring-within-corporate-procedures
Feature: Application intake
  Applications from candidates and shortlists from recruiting partners are
  received for a team's open role. Intake makes no judgement about a candidate.

  Scenario: A candidate's application is received for a team's open role
    Given a team has an open role
    When a candidate's application for that role arrives in Candidate screening support
    Then the application is filed against that role
    And it is held in Candidate screening support, not in this repository

  Scenario: A recruiting partner's shortlist is received for the same role
    Given a team has an open role
    And a recruiting partner the team has engaged sends a candidate shortlist for it
    When the shortlist arrives in Candidate screening support
    Then the partner's candidates are filed against the same role as the direct applications
    And the shortlist is recorded as coming from that partner

  Scenario: Intake does not filter or decide
    Given applications and a candidate shortlist have been received for a team's open role
    When they have been filed against the role
    Then no candidate has been filtered out, selected or rejected by the intake
    And the hiring decision remains the team's

  Scenario: Intake runs for every open role of the Business Support Team
    Given the Business Support Team has an open role
    And the team has not asked for its candidates to be screened
    When the first application for that role arrives in Candidate screening support
    Then the application is filed against that role
    And the applicant record for the role starts with it
    And no screening is carried out unless the team asks for it
