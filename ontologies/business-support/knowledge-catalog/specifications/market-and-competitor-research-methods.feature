# id: bss:catalog/specification/market-and-competitor-research-methods
# status: draft
# steward: TBD
# capability: bss:capability/market-and-competitor-research-methods
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 12)
# Roles named here are candidate roles from the graph; none is agreed.
Feature: Market and competitor research methods
  Teams are given methods to size a market and to analyse competitors
  and substitute products for their own product. Business Support
  supplies methods, not research.

  Scenario: A team studies its own market with the methods
    Given the marketing methods steward has approved a market and competitor research method
    When a team picks the method up
    Then the team sizes its own market with it
    And the team analyses its own competitors and substitute products with it
    And no team needs an approval to use the method

  Scenario: The Management Team gathers its own corporate market intelligence with the methods
    Given the marketing methods steward has approved a market and competitor research method
    And the corporate strategy is due for renewal
    When the Management Team gathers market intelligence
    Then the Management Team uses the approved method itself
    And no approval is needed to use it
    And Business Support makes no study for it

  Scenario: Business Support supplies methods, not research
    Given a team holds the market and competitor research methods
    When Business Support is asked to make the team's market or competitor study
    Then Business Support declines
    And the team still holds the methods
    And the study stays the team's own work

  Scenario: A method that is not approved is not provided
    Given a new or revised research method has been drafted
    And the marketing methods steward has not approved it
    When a team picks up the research methods
    Then the team receives only methods that were approved
    And the draft is not among them
