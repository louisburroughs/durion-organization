# id: mgmt:catalog/specification/workplace-health-and-safety
# status: accepted
# version: 1.0.0
# steward: mgmt:role/well-being-and-safety-coordinator
# capability: mgmt:capability/workplace-health-and-safety
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (description, mode reason and edges of the capability),
#          ontologies/management/domain-models/domain-map.md (Organizational well-being; Compliance; Decisions
#          from review: workplace health and safety),
#          ontologies/management/domain-models/context-map.md (Compliance to Organizational well-being;
#          Organizational well-being to Enterprise risk),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/long-absence stage 6;
#          mgmt:journey/health-and-safety-report),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7, Human Resources 16)
# rules: mgmt:catalog/policy/obligations-published-once-for-every-domain
# Not covered, because undecided: a request for a workplace accommodation; a workers' compensation claim;
# what the follow-up of a return from
# a long absence holds; how far health and safety reaches into a remote employee's own workplace; the
# size below which a group of trends is too small (a small group is merged or withheld: Risk & Compliance 7).
# See Open questions in capabilities/workplace-health-and-safety.md.
Feature: Workplace health and safety

  @proposed
  Scenario: A report of a hazard, injury or illness is received and followed up by a person
    Given an employee reports a hazard, an injury or an illness
    When the report is received
    Then the report is recorded in Organizational well-being
    And the Well-being and safety coordinator follows the report up
    And an AI agent does not decide the follow-up

  Scenario: Compliance tracks the obligations and the reporting
    Given a report of a hazard, an injury or an illness has been recorded
    When the incident is passed on
    Then the incident facts are passed to Compliance
    And Compliance tracks the health and safety obligations and the reporting
    And nothing is reported to a regulator from Organizational well-being

  Scenario: A cause that lies in equipment is remedied through Workplace technology & support
    Given the follow-up of a report finds that the cause lies in the device or equipment a person works with
    When the cause is remedied
    Then the device or equipment is asked of Workplace technology & support
    And no device is issued from Organizational well-being

  Scenario: Health and safety trends leave Human Resources only in aggregate
    Given reports of hazards, injuries and illness have been recorded
    When health and safety trends are passed on as people risk
    Then Enterprise risk receives the trends in aggregate
    And no individual data is passed

  Scenario: A return from a long absence is followed up by a person
    Given an employee returns to work after a long absence
    When the return is followed up for health and safety
    Then the Well-being and safety coordinator follows the return up
    And no leave is administered and no cover is planned by the follow-up
