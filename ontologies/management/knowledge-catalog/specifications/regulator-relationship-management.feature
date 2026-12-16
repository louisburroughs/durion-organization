# id: mgmt:catalog/specification/regulator-relationship-management
# status: accepted
# version: 1.0.0
# steward: mgmt:role/compliance-officer
# capability: mgmt:capability/regulator-relationship-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 3 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/domain-models/journey-map.md (mgmt:journey/government-inquiry-response, stage 7;
#          mgmt:journey/regulatory-filing, stage 5; mgmt:journey/regulatory-inspection, stage 6),
#          ontologies/management/domain-models/context-map.md (section 3, External parties),
#          ontologies/management/knowledge-graph/graph.yaml (candidate; basis proposal),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 10: the record only;
#          "The history conducts no dealing" covers it)
# rules: none of its own; mgmt:catalog/policy/compliance-leads-every-government-inquiry for the source of an
#        inquiry's record
# Not covered, because undecided: how dealings had outside Compliance reach the history; what the review
# afterwards tests; what is kept about a contact.
# See Open questions in capabilities/regulator-relationship-management.md.
Feature: Regulator relationship management

  @proposed
  Scenario: The outcome of an inquiry is recorded in the history of dealings with the agency
    Given an inquiry or audit recorded in Compliance has closed
    When the record of the inquiry is passed on
    Then the inquiry and its outcome are in the history of dealings with that agency
    And the entry shows as not yet reviewed

  Scenario: A filing or an inspection is recorded in the history of dealings with the regulator
    Given a routine compliance filing has been submitted or a routine inspection has been closed
    When the record of the filing or the inspection is passed on
    Then it is in the history of dealings with that regulator

  Scenario: A regulator the corporation has not dealt with before is added to those it deals with
    Given a dealing is passed on for a regulator or government agency that is not yet recorded
    When the dealing is recorded
    Then the regulator or agency is among those the corporation deals with
    And the dealing is the first entry in its history

  @proposed
  Scenario: What was recorded is reviewed afterwards by the Compliance officer
    Given a dealing has been recorded in the history
    When the Compliance officer reviews the entry
    Then the history shows the entry as reviewed

  @proposed
  Scenario: The history conducts no dealing
    Given a filing, an inspection or an inquiry is still to be made, hosted or answered
    When it is brought to the history of dealings
    Then nothing is filed, hosted or answered from the history
    And the one who brought it is told which capability has the dealing
