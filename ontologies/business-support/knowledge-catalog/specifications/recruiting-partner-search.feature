# id: bss:catalog/specification/recruiting-partner-search
# status: draft
# steward: TBD
# capability: bss:capability/recruiting-partner-search
# Roles named here are candidate roles from the graph; none is agreed.
Feature: Recruiting partner search
  Outside recruiting partners and agencies that fit a team's hiring need
  are found, so the team can choose one.

  Scenario: A team is shown recruiting partners that fit its hiring need
    Given a Product Team has a hiring need it wants outside help to fill
    And the team has asked Business Support to find recruiting partners
    When the search for partners is complete
    Then the team holds the recruiting partners that fit its need
    And the recruiting partner liaison has approved each recommendation
    And the choice of partner is the team's

  Scenario: Partners are sourced with the same advice as any other service
    Given a Product Team has asked Business Support to find recruiting partners
    When the partner requirements are known
    Then the requirements are passed to Sourcing & purchasing advice
    And the team receives the same sourcing advice as for any other outside service

  Scenario: No partner fits the need
    Given a Product Team has asked Business Support to find recruiting partners
    When the search finds no partner that fits the team's need
    Then the team is told that no fitting partner was found
    And Business Support helps the team look for another way to fill its hiring need
