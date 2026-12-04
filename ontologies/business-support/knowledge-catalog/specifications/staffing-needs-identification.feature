# id: bss:catalog/specification/staffing-needs-identification
# status: draft
# steward: TBD
# capability: bss:capability/staffing-needs-identification
# rules: none of its own; the decision that follows is governed by pt:catalog/invariant/consensus-not-voting
#        (as the Business Support domain map and the operating model extend it to this team)
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Membership & hiring", "Consensus decisions & escalation");
#          ontologies/business-support/domain-models/journey-map.md ("Hiring a Business Support Team member", trigger and stages 1 and 2);
#          ontologies/business-support/knowledge-graph/graph.yaml (the capability's description, mode reason and relates_to edges; candidates)
# Not specified because undecided: what makes a shortfall a staffing need; a missing or out-of-date demand view;
#          a shortfall closed without a hire; how the company's workforce planning bears on the need.
#          See Open questions in capabilities/staffing-needs-identification.md.
Feature: Staffing needs identification
  Working out which skills and roles the team lacks, from service demand and members' commitments.

  Background:
    Given a view of the demand for the Business Support Team's services
    And a view of where the team's work exceeds its members' commitments

  Scenario: A staffing need is stated from demand and commitments
    When the skills and roles the team lacks are worked out from the two views
    And the Business Support membership coordinator approves the staffing need as drafted
    Then the staffing need states the skills and roles the team lacks
    And the staffing need is put to the team for its consensus decision

  Scenario: A drafted staffing need is not put to the team until a person approves it
    Given a staffing need has been drafted from the two views
    When the Business Support membership coordinator has not approved it
    Then the staffing need is not put to the team
    And nothing else changes

  Scenario: Stating a staffing need does not open a vacancy
    Given the staffing need has been put to the team
    When the team has not reached consensus on opening a vacancy
    Then no vacancy is defined or opened
    And the choice of what to do about the need remains the team's

  Scenario: A staffing need names skills and roles, not a person
    When a staffing need is stated
    Then it names the skills and roles the team lacks
    And it names no member and no candidate
