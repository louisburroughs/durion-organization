# id: tech:catalog/specification/ontology-coverage-measurement
# status: accepted
# version: 1.0.0
# steward: tech:role/ontology-quality-toolsmith
# capability: tech:capability/ontology-coverage-measurement
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Knowledge Engineering; purpose),
#          ontologies/technical/domain-models/context-map.md ("quality criteria"; "ontology validation tooling"),
#          ontologies/technical/domain-models/journey-map.md (Developing a technology migration method, stage 4;
#          Releasing ontology quality and validation tooling, stages 2 to 4), graph mode and mode reason (candidate)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies,
#        tech:catalog/policy/tools-development-sandboxes-are-non-production
# decisions: ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 9;
#            Knowledge Engineering 4 and 12; Experimentation & Innovation 4 and 9); open-register/FINAL-SET.md (tech-053); open-register-2/FINAL-SET.md (tech2-041); open-register-3/FINAL-SET.md (P-83)
# Not covered, because undecided: how domain coverage and guide 6 completeness are each computed;
# the limits of the AI comparison;
# what follows an estimate found wrong at review.
# See Open questions in capabilities/ontology-coverage-measurement.md.
Feature: Ontology coverage measurement

  Scenario: Coverage is measured against the coverage definition
    Given an ontology is to be measured
    And a coverage definition from Ontology engineering methods exists for it
    When its coverage is measured
    Then a coverage measurement is recorded stating how much of the domain the ontology covers
    And the coverage measurement names the coverage definition it was measured against

  Scenario: Measuring coverage changes nothing in the ontology measured
    Given a Product Team's ontology is measured
    When the coverage measurement is recorded
    Then no entry of the ontology is changed
    And nothing is approved or required of the Product Team
    And the Product Team remains accountable for its ontology

  @proposed
  Scenario: An AI estimate of coverage is reviewed after it is recorded
    Given AI has estimated how much of a domain an ontology covers
    When the coverage measurement is recorded
    Then it is recorded without waiting for a person
    And the Ontology quality toolsmith reviews it afterwards

  Scenario: The Technical Team measures coverage only in its tools-development sandboxes
    Given the Technical Team measures an ontology while developing the tooling or checking a trial transfer
    When the coverage is measured
    Then the measurement runs in a tools-development sandbox
    And nothing is run in production

  Scenario: Coverage tooling is offered for Product Teams to run themselves
    Given a version of the coverage tooling has been validated on more than one ontology
    When it is offered to Product Teams
    Then each Product Team may run it on its own ontology by its own choice
    And the offer is not an approval gate on any team

  Scenario: Results reach the Technical Team only when the team shares them
    Given a Product Team has a coverage measurement of its own ontology
    When the team has not chosen to share it
    Then nothing of the measurement reaches the Technical Team
    And the team may share it on "ontology validation tooling" when it chooses

  Scenario: Coverage states domain coverage and guide 6 completeness
    Given an ontology has been measured with the coverage tooling
    When the coverage measurement is recorded
    Then it states how much of the product's domain the ontology covers
    And it states the completeness guide 6 asks for

  Scenario: A product's transfer is measured against its catalog and graph before the transfer
    Given a product has been moved to another technology and the transfer has been released
    When the Product Team checks that the product did not lose its ontology
    Then the ontology is measured against the product's catalog and graph before the transfer
    And the same concepts, rules and contracts are found, with their specifications still passing
    And the Product Team runs the check with the tooling this capability supplies
