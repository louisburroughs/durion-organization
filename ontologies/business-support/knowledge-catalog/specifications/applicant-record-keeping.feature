# id: bss:catalog/specification/applicant-record-keeping
# status: draft
# steward: TBD
# capability: bss:capability/applicant-record-keeping
# Roles named here are candidate roles from the graph; none is agreed.
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 2)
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
