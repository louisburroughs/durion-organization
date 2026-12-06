# id: tech:catalog/specification/portability-pattern-capture
# status: draft
# steward: TBD
# capability: tech:capability/portability-pattern-capture
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/domain-map.md (Technology portability & migration methods;
#          purpose; Decisions from review "Who approves technical standards?"),
#          ontologies/technical/domain-models/context-map.md (the row "portability patterns"),
#          ontologies/technical/domain-models/journey-map.md (Supplying the method for a mandatory
#          cross-team change, stage 9 and outcome)
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions
# The first two scenarios rest on the graph's candidate mode (AI-led and human-approved) and its reason,
# not on a recorded decision.
# Not covered, because undecided: whether a pattern can be shown as preserving the ontology; whether
# lessons from one team's transfer must be generalized first; what closes a mandatory change; how
# ontology check results arrive. See Open questions in capabilities/portability-pattern-capture.md.
Feature: Portability pattern capture

  Scenario: An approved portability pattern is available to Reference architectures & patterns
    Given the trials and the support given for a mandatory change have been recorded as transfer records
    And an AI agent has drafted a portability pattern from them
    When the Portability method steward approves the pattern
    Then the pattern is available to Reference architectures & patterns with the transfer records it draws on

  Scenario: A drafted pattern is available to nobody until it is approved
    Given an AI agent has drafted a portability pattern from transfer records
    When the Portability method steward has not approved it
    Then the pattern is not available to Reference architectures & patterns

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
