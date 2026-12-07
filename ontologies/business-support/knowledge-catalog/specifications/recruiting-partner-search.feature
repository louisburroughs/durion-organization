# id: bss:catalog/specification/recruiting-partner-search
# status: draft
# steward: TBD
# capability: bss:capability/recruiting-partner-search
# Roles named here are candidate roles from the graph; none is agreed.
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 11)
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
    And the advice reaches the team through Recruiting partner sourcing, in one hand-back with the fitting partners

  Scenario: A vendor Procurement already holds is listed and the team need not choose it
    Given a Product Team has asked Business Support to find recruiting partners
    And the Management Team's Procurement already holds a vendor that fits the team's need
    When the fitting partners are handed back to the team
    Then the vendor already held is listed among them
    And the team may choose it but need not

  Scenario: No partner fits the need
    Given a Product Team has asked Business Support to find recruiting partners
    When the search finds no partner that fits the team's need
    Then the team is told that no fitting partner was found
    And Business Support helps the team look for another way to fill its hiring need
