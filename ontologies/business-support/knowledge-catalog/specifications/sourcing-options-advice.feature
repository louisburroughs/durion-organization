# id: bss:catalog/specification/sourcing-options-advice
# status: accepted
# version: 1.0.0
# steward: bss:role/sourcing-advisor
# capability: bss:capability/sourcing-options-advice
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability's description, mode reason and role edges),
#          ontologies/business-support/domain-models/domain-map.md (Procurement Advisory; scope decisions "Procurement", "Funding"
#          and "Buying services from outside"; Decisions from review, "Who buys, and who advises?"),
#          ontologies/business-support/domain-models/context-map.md (design principles 1 and 2; rows "partner requirements",
#          "team budgets" and "sourcing and vendor advice"),
#          bss:catalog/contract/recruiting-partner-search (guarantee 2),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 4 and 10; People Enablement 11;
#          Service Management 1),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-07: no separate limit for a model provider account),
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-16: "used across teams" is Procurement's list of shared vendors),
#          ontologies/management/domain-models/reviews/open-register-5 (mgmt5-028: the event shared-vendor-listed)
# rules: bss:catalog/policy/procurement-advice-is-advisory
# Scenarios cover only what recorded sources settle.
# No scenario covers the full list of sourcing routes, how the vendors held in the Management Team's Procurement for every product become known,
# a team that is neither a Product Team nor Business Support buying outside help for its own services, a route that depends on an
# outside-buying limit (no limit has a value), when a person joins for an unusual or large purchase, or the review
# after the advice is handed over: each is an open question in the capability entry.
Feature: Sourcing options advice
  Helps a Product Team work out what to buy and which sourcing routes are open to it.
  The team decides and places its own order; the advice never becomes approval.

  Background:
    Given a Product Team that has stated a need for a good or an outside service

  Scenario: A team receives the sourcing routes open to it for its need
    When the team asks the Business Support Team what to buy and how it could be sourced
    Then the team receives the sourcing routes open to it for the need it stated
    And what the team buys and by which route stays the team's decision

  Scenario: The advice points to a vendor already held for every product
    Given a vendor that serves the need is already held in the Management Team's Procurement for every product
    When sourcing options are set out for the team
    Then the options point the team to that vendor
    And the team may choose that vendor but need not

  Scenario: A recruiting partner is sourced with the same advice as any other service
    Given the need is for an outside recruiting partner
    And the partner requirements have reached Sourcing & purchasing advice from Recruiting partner sourcing
    When sourcing options are set out for the team
    Then the team receives the same sourcing advice as for any other outside service
    And the advice reaches the team through Recruiting partner sourcing, in one hand-back with the fitting partners

  Scenario: A technical component is pointed to the Technical Team by service request
    Given the need is a technical component
    When sourcing options are set out for the team
    Then the options point the team to a service request for the Technical Team's build-or-buy evaluation and vendor and licence assessment
    And no build-or-buy decision is taken by the Business Support Team

  Scenario: Something used across teams is bought in the Management Team's Procurement
    Given the need is for something used across teams
    When sourcing options are set out for the team
    Then the options state that it is bought, and its contract held, in the Management Team's Procurement
    And no order for it is placed by the team or by the Business Support Team

  Scenario: A team's own AI model provider account is bought by the team within its limits
    Given the need is an AI model provider account for the team's own product
    When sourcing options are set out for the team
    Then the options state that the team buys the account and holds it within its limits
    And the limit stated is the team's outside-buying limit, with no separate limit for model provider accounts

  Scenario: A provider on Procurement's list of shared vendors is pointed to Procurement
    Given the need is an AI model provider account
    And the provider is on the Management Team Procurement's published list of shared vendors
    When sourcing options are set out for the team
    Then the options state that the provider is used across teams and that it is bought, and its contract held, in Procurement
    And the advice decides nothing and adds no provider to the list

  Scenario: A provider not on the list stays the team's own account
    Given the need is an AI model provider account
    And the provider is not on the Management Team Procurement's published list of shared vendors
    When sourcing options are set out for the team
    Then the options state that the team buys the account and holds it within its outside-buying limit

  Scenario: Advice after a vendor incident draws on a summary, not the incident record
    Given the team's vendor has had a security or data incident
    And a summary of the incident's outcome and the notification decision has been passed on
    When sourcing options are set out for the team
    Then the options take account of the summary
    And the incident record itself is not read

  Scenario: The team decides and buys; the advice chooses nothing and approves nothing
    Given the team has received sourcing options
    When the team decides what to buy and how, by a route in the options or another
    Then the decision is the team's own and the team places its own order
    And no approval from the Business Support Team is needed for the decision
    And no route or vendor is chosen, no order is placed and no payment is made by the Business Support Team
    And no charge for the advice is made to the team
