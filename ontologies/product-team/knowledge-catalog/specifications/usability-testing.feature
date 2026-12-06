# id: pt:catalog/specification/usability-testing
# status: draft
# steward: TBD
# capability: pt:capability/usability-testing
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, candidate mode and its reason, roles),
#          ontologies/product-team/domain-models/journey-map.md (feature delivery, stage 4)
# rules: pt:catalog/policy/team-designs-its-own-product
# Not covered, because undecided: when a design must be tested before build; who may take part and how
# they are recruited; privacy safeguards and recording; a shortfall of participants or a withdrawal.
# See Open questions in capabilities/usability-testing.md.
Feature: Usability testing

  Scenario: A design is tried with users and the problems found are recorded against it
    Given the Product designer has a design or a prototype to try
    And the Product engineer has provided the prototype or test build it needs
    When users try it in sessions the Product designer observes
    Then the usability problems found are recorded against the design as usability findings

  Scenario: A summary drafted by AI is not a finding until the Product designer records it
    Given AI has transcribed and summarised a usability session
    When the summary has not been recorded by the Product designer
    Then it is not a usability finding

  Scenario: Usability findings are design input and change no design by themselves
    Given usability findings are recorded against a design
    When they are passed to user experience design
    Then the design is changed only by the Product designer through user experience design

  Scenario: A feature in production can be tried with users after release
    Given a feature is running in production
    When the Product designer has it tried with users
    Then the usability problems found are recorded against the feature as usability findings
