# id: tech:catalog/specification/standard-billing-integration
# status: accepted
# version: 1.0.0
# steward: tech:role/component-maintainer
# capability: tech:capability/standard-billing-integration
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Reusable frameworks & components; purpose,
#          "Practices and tooling, not execution"; scope decisions "Billing" and "Production operations"),
#          ontologies/technical/domain-models/context-map.md (Product Teams, "frameworks, standard billing
#          integration"),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason),
#          ontologies/product-team/knowledge-catalog/contracts/billing-integration-operation.md (guarantee 4),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 10),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-048),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-029),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-19, bss4-073),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 9 and 15)
# rules: tech:catalog/policy/one-standard-billing-service-for-every-product,
#        tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/engineering-principles-architecture (EP-ARC-09, -10, -11)
# Not covered, because undecided: what is checked before a change is approved; whether and by when a Product
# Team must take a release, and how teams are told; whether work may start before the provider's contract is
# signed; what billing data other than card data the integration handles (P-19: Durion holds no card data); what follows a faulty release. See Open
# questions in capabilities/standard-billing-integration.md.
Feature: Standard billing integration

  Scenario: A change to the integration is released only once the Component maintainer has approved it
    Given a billing provider has been selected for every product in Component sourcing
    And a change to the standard billing integration has been drafted
    When the Component maintainer gives the release approval in Component maintenance and release
    Then a release of the integration containing the change is available to every Product Team for embedding
    And Standard billing integration gives no approval of its own

  Scenario: The integration is released through Component maintenance and release with one approval
    Given a change to the standard billing integration has been built and is ready for release
    When the release containing it is made
    Then it is released through Component maintenance and release
    And the Component maintainer gives the release approval once, in Component maintenance and release, and is not asked to approve it a second time
    And the released version is entered in the one register marked "required by policy"

  Scenario: A drafted change that is not approved is in no release
    Given a change to the standard billing integration has been drafted
    When the Component maintainer has not given the release approval
    Then no release contains the change
    And every product keeps the release it embeds

  Scenario: A declined change does not stand
    Given a change to the standard billing integration has been drafted
    When the Component maintainer declines it
    Then the change is in no release
    And the released integration is unchanged

  Scenario: The integration is provided to Product Teams and run by them
    Given a release of the standard billing integration is available
    When a Product Team embeds and runs it in its product
    Then the product changes only by the Product Team's own embedding of the release
    And the Technical Team embeds, deploys and runs nothing in the product
    And the Technical Team configures nothing in the billing service and collects no revenue

  Scenario: No integration is provided to a billing service other than the one standard billing service
    Given a standard billing service has been selected for every product
    When an integration to a different billing service is asked for one product
    Then no such integration is provided
    And the product embeds the standard billing integration
