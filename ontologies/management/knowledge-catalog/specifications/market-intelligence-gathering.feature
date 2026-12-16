# id: mgmt:catalog/specification/market-intelligence-gathering
# status: accepted
# version: 1.0.0
# steward: mgmt:role/chief-executive-officer
# capability: mgmt:capability/market-intelligence-gathering
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Strategy),
#          ontologies/management/domain-models/context-map.md (External parties: Industry analysts &
#          associations, Large clients & key accounts; the disclosure gate)
# rules: mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
# Not covered, because undecided: which sources are gathered and how often; what counts as a material
# change; whether a customer can be named (key-account input comes through its Product Team: Strategy & Governance 2); who reviews what AI collects and when; licence terms of outside material.
# The third scenario rests on the capability's candidate mode (AI-autonomous, AI-assisted for key accounts).
# See Open questions in capabilities/market-intelligence-gathering.md.
Feature: Market intelligence gathering

  Scenario: Market intelligence is gathered and is at hand to inform strategy
    Given industry analysts and associations report on the market
    When the market intelligence is collected and interpreted
    Then the market intelligence is at hand in Strategy
    And it can inform the drafting of the corporate themes and goals

  Scenario: Market intelligence informs the strategy and does not set it
    Given market intelligence and strategic account input have been gathered
    When the corporate themes and goals are drafted
    Then the gathered intelligence is evidence for the draft
    And the choice of themes and goals remains the Management Team's
    And nothing gathered is passed on as the corporate themes and goals

  @proposed
  Scenario: Strategic account input is gathered by a person
    Given a key account has something to say that bears on strategy
    When the strategic account input is gathered
    Then a person holds the conversation with the key account
    And the input is recorded in Strategy as strategic account input

  Scenario: Key-account input reaches Strategy through the Product Team that holds the relationship
    Given a key account's relationship is held by a Product Team
    When the key account's input is gathered
    Then it reaches Strategy through that Product Team

  Scenario: Gathering gives nothing out that has not passed the disclosure gate
    Given market intelligence is being gathered from an outside party
    When something about Durion would be given to the outside party in return
    Then it leaves the company only after passing the disclosure gate
    And internal plans and the portfolio model are not exposed directly
