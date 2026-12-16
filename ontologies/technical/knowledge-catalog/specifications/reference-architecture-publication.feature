# id: tech:catalog/specification/reference-architecture-publication
# status: accepted
# version: 1.0.0
# steward: tech:role/reference-architect
# capability: tech:capability/reference-architecture-publication
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Reference architectures & patterns; purpose,
#          "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision
#          "Architecture & platform services"; Decisions from review "Who approves technical standards?"),
#          ontologies/technical/domain-models/context-map.md (section 1, "observability patterns"; section 4,
#          "reference architectures | Out to the team"),
#          ontologies/product-team/domain-models/context-map.md ("Product engineering | reference architectures"),
#          ontologies/technical/domain-models/journey-map.md (Reference architecture from proven pattern to
#          retirement, outcome and stage 4),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          pt:catalog/contract/architecture-and-framework-selection (precondition 2),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 11 and 12),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-049, tech-050),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-50)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production (point 1),
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions (point 1),
#        tech:catalog/policy/engineering-principles-architecture (EP-ARC-01, -05, -15),
#        tech:catalog/policy/engineering-principles-security (EP-SEC-01, -02, -07, -09),
#        tech:catalog/policy/engineering-principles-user-experience (EP-UX-08, -14)
# Not covered, because undecided: what counts as proven, and whether a sandbox demonstration is enough;
# what a reference architecture contains; whether it is a
# recommendation the register holds; whether it can become a proposed standard. See Open questions in
# capabilities/reference-architecture-publication.md.
Feature: Reference architecture publication

  Scenario: A reference architecture is published once the Reference architect vouches that it is proven
    Given a reference architecture has been drafted with AI from proven work
    And its demonstration has been confirmed
    And its observability pattern has been approved
    When the Reference architect vouches that the architecture is proven
    Then the reference architecture is published, with its observability pattern, for every Product Team's Product engineering

  @proposed
  Scenario: A drafted architecture that is not vouched for, or is declined, is not published
    Given a reference architecture has been drafted with AI
    When the Reference architect has not vouched for it, or declines it
    Then it is not published
    And the reference architectures already published are unchanged

  Scenario: An architecture is not published without how to observe it and a confirmed demonstration
    Given a reference architecture has been drafted with AI
    And it has no approved observability pattern, or its demonstration has not been confirmed
    When it is put forward for publication
    Then it is not published

  Scenario: A published reference architecture is advice, and each team chooses its own architecture
    Given a reference architecture has been published
    When a Product Team chooses the architecture for its product
    Then the team is free to adopt it, adapt it or not use it
    And departing from it needs no exception
    And only a standard approved in the Management Team's Standards subdomain would bind the team
    And no adoption is recorded by publishing it

  Scenario: An architecture is retired when it is no longer proven, is superseded or depends on a withdrawn component or vendor
    Given a published reference architecture is no longer proven in use, or a published replacement supersedes it, or a component or vendor it depends on is withdrawn
    When the architecture is considered
    Then it is retired
    And Reference architecture publication decides to withdraw it
    And Pattern catalog curation decides, on notice from it, to revise or withdraw the matching pattern

  Scenario: A retired reference architecture is withdrawn and its adopters are told
    Given a published reference architecture is retired
    When it is withdrawn
    Then it is no longer published for Product Teams
    And the teams the register shows as having adopted it are told
    And its observability pattern is revised or withdrawn
    And Reliability & observability practices is told
