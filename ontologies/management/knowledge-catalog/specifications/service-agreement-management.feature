# id: mgmt:catalog/specification/service-agreement-management
# status: accepted
# version: 1.0.0
# steward: mgmt:role/shared-services-agreement-owner
# capability: mgmt:capability/service-agreement-management
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Shared services management row),
#          ontologies/management/domain-models/context-map.md (Business Support Team and Shared services management, "Service agreements", Two-way),
#          ontologies/business-support/domain-models/journey-map.md (Changing or retiring a Business Support service, stages 2 to 5 and outcome),
#          ontologies/management/knowledge-graph/graph.yaml (description, mode reason),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 10 and 11),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 5 and 6),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-21, C-22),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-111),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-46, mgmt3-087; mgmt3-036),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-036, mgmt4-039; P-06, mgmt4-066)
# Written for bss:journey/service-change-or-retirement; first agreements (Q-111), renewal on a fixed term (C-21)
# and realignment at once on a changed service standard (C-22) were added on 10 December 2026; the term of
# 12 months is policy content The Board set (P-46). The fourth open register (11 December 2026) reworded the
# disagreement route (mgmt4-036 A), added the realignment event (mgmt4-039) and the short extension after a
# missed review (P-06). Not covered, because undecided: a check against service standards for a change the
# providing team proposes; open requests.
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

  Scenario: A disagreement keeps the current agreement and goes to facilitation, then the Management Team's own route
    Given Business Support has decided a change or withdrawal of one of its services
    And the Shared services agreement owner does not accept it
    When the agreement is to be changed or withdrawn
    Then the current agreement stays in force
    And a Coaching & Advice member with no part in the service helps the two sides agree
    And if they still disagree, the matter follows the Management Team's own route: the CEO or the CTO, then the board of directors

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

  Scenario: A first agreement is in force once both parties agree it
    Given a providing team has drafted the service levels for a new service
    And the new service's check against the service standards is finished
    When the Shared services agreement owner and the providing team, by its own consensus, agree the first service agreement
    Then the service agreement is in force
    And the providing team is told, so that a provisional service level can be recorded without the provisional mark

  Scenario: A service agreement renews on a fixed term
    Given a service agreement between teams is in force for its fixed term of 12 months
    And the service performance review for the term has been made
    When it reaches the end of its fixed term
    Then it renews for another 12 months, in step with the annual budget
    And it renews unchanged or with changes both sides have agreed
    And it renews on its term, not on a review alone

  Scenario: A changed service standard changes an agreement at once
    Given a service agreement is in force
    And Standards has approved and published a change to a service standard the agreement must meet
    When the change is made known to Shared services management
    Then the service agreement changes at once, not at its next renewal
    And no Technical Team method or tooling is made binding on a team unless it is itself an approved standard

  Scenario: A realignment is passed to the follow-up check as an event
    Given a service agreement has been realigned to a changed service standard
    When the realignment is recorded
    Then an agreement-realigned event carries the agreement, its version and the service standard that caused it
    And Service standards alignment checks the realigned agreement afterwards
    And the realignment does not wait for that check

  Scenario: A missed review gives a short extension, not a lapse
    Given a service agreement reaches the end of its fixed term
    And the service performance review for the term has not been held
    When the term ends
    Then the agreement carries on unchanged for up to 3 months
    And the missed review is recorded on the agreement
    And once the review is held in that time, the agreement renews for 12 months from the end of the original term
