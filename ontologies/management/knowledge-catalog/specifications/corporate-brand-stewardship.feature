# id: mgmt:catalog/specification/corporate-brand-stewardship
# status: accepted
# version: 1.0.0
# steward: mgmt:role/brand-communications-steward
# capability: mgmt:capability/corporate-brand-stewardship
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Brand & corporate communications; Decisions from review),
#          ontologies/business-support/domain-models/journey-map.md (bss:journey/management-team-method-support, stage 4),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/corporate-brand-change),
#          ontologies/management/knowledge-graph/graph.yaml (candidate)
# rules: mgmt:catalog/policy/outside-communications-in-the-corporations-name,
#        bss:catalog/policy/marketing-and-analytics-methods-and-training-only
# Decided in Strategy & Governance 10 (decisions-steward-survey.md): the brand role approves a refresh, the Management
# Team by consensus a new brand element.
# Not covered, because undecided: how the corporate design system relates to the Technical Team's; how the brand is rolled out to the teams.
# See Open questions in capabilities/corporate-brand-stewardship.md.
Feature: Corporate brand stewardship

  Scenario: An approved change to the corporate brand is published as the current corporate brand
    Given a change to the corporate logos, design system or style guide has been drafted
    When the change is approved
    Then the updated element is published as the current corporate brand
    And the element it replaces is no longer current

  Scenario: A brand refresh is approved by the brand role and a new element by consensus
    Given a change to the corporate brand has been drafted
    When the change refreshes an existing element
    Then the brand role approves it
    When the change adds a new brand element
    Then the Management Team approves it by consensus

  Scenario: A change that has not been approved does not become the corporate brand
    Given a change to the corporate brand has been drafted
    And the change has not been approved
    When the change is asked to be published
    Then the corporate brand stays as it was

  Scenario: A change to a product brand is not made in Brand & corporate communications
    Given a change to a product brand is brought to Brand & corporate communications
    When the change is received
    Then no change is made to the corporate brand
    And the product brand stays with its Product Team

  Scenario: The Management Team keeps its brand with Business Support's published methods
    Given Business Support has published a marketing method the Management Team asked for
    When the Brand and communications steward uses the method to update the style guide
    Then the update is drafted in Brand & corporate communications
    And Business Support sets and holds none of the corporate brand
