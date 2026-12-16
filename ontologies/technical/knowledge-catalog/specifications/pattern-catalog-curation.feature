# id: tech:catalog/specification/pattern-catalog-curation
# status: accepted
# version: 1.0.0
# steward: tech:role/reference-architect
# capability: tech:capability/pattern-catalog-curation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Reference architectures & patterns; purpose
#          "Demonstrate, don't police"; Decisions from review "Who approves technical standards?"),
#          ontologies/technical/domain-models/context-map.md (section 1, "portability patterns" and
#          "proven patterns"),
#          ontologies/technical/domain-models/journey-map.md (Developing a technology migration method,
#          stage 5),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          tech:catalog/contract/technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns,
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-50),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-028),
#          ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-024)
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions (point 1),
#        tech:catalog/policy/engineering-principles-architecture (EP-ARC-02),
#        tech:catalog/policy/engineering-principles-user-experience (EP-UX-07, -08, -09, -12, -14)
# Decided in the steward survey (ontologies/technical/domain-models/decisions-steward-survey.md):
# Experimentation & Innovation 7 and 10; and in ontologies/management/domain-models/reviews/open-register/FINAL-SET.md
# (tech-049).
# Not covered, because undecided: what counts as proven in use for a pattern that is not a portability
# pattern; what the ontology measure is; whether a pattern can be catalogued as preserving an ontology; other sources of proven
# patterns; whether the catalog reaches the Product Teams; when a pattern is refreshed. See Open
# questions in capabilities/pattern-catalog-curation.md.
Feature: Pattern catalog curation

  Scenario: An approved portability pattern enters the catalog once the Reference architect confirms it
    Given the Portability method steward has approved a portability pattern and it is available with its transfer records
    And a description of it for the pattern catalog has been drafted with AI
    When the Reference architect confirms that the pattern was proven in use
    Then the pattern is in the pattern catalog with the transfer records it draws on

  @proposed
  Scenario: A described pattern is not in the catalog until it is confirmed
    Given a description of a pattern has been drafted with AI
    And the Reference architect has not confirmed it
    When the pattern catalog is read
    Then the pattern is not in it

  @proposed
  Scenario: A declined pattern does not enter the catalog
    Given a description of a pattern has been drafted with AI
    When the Reference architect declines it
    Then the pattern is not in the catalog
    And the catalog stays as it was

  Scenario: A portability pattern that is not approved is not taken in
    Given a portability pattern has been drafted and the Portability method steward has not approved it
    When it is put forward for the pattern catalog
    Then nothing is described or catalogued from it

  Scenario: A portability pattern not yet used in a product does not enter the catalog
    Given the Portability method steward has approved a portability pattern
    And it has not been generalized beyond one team or used in a product
    When it is put forward for the pattern catalog
    Then it does not enter the catalog

  Scenario: A portability pattern is catalogued marked ontology check missing
    Given a portability pattern has been generalized beyond one team and used in at least one product
    And the ontology measure is not yet defined
    When the Reference architect confirms it
    Then the pattern is in the catalog marked "ontology check missing"
    And it is not catalogued as preserving an ontology

  Scenario: A packaged innovation reaches a standard proposal only through the catalog
    Given a packaged innovation has been offered as a candidate pattern
    When it has not been catalogued as proven in use
    Then it is not taken forward as a proposed standard
    And once catalogued it may be taken forward through Technical standards

  Scenario: A retired reference architecture's pattern is revised or withdrawn on notice
    Given Reference architecture publication has given notice that a reference architecture is retired
    When Pattern catalog curation considers the matching pattern
    Then it decides to revise or withdraw the pattern

  # Guarantee 10 of the capability contract (fifth open register, tech5-024, 11 December 2026).
  Scenario: A pattern withdrawn on notice leaves teams free to keep using it
    Given a pattern has been withdrawn from the catalog on notice that its reference architecture is retired
    When a team that uses the pattern carries on with its work
    Then the pattern is no longer in the catalog and is not offered as a candidate for a standard
    And nothing changes in any product
    And no team is required to stop using it

  Scenario: A catalogued pattern binds no team and is not a standard
    Given a pattern is in the pattern catalog
    When a team considers it
    Then the team is free not to use it
    And the pattern is not a standard and not a recommendation in the register
    And it becomes a proposed standard only if it is taken forward through Technical standards
