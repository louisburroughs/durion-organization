# id: mgmt:catalog/specification/service-performance-review
# status: accepted
# version: 1.0.0
# steward: mgmt:role/shared-services-agreement-owner
# capability: mgmt:capability/service-performance-review
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/journey-map.md (Reviewing shared-service performance, stages 1 to 6, trigger and outcome),
#          ontologies/management/knowledge-graph/graph.yaml (description, mode reason),
#          mgmt:catalog/contract/service-agreement-management, bss:catalog/contract/service-level-performance-reporting,
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 10 and 11),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-075)
# Limited to mgmt:journey/service-performance-review, stages 3 and 6.
# Not covered, because undecided: what makes a shortfall lasting; which simple measures a Technical Team service is
# reviewed on; publication to Product Teams; a review with no satisfaction result; when a review falls due.
# See Open questions in capabilities/service-performance-review.md.
Feature: Service performance review

  Scenario: A service's performance is reviewed against its agreement
    Given a service agreement is in force for a Business Support service
    And a service level performance report has been issued for the service for the period under review
    When the Shared services agreement owner approves the drafted review
    Then the review result shows how the service performed against its agreement and its published service levels
    And the review result is to hand for agreeing improvements

  @proposed
  Scenario: A drafted review is not the review's result
    Given a review of a Business Support service has been drafted
    And the Shared services agreement owner has not approved it
    When the review result for the service is read
    Then no review result is shown for that period

  Scenario: Nothing is reviewed without reported performance
    Given a service agreement is in force for a Business Support service
    And no service level performance report has been issued for the service
    When a review of the service is asked for
    Then no review is drafted
    And no measure is assumed in place of the report

  Scenario: A review changes no agreement by itself
    Given the Shared services agreement owner has approved a review result showing the service does not match its agreement
    When the review is complete
    Then the service agreement in force stays as it was
    And any change to it is agreed by both sides in Service agreement management

  Scenario: The next review follows up the improvements agreed at the last one
    Given improvements were agreed for a Business Support service after its previous review
    And the next review of the service falls due
    When the Shared services agreement owner approves the drafted review
    Then the review result shows whether each improvement agreed at the previous review was made

  Scenario: An improvement is a proposal the providing team adopts or declines
    Given an approved review result proposes an improvement to a service
    When the providing team considers the improvement
    Then the improvement binds the providing team only if it adopts it by its own consensus
    And a decline is recorded and followed up at the next review

  Scenario: Improvements go to the providing subdomain of the providing team
    Given an approved review result proposes an improvement to a service
    When Shared services management sends the improvement
    Then it goes as a proposal to Business Support's Service catalog & service levels for a Business Support service
    And it goes as a proposal to the Technical subdomain that provides the reviewed service for a Technical Team service
    And the providing team's adoption or decline comes back and is recorded for follow-up

  Scenario: A lasting shortfall feeds a change to the agreement
    Given review results show that a service has fallen short of its agreement and the shortfall lasts
    When the review is complete
    Then the shortfall is passed to Service agreement management
    And a change to the service agreement is put forward there
