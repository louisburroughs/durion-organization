# id: mgmt:catalog/specification/responsibility-coverage-review
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-responsibilities-steward
# capability: mgmt:capability/responsibility-coverage-review
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description, mode reason and relations; a proposal),
#          ontologies/management/domain-models/journey-map.md (mgmt-member-hiring stage 1; mgmt-responsibility-coverage-cycle stages 1, 2 and 5),
#          ontologies/management/domain-models/domain-map.md (Team Management; Decisions from review, 5 December 2026),
#          ontologies/management/domain-models/decisions-steward-survey.md (Team Management 6)
# rules: none of its own; the decisions of 5 December 2026 (the need is not a consensus decision of its own; the review is a
#        deliberate difference at the need stage)
# Not covered, because undecided: when a member counts as overcommitted (no measure); how often the review is made; which
# role proposes a finding; who confirms a finding that names no member; a member who does not confirm a finding; whether a
# missing deputy is a finding.
# See Open questions in capabilities/responsibility-coverage-review.md.
Feature: Responsibility coverage review
  Checking periodically that every Management Team subdomain has a member responsible for it
  and that no member is overcommitted.

  Background:
    Given an allocation of responsibilities among the Management Team's members exists

  Scenario: A subdomain with no responsible member is found
    Given a Management Team subdomain has no member responsible for it
    When the coverage is reviewed in Responsibilities & TMLUs
    Then a coverage finding names that subdomain as uncovered
    And the coverage finding names no person

  Scenario: A finding stands only when the member concerned confirms it
    Given a coverage finding has been proposed in Responsibilities & TMLUs
    And the member the finding concerns has not confirmed it
    When the findings of the review are to be passed on
    Then the unconfirmed coverage finding is not passed on
    And no consensus of the team is asked for the finding

  Scenario: A confirmed gap goes to Responsibility allocation first
    Given a confirmed coverage finding names a gap
    When the review ends
    Then the gap is passed to Responsibility allocation
    And it is not passed to Membership & hiring by the review

  Scenario: A gap reallocation has not closed goes to Membership & hiring and decides nothing
    Given a confirmed gap has been taken to Responsibility allocation
    And reallocation has not closed it
    When the gap goes on
    Then it is passed to the Management Team membership steward in Membership & hiring
    And no membership need is stated by the review
    And no vacancy is opened by the review

  Scenario: The review changes no allocation
    Given a confirmed coverage finding names an uncovered subdomain
    When the review ends
    Then no responsibility is reallocated by the review
    And the finding is passed to Responsibility allocation, where the team reallocates by consensus
