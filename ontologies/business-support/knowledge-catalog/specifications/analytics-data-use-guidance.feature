# id: bss:catalog/specification/analytics-data-use-guidance
# status: draft
# steward: TBD
# capability: bss:capability/analytics-data-use-guidance
# Roles named here are candidate roles from the graph; none is agreed.
# No scenario says which customer data a team may use in a given US state or
# Canadian province, or whether a method must pass the data-use check before it
# is published: both are open (entry, open questions 1 and 3).
Feature: Analytics data-use guidance
  Teams are guided on using business data in their own analysis in line with
  the data-governance and privacy requirements Data Management & Security
  publishes. The guidance explains; the team decides and does its own analysis.

  Scenario: A team's question is answered from the published requirements
    Given approved data-use guidance covers the kind of data a business analyst wants to use
    When the business analyst asks whether and how that data may be used in the team's analysis
    Then the team receives the guidance, the published requirements it rests on and why they apply
    And the team needs no approval to receive it

  Scenario: New or privacy-sensitive guidance is not issued until it is approved
    Given new, revised or privacy-sensitive data-use guidance has been drafted
    And the analytics methods steward has not approved it
    When a team asks for the guidance
    Then the draft is not issued
    And guidance that was already approved still stands

  Scenario: Guidance never sets or changes a requirement
    Given a team's question concerns a matter no published privacy or data-governance requirement covers
    When data-use guidance is asked for
    Then no requirement is stated in the guidance
    And the matter is raised with Data Management & Security, where the requirements are set

  Scenario: Guidance is not an approval of the team's analysis
    Given a team has received data-use guidance
    When the team asks Business Support to approve or refuse its use of data, or to do its analysis
    Then Business Support declines to approve, refuse or do the analysis
    And the team decides its own data use within the published requirements
    And the team prepares its own data and produces its own analysis

  Scenario: Guidance is revised after a published requirement changes
    Given approved data-use guidance rests on a published requirement
    When Data Management & Security publishes a change to that requirement
    Then the affected guidance is revised to match the changed requirement
    And the revised guidance is issued only once the analytics methods steward has approved it
