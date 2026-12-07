# id: bss:catalog/specification/sourcing-options-advice
# status: draft
# steward: TBD
# capability: bss:capability/sourcing-options-advice
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability's description, mode reason and role edges),
#          ontologies/business-support/domain-models/domain-map.md (Procurement Advisory; scope decisions "Procurement", "Funding"
#          and "Buying services from outside"; Decisions from review, "Who buys, and who advises?"),
#          ontologies/business-support/domain-models/context-map.md (design principles 1 and 2; rows "partner requirements",
#          "team budgets" and "sourcing and vendor advice"),
#          bss:catalog/contract/recruiting-partner-search (guarantee 2),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 4 and 10; People Enablement 11)
# rules: bss:catalog/policy/procurement-advice-is-advisory
# Roles named here are candidates from the knowledge graph. Scenarios cover only what recorded sources settle.
# No scenario covers the full list of sourcing routes, how the vendors held in the Management Team's Procurement become
# known, what counts as "used across teams", a team that is not a Product Team, a route that depends on an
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

  Scenario: A recruiting partner is sourced with the same advice as any other service
    Given the need is for an outside recruiting partner
    And the partner requirements have reached Sourcing & purchasing advice from Recruiting partner sourcing
    When sourcing options are set out for the team
    Then the team receives the same sourcing advice as for any other outside service

  Scenario: The team decides and buys; the advice chooses nothing and approves nothing
    Given the team has received sourcing options
    When the team decides what to buy and how, by a route in the options or another
    Then the decision is the team's own and the team places its own order
    And no approval from the Business Support Team is needed for the decision
    And no route or vendor is chosen, no order is placed and no payment is made by the Business Support Team
    And no charge for the advice is made to the team
