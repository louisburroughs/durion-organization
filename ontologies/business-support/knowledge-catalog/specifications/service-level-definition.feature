# id: bss:catalog/specification/service-level-definition
# status: accepted
# version: 1.0.0
# steward: bss:role/service-catalog-owner
# capability: bss:capability/service-level-definition
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Service Management; Scope decisions, Funding),
#          ontologies/business-support/domain-models/context-map.md (design principle 2; section 2,
#          Service Management to Product Teams; section 4, Product Teams and Management Team),
#          ontologies/business-support/domain-models/journey-map.md (Periodic review of the method library and training offer, stages 2 to 4),
#          ontologies/business-support/knowledge-graph/graph.yaml (the capability's description and mode),
#          ontologies/management/domain-models/journey-map.md (Service agreement lifecycle, outcome),
#          ontologies/business-support/knowledge-catalog/glossary.md (Service level),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics
#          Enablement 13 and 14), ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 10),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-111 and
#          Q-051 (5), confirmed by The Board on 10 December 2026),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-046; R-09, The Board,
#          10 December 2026)
# rules: bss:catalog/policy/usage-is-not-a-basis-for-charging,
#        bss:catalog/policy/marketing-and-analytics-methods-and-training-only
# Limited to the journey bss:journey/method-library-review, stage 4, except the scenario on Technical Team
# drafts, which carries Shared Operations 10, and the last four, which carry Q-111 (any service) and bss3-046.
# Not covered, because undecided: what a service level promises and its values; what a retired method does to
# the offer's service level during its notice period; how teams are told of a change; whether the capacity
# planned in stage 3 binds the level; who sets a Technical Team service's level after the Technical Team drafts
# it. (Which role records a level without the provisional mark is settled: the Service catalog owner, R-09.)
# See Open questions in capabilities/service-level-definition.md.
Feature: Service level definition

  Scenario: The service levels of the reviewed offer are set and published with the service catalog
    Given the marketing and analytics methods and training have been reviewed
    And the method library review has been approved
    And capacity for the coming period has been planned
    And a service agreement is in force for the methods and training services
    When the Service catalog owner sets the service levels of the offer in step with that service agreement
    Then the service levels are published with the one service catalog
    And every team reads the same service levels for the offer

  Scenario: A service level out of step with the service agreement is not published
    Given a service agreement is in force for a methods and training service
    And a service level proposal for that service does not match the service agreement
    When the service levels of the offer are published
    Then the service level proposal is not published
    And changing the service agreement sits in Shared services management in the Management Team

  @proposed
  Scenario: AI analysis informs a service level and a person sets it
    Given a service level proposal has been prepared with AI analysis of past performance and demand
    When the service level is to be published
    Then it is published only once the Service catalog owner has set it
    And AI analysis alone sets no service level

  Scenario: A published service level is neither a charge nor a gate
    Given a service level is published for a methods and training service
    When a team reads it in the service catalog
    Then the service level states no charge to the team
    And the team needs nobody's approval to use the service
    And the service level describes what Business Support supplies, not the team's own marketing or analysis

  Scenario: A declined or pending method library review keeps the last published level
    Given a service level has been published for the method offer
    And the method library review of the coming period is declined or still pending
    When the service level of the method offer is to be updated
    Then no new level is set
    And the last published level of the method offer stays

  Scenario: A service level published before its service agreement is in force is marked provisional
    Given the method library review has been approved
    And no service agreement is in force yet for the method offer
    When the Service catalog owner sets the service level of the method offer
    Then the level is published with the service catalog marked provisional
    And it stays marked provisional until the service agreement is in force

  Scenario: A Technical Team service's levels are drafted by the Technical Team
    Given a Technical Team service is to be listed in the service catalog under a service agreement
    When its service levels are drafted
    Then the Technical Team drafts them as a party to the service agreement
    And they are published in the same service catalog as Business Support's service levels

  @proposed
  Scenario: Any service's level may be published provisional before its service agreement is in force
    Given a Business Support service, or a Technical Team service whose level the Technical Team has drafted, is listed in the service catalog
    And no service agreement is in force yet for that service
    When the Service catalog owner sets its service level
    Then the level is published with the service catalog marked provisional
    And it stays marked provisional until the service agreement is in force

  Scenario: A changed service agreement brings a provisional level into step with it
    Given a service level is published marked provisional
    When the service agreement for that service comes into force or changes
    Then a service level is proposed against the service agreement now in force
    And once the Service catalog owner sets it, it is recorded without the provisional mark
    And no new approval step is added

  Scenario: A first service agreement coming into force reaches the service level without anyone acting by hand
    Given a service level is published marked provisional
    And no service agreement has been in force for that service before
    When the first service agreement for that service is recorded in Shared services management
    Then the notice that the agreement is in force reaches the service level proposal
    And a service level is proposed against that agreement
    And the Service catalog owner marks the level agreed once it is in step with the agreement

  Scenario: A provisional service level makes nothing binding on a team
    Given a service level is published marked provisional
    When a team reads it in the service catalog
    Then the level describes the service offered
    And it makes no Technical Team method or tooling binding on the team
