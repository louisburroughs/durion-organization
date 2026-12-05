# id: mgmt:catalog/specification/common-need-identification
# status: draft
# steward: TBD
# capability: mgmt:capability/common-need-identification
# rules: none of its own; the decision that follows is governed by pt:catalog/invariant/consensus-not-voting
# sources: ontologies/management/domain-models/journey-map.md ("Common journey shapes", stage 1);
#          bss:catalog/specification/staffing-needs-identification (the only filler with a specification);
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 4 and 5 December 2026)
# A slot: written once for "the team"; each team's filler adds only bindings and recorded differences.
# Not specified because undecided: what makes a gap a membership need; missing or out-of-date views;
#          a gap closed without a hire; how workforce planning bears on the need; approval of the drafted
#          need by the accountable role (one team's version only). See the entry's Differences and Open questions.
Feature: Need identification (common)
  The team works out that it needs a new member and what the member is needed for.

  Background:
    Given a team
    And the team's views of its work, its responsibilities and its members' commitments

  Scenario: A membership need is stated
    When what the team lacks is worked out from those views
    Then the membership need states what the team lacks and what a new member is needed for
    And the membership need is put to the team for its consensus decision

  Scenario: Stating a membership need does not open a vacancy
    Given the membership need has been put to the team
    When the team has not reached consensus on it
    Then no vacancy is defined or opened
    And the choice of what to do about the need remains the team's

  Scenario: A membership need names no person
    When a membership need is stated
    Then it names skills, roles or responsibilities
    And it names no member and no candidate
