# id: mgmt:catalog/specification/service-standards-alignment
# status: accepted
# version: 1.0.0
# steward: mgmt:role/shared-services-agreement-owner
# capability: mgmt:capability/service-standards-alignment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Standards row, "Only approved standards bind teams"; Shared services management row),
#          ontologies/management/domain-models/context-map.md (Standards to Shared services management, "Service standards"),
#          ontologies/business-support/domain-models/journey-map.md (Introducing a new Business Support service, stages 2 to 5),
#          ontologies/management/knowledge-graph/graph.yaml (description, mode reason),
#          mgmt:catalog/contract/service-agreement-management (guarantee 4), mgmt:catalog/contract/standards-publication-and-versioning (guarantee 5),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 5),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-036, the follow-up check after a realignment)
# Written first for bss:journey/new-service-introduction. Not covered, because undecided: a new service that cannot meet an
# applicable service standard; which service standards apply to which service. See Open questions in capabilities/service-standards-alignment.md.
Feature: Service standards alignment

  Scenario: A new service's agreement is brought in step with the service standards
    Given Business Support has decided by consensus to offer a new service, and recorded the decision
    And the agreement for the service is in Shared services management
    And a published service standard applies to the service that the agreement does not yet meet
    When the agreement is compared with the published service standards and an alignment amendment is drafted
    And the Shared services agreement owner approves the alignment amendment
    Then the approved alignment amendment passes to Service agreement management
    And it is not part of the service agreement in force until both sides have agreed it

  Scenario: An agreement already in step is not amended
    Given the agreement for a new Business Support service is in Shared services management
    And it meets every published service standard that applies to the service
    When the agreement is compared with the published service standards
    Then the standards alignment result shows the agreement in step
    And no alignment amendment is drafted

  Scenario: Only approved service standards are applied
    Given a standard for shared services has been proposed but Standards has not approved it
    When the agreement for a new Business Support service is compared with the service standards
    Then the proposed standard is not applied
    And the agreement is not amended on it

  @proposed
  Scenario: An amendment the agreement owner has not approved changes nothing
    Given an alignment amendment has been drafted for a new service's agreement
    And the Shared services agreement owner has not approved it, or has declined it
    When the agreement for the service is read
    Then the agreement is as it was before the amendment was drafted
    And nothing has passed to Service agreement management on that amendment

  Scenario: Alignment waits for Business Support's decision to offer the service
    Given a new Business Support service has been put forward
    And Business Support has not decided by consensus to offer it
    When alignment of its agreement with the service standards is asked for
    Then no agreement is checked or amended for the service

  Scenario: The check is finished before a new service's agreement is made
    Given Business Support has decided by consensus to offer a new service, and recorded the decision
    And the check of its agreement against the service standards is not finished
    When the service agreement is to be made
    Then no agreement is made for the service
    And it is made only once the check is finished

  Scenario: A realigned agreement is checked afterwards and never held up
    Given an agreement has been realigned to a changed service standard and the realignment is recorded
    And the realigned agreement makes a method binding through a service standard that Standards has not approved
    When the realigned agreement is checked against the published service standards
    Then the realignment already recorded stands
    And the standards alignment result names the unapproved method
    And the finding is raised as an unapproved method made binding by a service standard
