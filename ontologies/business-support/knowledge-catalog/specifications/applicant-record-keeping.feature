# id: bss:catalog/specification/applicant-record-keeping
# status: accepted
# version: 1.0.0
# steward: bss:role/candidate-screener
# capability: bss:capability/applicant-record-keeping
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# Roles named here are roles from the graph, accepted in approval round 4a.
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 2; Team Management 1); ontologies/product-team/domain-models/decisions-steward-survey.md (Management 3)
# rules: bss:catalog/policy/access-follows-access-policy,
#        bss:catalog/policy/screening-is-advisory
Feature: Applicant record keeping
  For each role a team asks to have screened, the record of the applications
  received, the screening steps taken and their outcomes is kept in Candidate
  screening support, outside this repository.

  Scenario: The record of a screened role covers applications, steps and outcomes
    Given a team has asked Business Support to screen candidates for its open role
    When applications are received, candidates are filtered and the screened candidates are handed over
    Then the applicant record for that role shows the applications received
    And the screening steps taken and their outcomes
    And the record is held in Candidate screening support, not in this repository

  Scenario: Partner-sourced applications are recorded with their origin
    Given a recruiting partner the team has engaged has sent a candidate shortlist for the role
    When the shortlist is received
    Then the applicant record shows the partner's candidates
    And that they came from that partner

  @proposed
  Scenario: The requesting team sees the record for its own role only
    Given an applicant record is kept for a role a team asked to have screened
    When the requesting team asks to see the record
    Then it sees the record for its own role
    And it does not see the record of another team's role

  Scenario: Records of candidates not hired pass to retention and disposal
    Given an applicant record is kept for a role a team asked to have screened
    When the team's hiring for that role has ended
    Then the records of the candidates who were not hired are kept under the retention schedule
    And they are disposed of under non-hire record disposal, not by this capability

  Scenario: A record under a legal hold stays available
    Given a legal hold covers the applicant record of a role
    When the record is asked for under the hold
    Then the record is still kept and can be produced

  Scenario: Candidate screening support holds the record and carries out the retention rules
    Given an applicant record is kept for a role a team asked to have screened
    When Records management & retention's retention schedule applies to the record
    Then Candidate screening support carries out the rule as the record's holder
    And the record is not moved to a restricted repository held by Records management & retention

  Scenario: The record of a Business Support Team role starts at the first application
    Given the Business Support Team has an open role
    And the team has not asked for its candidates to be screened
    When the first application for the role is received
    Then an applicant record for that role is kept in Candidate screening support from that application

  Scenario: The selected person's record goes to Human Resources on the team's hand-over notice
    Given an applicant record is kept for a team's open role
    And the team has selected the person it will hire
    When the team's notice that it has handed the selected person over arrives
    Then the selected person's applicant record is transferred from Candidate screening support directly to Human Resources
    And the team's hand-over itself carries no applicant record
