# id: bss:catalog/specification/staffing-needs-identification
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-membership-coordinator
# capability: bss:capability/staffing-needs-identification
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: none of its own; the decision on opening a vacancy (stage 3, after the budget check) is governed by
#        pt:catalog/invariant/consensus-not-voting (as the Business Support domain map and the operating model extend it
#        to this team). The need is not a consensus decision of its own (decision of 5 December 2026).
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Membership & hiring", "Consensus decisions & escalation");
#          ontologies/business-support/domain-models/journey-map.md ("Hiring a Business Support Team member", trigger and stages 1 to 3);
#          ontologies/business-support/knowledge-graph/graph.yaml (the capability's description, mode reason and relates_to edges; candidates);
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 5 December 2026);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4);
#          ontologies/management/domain-models/decisions-steward-survey.md (Team Management 15, Human Resources 15)
# Decided 7 December 2026 (steward survey, Team Management 4): a named role drafts and confirms the record's wording;
#          the membership coordinator's confirmation of the drafted need is of its wording, not an approval for the team.
# Decided 7 December 2026 (Management steward survey, Team Management 15): no role approves a drafted membership need;
#          a stated need goes straight to the team's own budget check, in every team.
# Decided 7 December 2026 (Management steward survey, Human Resources 15): the people strategy and workforce plan inform
#          teams and bind none.
# Not specified because undecided: what makes a shortfall a staffing need; a missing or out-of-date demand view;
#          a shortfall closed without a hire.
#          See Open questions in capabilities/staffing-needs-identification.md.
# Decided 5 December 2026: the stated need goes to the team's own budget check; the only consensus before selection
#          is the consensus to open the vacancy, after that check.
Feature: Staffing needs identification
  Working out which skills and roles the team lacks, from service demand and members' commitments.

  Background:
    Given a view of the demand for the Business Support Team's services
    And a view of where the team's work exceeds its members' commitments

  Scenario: A staffing need is stated from demand and commitments
    When the skills and roles the team lacks are worked out from the two views
    And the Business Support membership coordinator confirms the wording of the staffing need as drafted
    Then the staffing need states the skills and roles the team lacks
    And the staffing need goes to the check of the planned hire against the team budget
    And no separate approval or consensus on the need is asked for

  Scenario: A drafted staffing need is not passed on until a person confirms its wording
    Given a staffing need has been drafted from the two views
    When the Business Support membership coordinator has not confirmed its wording
    Then the staffing need is not passed on to the budget check
    And nothing else changes

  # Management steward survey, Team Management 15 (7 December 2026).
  Scenario: No role approves a stated staffing need
    Given a staffing need has been stated, its wording confirmed
    When it is passed on
    Then it goes straight to the team's own budget check
    And no role approves the need and no role can stop it from reaching the check
    And declining a draft's wording does not stop a member from stating the need

  # Management steward survey, Human Resources 15 (7 December 2026).
  Scenario: The company's workforce plan informs the need and binds it to nothing
    Given the company's people strategy and workforce plan
    When the team works out the skills and roles it lacks
    Then the plan may inform the staffing need
    And a need that differs from the plan is stated all the same

  Scenario: Stating a staffing need does not open a vacancy
    Given a staffing need has been stated
    When the team has not reached consensus on opening a vacancy for it
    Then no vacancy is defined or opened
    And the choice of what to do about the need remains the team's

  Scenario: A staffing need names skills and roles, not a person
    When a staffing need is stated
    Then it names the skills and roles the team lacks
    And it names no member and no candidate
