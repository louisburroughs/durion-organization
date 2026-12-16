# id: bss:catalog/specification/service-level-performance-reporting
# status: accepted
# version: 1.0.0
# steward: bss:role/service-demand-analyst
# capability: bss:capability/service-level-performance-reporting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/knowledge-graph/graph.yaml (description, reason for the mode,
#          contributing roles),
#          ontologies/business-support/domain-models/context-map.md (design principle 3; section 2,
#          Service Management shared model),
#          ontologies/business-support/domain-models/journey-map.md (Responding to a capacity
#          shortfall, stages 1 and 3),
#          ontologies/business-support/domain-models/domain-map.md (Team Management, consensus),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 4),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-06)
# rules: bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
# Not covered, because undecided: what a service level promises and how performance against it is
# measured; the period a report covers; when a service level counts as slipping; who outside Service
# Management may read a report; the AI summary of misses; how a confidential service is shown.
# See Open questions in capabilities/service-level-performance-reporting.md.
Feature: Service level performance reporting

  @proposed
  Scenario: A service's performance is reported against its published service level
    Given a service level has been published for a Business Support service
    And requests for the service and the responses to them have been recorded
    When the service level performance report for the service is issued
    Then the report shows how the service performed against its published service level
    And it rests on the recorded requests and responses only

  Scenario: Nothing is reported as performance for a service with no published service level
    Given no service level has been published for a Business Support service
    When the service level performance report for the service is asked for
    Then no performance is reported for the service
    And no service level is assumed in its place

  Scenario: The report is to hand when Business Support looks for a capacity shortfall
    Given a service level performance report has been issued for a service
    When the Business Support Team looks at whether demand for the service outruns its capacity
    Then the Service demand analyst has the report to hand beside the demand view
    And how to close any shortfall remains the team's decision by consensus

  Scenario: Coaching content does not appear in a service level performance report
    Given teams have requested coaching services
    When the service level performance report for the coaching services is issued
    Then the report carries no content of any coaching
