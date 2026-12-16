# id: tech:catalog/specification/ontology-freshness-measurement
# status: accepted
# version: 1.0.0
# steward: tech:role/ontology-quality-toolsmith
# capability: tech:capability/ontology-freshness-measurement
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Knowledge Engineering; purpose),
#          ontologies/technical/domain-models/context-map.md ("quality criteria"; "ontology validation tooling"),
#          ontologies/technical/domain-models/journey-map.md (Releasing ontology quality and validation tooling, stages 2 and 3),
#          guidelines/product-ontology/08-how-to-build.md (stale_after; "Review on schedule"; Proposed),
#          graph mode and mode reason (candidate)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies,
#        tech:catalog/policy/tools-development-sandboxes-are-non-production
# decisions: ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 2, 4 and 9)
# Not covered, because undecided: the freshness criteria; how often entries and sources are reviewed; what
# the report says when a source's date cannot be read; whether the tool catalog against the deployed API
# version is measured here. See Open questions in capabilities/ontology-freshness-measurement.md.
Feature: Ontology freshness measurement

  @proposed
  Scenario: Stale entries are found by comparing entries with their sources
    Given an ontology is to be measured
    And its entries record their review dates and the sources they rest on
    When its freshness is measured
    Then a freshness report is given listing each entry whose review date has passed
    And each entry resting on a source that has changed since the entry was reviewed
    And the same ontology and sources always give the same freshness report

  Scenario: A stale entry is to be checked again, not treated as false
    Given the freshness report lists an entry of a Product Team's ontology as stale
    When the report is given
    Then no entry of the ontology is changed or marked as wrong
    And nothing is approved or required of the Product Team
    And acting on the stale entry stays with the team's Catalog stewardship & change control

  Scenario: No review date is invented for an entry that has none
    Given an entry of the ontology records no review date
    When its freshness is measured
    Then the freshness report shows the entry as having no review date
    And no review date is set or suggested for it

  Scenario: The Technical Team measures freshness only in its tools-development sandboxes
    Given the Technical Team measures an ontology while developing the tooling or diagnosing it for a team
    When its freshness is measured
    Then the measurement runs in a tools-development sandbox
    And nothing is run in production

  Scenario: Freshness tooling is offered for Product Teams to run themselves
    Given a version of the freshness tooling has been validated on more than one ontology
    When it is offered to Product Teams
    Then each Product Team may run it on its own ontology by its own choice
    And the offer is not an approval gate on any team

  Scenario: A stale entry at release is a finding the team weighs
    Given a Product Team prepares a release
    And the freshness report lists an accepted entry as past its review date
    When the team decides on its release
    Then the stale entry is a finding the team weighs
    And whether it blocks the team's pipeline is set by the team
    And it is a non-conformance only where an approved standard requires the check

  Scenario: Results reach the Technical Team only when the team shares them
    Given a Product Team has a freshness report on its own ontology
    When the team has not chosen to share it
    Then nothing of the report reaches the Technical Team
    And the team may share it on "ontology validation tooling" when it chooses
