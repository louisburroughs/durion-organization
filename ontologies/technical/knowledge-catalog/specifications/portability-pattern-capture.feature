# id: tech:catalog/specification/portability-pattern-capture
# status: accepted
# version: 1.0.0
# steward: tech:role/portability-method-steward
# capability: tech:capability/portability-pattern-capture
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 3 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/domain-map.md (Technology portability & migration methods;
#          purpose; Decisions from review "Who approves technical standards?"),
#          ontologies/technical/domain-models/context-map.md (the row "portability patterns"),
#          ontologies/technical/domain-models/journey-map.md (Supplying the method for a mandatory
#          cross-team change, stage 9 and outcome),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 9 and 10),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-053, tech-054),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-041, tech2-042),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-83, tech3-066; last
#          scenario, added for the fourth open register, tech4-034)
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions
# The first three scenarios rest on the graph's candidate mode (AI-led and human-approved) and its reason,
# not on a recorded decision.
# Not covered, because undecided: what closes a mandatory change; how ontology check
# results arrive. See Open questions in capabilities/portability-pattern-capture.md.
Feature: Portability pattern capture

  @proposed
  Scenario: An approved portability pattern is available to Reference architectures & patterns
    Given the trials and the support given for a mandatory change have been recorded as transfer records
    And an AI agent has drafted a portability pattern from them
    When the Portability method steward approves the pattern
    Then the pattern is available to Reference architectures & patterns with the transfer records it draws on

  @proposed
  Scenario: A drafted pattern is available to nobody until it is approved
    Given an AI agent has drafted a portability pattern from transfer records
    When the Portability method steward has not approved it
    Then the pattern is not available to Reference architectures & patterns

  @proposed
  Scenario: A declined draft does not become a pattern
    Given an AI agent has drafted a portability pattern
    When the Portability method steward declines it
    Then no pattern is available from the draft

  Scenario: No pattern is drafted without transfer records
    Given no trial has been judged and no support to a team has been recorded
    When a portability pattern is asked for
    Then nothing is drafted

  Scenario: A portability pattern changes no reference architecture and binds no team
    Given a portability pattern has been approved
    When Reference architectures & patterns considers it
    Then no reference architecture has been changed and no standard proposed by the capture
    And nothing is required of any team and nothing is recorded as a recommendation

  Scenario: A pattern from one team's transfer is not offered for the catalog until generalized and used
    Given the Portability method steward has approved a pattern drawn from one Product Team's transfer
    And the pattern has not been generalized beyond that team or has not been used in any product
    And use in a product is shown by the adopting team's own record of the shipped component, read in the one register in Reusable frameworks & components
    When the pattern is to be offered for the pattern catalog
    Then it is not offered and stays with Technology portability & migration methods

  Scenario: A pattern is marked when its ontology check is missing
    Given a pattern has been generalized beyond one team and used in at least one product
    And its transfer records were not checked against a product's catalog and graph from before the transfer
    When the pattern is offered for the pattern catalog
    Then it is offered only marked "ontology check missing"

  Scenario: A pattern on a sample application is never shown as preserving the ontology
    Given a pattern was drawn from trials on a sample application that has no product catalog
    When the pattern is shown
    Then it is marked "ontology check missing"
    And it is not shown as preserving the ontology

  Scenario: The ontology check of a pattern's transfers is read, not run, here
    Given a pattern draws on a transfer of an application that has a product catalog
    When the pattern is drafted
    Then the result of the check run in Ontology consistency checking and Ontology coverage measurement is read
    And Portability pattern capture runs no ontology check of its own

  Scenario: A loss in a pattern's transfers is listed as a gap and blocks nothing
    Given a pattern draws on a transfer of an application that has a product catalog
    And the check found something covered before that is uncovered after, a new inconsistency, or a scenario that passed before and now fails
    When the pattern is drafted and put to the Portability method steward
    Then each loss is listed as a gap with the pattern
    And the pattern is not shown as preserving the ontology
    And nothing is blocked: the steward may still approve the pattern with its gaps
