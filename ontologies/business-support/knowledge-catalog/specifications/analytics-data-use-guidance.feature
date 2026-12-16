# id: bss:catalog/specification/analytics-data-use-guidance
# status: accepted
# version: 1.0.0
# steward: bss:role/analytics-methods-steward
# capability: bss:capability/analytics-data-use-guidance
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 1),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 11)
# Roles named here are roles from the graph, accepted in approval round 4a.
# No scenario names a US state or Canadian province whose law allows identifiable
# customer data: which apply is open (entry, open question 1).
Feature: Analytics data-use guidance
  Teams are guided on using business data in their own analysis in line with
  the data-governance and privacy requirements Data Management & Security
  publishes. The guidance explains; the team decides and does its own analysis.

  Scenario: A team's question is answered from the published requirements
    Given approved data-use guidance covers the kind of data a business analyst wants to use
    When the business analyst asks whether and how that data may be used in the team's analysis
    Then the team receives the guidance, the published requirements it rests on and why they apply
    And the team needs no approval to receive it

  @proposed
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

  Scenario: A draft method whose data-use check has not passed is not published
    Given a new or changed analytics method has been drafted
    And its data-use check has not been approved by the analytics methods steward
    When the method is to be published
    Then the method is not published

  Scenario: Guidance gives de-identified data as the default for customer data
    Given a business analyst asks whether customer data may be used in the team's analysis
    When the team receives the data-use guidance
    Then the guidance says the analysis uses de-identified data by default
    And it says identifiable customer data may be used only where the customer contract and the applicable state or provincial law allow, under Business Support's privacy policy
    And the guidance does not state which state or province applies when that is not recorded

  @proposed
  Scenario: Guidance is revised after a published requirement changes
    Given approved data-use guidance rests on a published requirement
    When a change to that requirement is published in Data Management & Security
    Then the affected guidance is revised to match the changed requirement
    And the revised guidance is issued only once the analytics methods steward has approved it
