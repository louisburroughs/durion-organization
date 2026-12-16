# id: bss:catalog/specification/quote-comparison
# status: accepted
# version: 1.0.0
# steward: bss:role/sourcing-advisor
# capability: bss:capability/quote-comparison
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability's description, mode reason and edges),
#          ontologies/business-support/domain-models/domain-map.md (Procurement Advisory; scope decisions "Procurement" and "Funding";
#          Decisions from review, "Who buys, and who advises?"),
#          ontologies/business-support/domain-models/context-map.md (design principle 2; row "sourcing and vendor advice"),
#          ontologies/business-support/domain-models/journey-map.md (bss:journey/purchase-advice, stages 6 and 7),
#          bss:catalog/contract/purchase-requirements-definition (the request to vendors stays with the team),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 1, 2 and 3),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-08: the eight elements of the fixed set),
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-15: one fixed table, bss4-069)
# rules: bss:catalog/policy/procurement-advice-is-advisory
# Scenarios cover only what recorded sources settle.
# No scenario covers a team that is not a
# Product Team, what a quote may hold and who may see it, or what and how often the sampling covers: each is an
# open question in the capability entry.
Feature: Quote comparison
  Helps a Product Team compare vendor quotes on a like-for-like basis before it chooses.
  The team chooses and places its own order; the comparison never becomes a choice or an approval.

  Background:
    Given a Product Team that has obtained quotes from vendors for a purchase
    And the team has provided those quotes

  Scenario: A team receives a like-for-like comparison of the quotes it provided
    When the team asks the Business Support Team for help comparing the quotes
    Then the team receives a comparison of those quotes on a like-for-like basis
    And which quote the team takes stays the team's decision

  Scenario: The team chooses and buys; the comparison chooses nothing and approves nothing
    Given the team has received a quote comparison
    When the team chooses a vendor and places its order
    Then the choice is the team's own and the team places its own order
    And no approval from the Business Support Team is needed for the choice
    And no vendor is chosen, no quote is accepted or refused, no order is placed and no payment is made by the Business Support Team
    And no charge for the comparison is made to the team

  Scenario: The team sets the comparison aside and its own choice stands
    Given the team has received a quote comparison
    When the team chooses on a ground the comparison does not show
    Then the vendor is the one the team chose

  Scenario: Only the quotes the team obtained are compared
    When a quote comparison is prepared for the team
    Then the quotes compared are the ones the team provided
    And no request for a quote is sent to a vendor by the Business Support Team

  Scenario: The comparison is built on the team's purchase requirements and a short fixed set of elements
    Given the team has settled its purchase requirements
    When a quote comparison is prepared for the team
    Then the quotes are compared against the team's purchase requirements
    And the quotes are compared on the same short fixed set of elements
    And the fixed set is total cost over the contract term, pricing basis and currency, fit to each purchase requirement, term and notice, start date, service level, payment terms and how long the quote is valid

  Scenario: An element a quote leaves out is flagged as a gap, never assumed
    Given one quote does not state its payment terms
    When a quote comparison is prepared for the team
    Then the payment terms of that quote are flagged as a gap
    And no payment terms are assumed for that quote

  Scenario: The comparison is one fixed table that ranks nothing
    Given one quote states one-off and recurring costs and another states its taxes and fees
    And a third quote is silent on taxes
    When a quote comparison is prepared for the team
    Then the comparison is a table with one column per quote and one row per element
    And one-off costs, recurring costs and the total are shown on separate lines
    And each amount is shown in the quote's own currency and is not converted unless the team asks
    And taxes and fees are shown on their own line exactly as each quote states them
    And the third quote's taxes are shown as "not stated"
    And no quote is ranked and no supplier is recommended

  Scenario: A comparison is issued although no quote-comparison template is published
    Given no quote-comparison template is published
    When the team asks the Business Support Team for help comparing the quotes
    Then the team receives a comparison of those quotes
    And the request is not stopped for want of a template

  Scenario: A quote that does not fit is shown as it is, with its gaps flagged
    Given one quote cannot be put on the same basis as the others or leaves out what the others state
    When a quote comparison is prepared for the team
    Then that quote is shown in the comparison as it is
    And its gaps are flagged
    And the team is advised to query the vendor
    And the quote is not left out and no figure is assumed for it

  Scenario: The comparison does not weigh the quotes against the budget or the limits
    When a quote comparison is prepared for the team
    Then the comparison does not show the quotes against the team's budget or the outside-buying limits
    And guidance on the budget and the limits is left to its own stage after the comparison

  Scenario: A comparison found wrong is corrected and the team is told, even after it has ordered
    Given the team has received a quote comparison
    And the team has placed its order
    When the comparison is found to be wrong
    Then the comparison is corrected
    And the team is notified of the correction
    And the team's choice and order stay its own
