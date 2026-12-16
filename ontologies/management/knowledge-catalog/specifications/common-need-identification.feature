# id: mgmt:catalog/specification/common-need-identification
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-membership-steward
# capability: mgmt:capability/common-need-identification
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: none of its own; the decision on opening a vacancy (stage 3, after the budget check) is governed by
#        pt:catalog/invariant/consensus-not-voting. The need is not a consensus decision of its own (decision of 5 December 2026).
# sources: ontologies/management/domain-models/journey-map.md ("Common journey shapes", stage 1);
#          bss:catalog/specification/staffing-needs-identification (the only filler with a specification);
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 4 and 5 December 2026);
#          ontologies/management/domain-models/decisions-steward-survey.md (Team Management 15)
# A slot: written once for "the team"; each team's filler adds only bindings and recorded differences.
# Not specified because undecided: what makes a gap a membership need; missing or out-of-date views;
#          a gap closed without a hire; how workforce planning bears on the need. See the entry's Differences and
#          Open questions.
Feature: Need identification (common)
  The team works out that it needs a new member and what the member is needed for.

  Background:
    Given a team
    And the team's views of its work, its responsibilities and its members' commitments

  Scenario: A membership need is stated
    When what the team lacks is worked out from those views
    Then the membership need states what the team lacks and what a new member is needed for
    And the membership need goes to the check of the planned hire against the team budget

  Scenario: No role approves a stated membership need
    Given a membership need has been stated
    And the team is the Management Team, the Business Support Team or the Technical Team
    When it goes on
    Then it goes straight to the team's own check of the planned hire against the team budget
    And no role approves it first

  Scenario: Stating a membership need does not open a vacancy
    Given a membership need has been stated
    When the team has not reached consensus on opening a vacancy for it
    Then no vacancy is defined or opened
    And the choice of what to do about the need remains the team's

  Scenario: A membership need names no person
    When a membership need is stated
    Then it names skills, roles or responsibilities
    And it names no member and no candidate
