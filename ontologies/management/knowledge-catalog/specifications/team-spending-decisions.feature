# id: mgmt:catalog/specification/team-spending-decisions
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-budget-steward
# capability: mgmt:capability/team-spending-decisions
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Team Management, Team budget & profit-share
#          allocation; Capital planning; Procurement; Consensus decisions & escalation),
#          ontologies/management/knowledge-graph/graph.yaml (description, mode reason and edges, candidates)
# rules: mgmt:catalog/policy/corporate-buying-sits-in-procurement, mgmt:catalog/policy/portfolio-capital-apart-from-corporate-own-spending
# Fourth open register P-07 (mgmt4-067, The Board, 11 December 2026; draft): the short list of items that
# need no collective decision. Fifth open register P-07 (mgmt5-047): the 0.5% is dropped; the dollar figure is set
# when the first operating budget is approved. Fifth open register mgmt5-005 (X13): the team's own purchase is paid
# through Team purchase payment (Payables), not bought in Procurement.
# Not covered, because undecided: an item that does not fit the operating budget; a member's personal stake in an item; whether a confirmation of need
# and budget is required before an order. See Open questions in capabilities/team-spending-decisions.md.
Feature: Team spending decisions

  Background:
    Given the Management Team has its own operating budget

  Scenario: The team decides an item of its own operating spending
    Given a member has stated something the Management Team needs to buy or pay for from its own budget
    When the team reaches consensus to spend on it
    Then the spending is decided from the Management Team's own operating budget
    And what the team has decided to purchase is passed on to be paid through Team purchase payment as the team's own purchase

  Scenario: An item the team has not agreed is not decided
    Given a member has stated something the Management Team needs to buy or pay for from its own budget
    When the team does not reach consensus to spend on it
    Then no spending is decided
    And nothing is passed on to be paid

  Scenario: Corporate retained funds are not spent by a team spending decision
    Given a request to spend corporate retained funds
    When it is put forward as a spending decision of the Management Team
    Then it is not decided as team spending
    And it is taken to Capital planning

  Scenario: Another team's funding is not a team spending decision
    Given a Product Team asks for funding beyond its own budget
    When the request is put forward as a spending decision of the Management Team
    Then it is not decided from the Management Team's own operating budget
    And it is taken to Capital planning, where funding envelopes for the portfolio sit

  Scenario: An AI agent prepares the case and does not decide
    Given a case for a spending item has been prepared with the help of AI
    When the case is put to the team
    Then the choice of what to spend on remains the team's

  Scenario: An item on the short list needs no collective decision
    Given an item in a line of the board-approved operating budget the team already agreed
    And the item is a renewal of an agreed commitment on unchanged or cheaper terms
    And no member has declared a personal stake in it
    And it commits no money for over 12 months
    When the budget steward records it
    Then it is decided without the team's consensus

  Scenario: An item off the short list goes to the team's consensus
    Given an item that would commit money for more than 12 months
    When it is put forward as needing no collective decision
    Then it is not decided without the team's consensus
    And it is taken to the team's consensus decision
