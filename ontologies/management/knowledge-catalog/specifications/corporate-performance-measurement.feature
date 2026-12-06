# id: mgmt:catalog/specification/corporate-performance-measurement
# status: draft
# steward: TBD
# capability: mgmt:capability/corporate-performance-measurement
# sources: ontologies/management/knowledge-graph/graph.yaml (candidate capability and its edges; basis: proposal),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/corporate-strategy-cycle, stage 7;
#          mgmt:journey/board-reporting-cycle, stage 1),
#          ontologies/management/domain-models/domain-map.md (Strategy; Governance; Accounting & financial reporting)
# Not covered, because undecided: which measures are chosen and who decides them; how often they are
# monitored; a source that is missing or a period that is not closed; a corporate measure that differs
# from a common metric definition; a goal changed while a measure rests on it.
# The second and fourth scenarios rest on the capability's candidate mode (deterministic; AI-assisted
# for choosing and baselining).
# See Open questions in capabilities/corporate-performance-measurement.md.
Feature: Corporate performance measurement

  Scenario: Measures are defined and baselined for the corporate goals
    Given the corporate themes and goals have been set
    When the corporate performance measures are defined
    Then each measure shows progress toward a corporate goal
    And each measure has a baseline

  Scenario: A defined measure is monitored by its definition
    Given a corporate performance measure has been defined and baselined
    And the financial actuals and the other sources it needs are at hand
    When the measure is monitored
    Then its value is computed as its definition says
    And its progress is shown against its baseline

  Scenario: The measures are supplied for board reporting
    Given the corporate performance measures are monitored
    When the board's reporting is collected
    Then the corporate performance measures are supplied to Governance for board reporting

  Scenario: A measure is chosen or changed by a person, not by its computation
    Given a draft definition of a measure or a change to one has been prepared
    And no person holding an accountable role has decided it
    When the measures are monitored
    Then the draft is not monitored as a corporate performance measure
    And the measures already defined stay as they are
