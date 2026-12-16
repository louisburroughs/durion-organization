# id: tech:catalog/specification/component-maintenance-and-release
# status: accepted
# version: 1.0.0
# steward: tech:role/component-maintainer
# capability: tech:capability/component-maintenance-and-release
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/domain-models/domain-map.md (Reusable frameworks & components; purpose,
#          "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision
#          "Production operations"),
#          ontologies/technical/domain-models/context-map.md (Product Teams, "frameworks, standard billing
#          integration"),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate description, mode and reason),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 10;
#          AI & Agent Engineering 1 and 8),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-048),
#          ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16; Q-122)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/one-standard-billing-service-for-every-product,
#        tech:catalog/policy/engineering-principles-architecture (EP-ARC-08),
#        tech:catalog/policy/engineering-principles-security (EP-SEC-03, EP-SEC-12)
# Not covered, because undecided: what is checked before a release is approved; what a version means and how long an earlier
# release stays available; how adopting teams are told of a release and whether a team must ever take one;
# planned retirement. See Open questions in
# capabilities/component-maintenance-and-release.md.
Feature: Component maintenance and release

  Scenario: A release of a shared component is available only once the Component maintainer has approved it
    Given a shared component is in the maintained reusable set
    And a release of the component has been drafted
    When the Component maintainer approves the release
    Then the release is available to every Product Team for embedding
    And the release is identified by its own version

  Scenario: A drafted release that is not approved is not available
    Given a release of a shared component has been drafted
    When the Component maintainer has not approved it
    Then the release is available to no team
    And every product keeps the release it embeds

  Scenario: A declined release does not stand
    Given a release of a shared component has been drafted
    When the Component maintainer declines it
    Then the release is available to no team
    And the releases already available are unchanged

  Scenario: Shared components are provided to Product Teams and run by them
    Given a release of a shared component is available
    When a Product Team embeds it in its product
    Then the product changes only by the Product Team's own embedding of the release
    And the Technical Team embeds, deploys and runs nothing in the product

  Scenario: A release binds no team
    Given a release of a shared component is available
    And no approved standard requires the component
    When a Product Team does not embed the release
    Then nothing is required of the Product Team by the release
    And the release stays available

  Scenario: The standard billing integration is released here with one approval
    Given a change to the standard billing integration has been built in Standard billing integration
    When the release containing it is made
    Then it is released through Component maintenance and release
    And the Component maintainer gives the one approval here, as the release approval
    And Standard billing integration gives no approval of its own
    And the Component maintainer is not asked to approve it a second time

  Scenario: The design system is released here after its design quality is checked
    Given Design system maintenance has prepared a release of the design system and checked its design quality
    When the release is to be made
    Then the Component maintainer gives the release approval here
    And the design system is released through Component maintenance and release

  Scenario: Tooling that products do not embed is released by the domain that builds it
    Given a tool that products do not embed has been built in another Technical Team domain
    When its release is asked for here
    Then it is not released here
    And the owning capability in the domain that builds it approves the build and the release

  Scenario: An AI & Agent Engineering item agreed to be a shared component is released here
    Given the team has agreed that an AI & Agent Engineering item is a shared component products embed
    And the item has been taken into the maintained reusable set
    When a release of it is drafted
    Then it is released through Component maintenance and release

  Scenario: Every released version is entered in the one register
    Given the Component maintainer has approved a release
    When the release is made available
    Then the released version is entered in the recommendation and adoption register

  # Q-122 (billing-integration fold), open register 2 confirmation apply, confirmed by The Board on 10 December 2026.
  Scenario: A release of the standard billing integration gives Product Teams one event
    Given the Component maintainer has approved a release of the standard billing integration
    When the release is made available
    Then Product Teams are given one event for it, that the standard billing integration was released
    And no separate event that a shared component was released is given for the same release
    And Standard billing integration publishes no release of its own
