# id: mgmt:catalog/specification/service-agreement-management
# status: draft
# steward: TBD
# capability: mgmt:capability/service-agreement-management
# sources: ontologies/management/domain-models/domain-map.md (Shared services management row),
#          ontologies/management/domain-models/context-map.md (Business Support Team and Shared services management, "Service agreements", Two-way),
#          ontologies/business-support/domain-models/journey-map.md (Changing or retiring a Business Support service, stages 2 to 5 and outcome),
#          ontologies/management/knowledge-graph/graph.yaml (description, mode reason),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 10 and 11),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 5 and 6)
# Limited to bss:journey/service-change-or-retirement, and the first agreement of a new service as far as
# Service Management 5 sets it. Not covered, because undecided: a check against service standards for a changed
# agreement; open requests; renewals.
# See Open questions in capabilities/service-agreement-management.md.
Feature: Service agreement management

  Scenario: A decided change to a service is reflected in its service agreement
    Given a service agreement is in force for a Business Support service
    And Business Support has decided by consensus to change the service's scope, request route or service level, and recorded the decision
    When the Shared services agreement owner and the Service catalog owner agree the changed service agreement
    Then the changed service agreement is in force
    And it is available to Service catalog & service levels so the catalog and service levels can be brought into step

  Scenario: A decided withdrawal ends the service agreement
    Given a service agreement is in force for a Business Support service
    And Business Support has decided by consensus to end the service, and recorded the decision
    And the withdrawal moves no responsibility a decision from review assigned to Business Support
    When both sides agree the withdrawal
    Then the service agreement is shown as withdrawn
    And Service catalog & service levels has the withdrawal

  Scenario: An agreement is not changed on a change Business Support has not decided
    Given a change to a Business Support service is put forward
    And Business Support has not decided it by consensus
    When a change to the service agreement is asked for
    Then the service agreement in force stays as it was

  Scenario: A draft is not an agreement
    Given a changed service agreement has been drafted
    And only one side has agreed it
    When the agreement in force is read
    Then the agreement in force is the one before the draft

  Scenario: A Technical Team service is under a service agreement like Business Support's
    Given the Technical Team offers a service to other teams
    And the Technical Team has drafted its service levels
    When the Shared services agreement owner and the Technical Team agree the service agreement
    Then the service agreement is in force with the Technical Team as a party
    And the service catalog lists the service

  Scenario: A withdrawn agreement withdraws the offering
    Given a service agreement has been withdrawn by agreement of both sides
    When the service is asked for
    Then the service is no longer offered

  Scenario: A lasting shortfall feeds a change to the agreement
    Given a service performance review found a shortfall that lasts
    When the shortfall is passed to Shared services management
    Then a change to the service agreement is put forward
    And the agreement in force stays as it was until the providing team has decided the change and both sides have agreed it

  Scenario: A disagreement keeps the current agreement and goes to escalation
    Given Business Support has decided a change or withdrawal of one of its services
    And the Shared services agreement owner does not accept it
    When the agreement is to be changed or withdrawn
    Then the current agreement stays in force
    And the disagreement goes to escalation (Governance), which returns the matter to the two sides

  Scenario: Nothing that moves a responsibility is withdrawn before the steward decides
    Given a decided withdrawal or change would move a responsibility a decision from review assigned
    When the agreement is to be withdrawn or changed
    Then it goes to the steward first
    And nothing is withdrawn or changed before the steward decides

  Scenario: A new service's agreement waits for the service standards check
    Given Business Support introduces a new service
    And its check against the service standards is not finished
    When its first service agreement is to be made
    Then no agreement is made
    And the agreement is made once the check is finished
