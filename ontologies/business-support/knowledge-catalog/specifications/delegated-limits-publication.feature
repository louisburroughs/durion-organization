# id: bss:catalog/specification/delegated-limits-publication
# status: accepted
# version: 1.0.0
# steward: bss:role/service-catalog-owner
# capability: bss:capability/delegated-limits-publication
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Service Management; Decisions from
#          review, "Who sets the limits ..." and "Is there a separate delegated limit for service
#          credits and refunds?"),
#          ontologies/business-support/domain-models/context-map.md (section 4, Management Team, row
#          "limits: outside buying, signature, pricing"; design principle 2),
#          ontologies/business-support/domain-models/journey-map.md (Contract from request to
#          signature, stage 6),
#          ontologies/business-support/knowledge-graph/graph.yaml (description and reason for the mode)
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-05, The Board,
#          10 December 2026),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 5),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 7),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10)
# rules: bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
# Not covered, because undecided: a limit that has no value (none is defined yet); the check of
# explanatory wording; how those who rely on a limit are told of a change; a "spending" limit; which
# route binds when the catalog and the Management Team's own notice to a team differ.
# See Open questions in capabilities/delegated-limits-publication.md.
Feature: Delegated limits publication

  Scenario: A limit the Management Team has set is published in the service catalog as it was set
    Given the Management Team has set the delegated signature limit
    When the limit is published
    Then the published limits in the service catalog show the delegated signature limit as the Management Team set it
    And it is published in the one service catalog every team uses

  Scenario: The delegated signature limit is there to read when a contract is checked against it
    Given the delegated signature limit has been published in the service catalog
    When the Delegated contract signatory checks a negotiated contract against the delegated signature limit
    Then the published delegated signature limit is available to read
    And reading it needs nobody's approval
    And the publication decides nothing about whether the contract is within the limit or who signs it

  Scenario: Business Support does not set, change or waive a limit
    Given the Management Team has set the delegated limits
    When Business Support is asked to set, change or waive a limit
    Then no limit is set, changed or waived by Business Support
    And the published limits stay as the Management Team set them

  Scenario: Each limit's one check reads the value published in the service catalog
    Given the Management Team has set the outside-buying limit
    And the limit has been published in the service catalog
    When a team's planned purchase is checked against the outside-buying limit
    Then the one check for that limit reads the published value
    And Delegated limits publication holds no check of its own
    And a purchase above the limit may be planned by the team and is decided by the Management Team

  Scenario: No separate limit is published for service credits and refunds
    Given the Management Team has set the team pricing limit
    When a separate limit for service credits and refunds is asked for
    Then no separate limit is published
    And service credits and refunds fall under the published team pricing limit

  Scenario: Business Support buys outside help within the one outside-buying limit
    Given the Management Team has set the outside-buying limit
    When a separate limit for Business Support's own buying of outside help or an outside training programme is asked for
    Then no separate limit is published
    And Business Support's purchase is checked against the same published outside-buying limit as every other team's
    And a purchase above that limit follows the above-limit route
