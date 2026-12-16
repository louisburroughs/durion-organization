# id: bss:catalog/specification/ip-registration-preparation
# status: accepted
# version: 1.0.0
# steward: bss:role/ip-recorder
# capability: bss:capability/ip-registration-preparation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Intellectual property support: "preparing assignments
#          and registrations for Management Team approval"; Decisions from review, legal advice by a third-party expert
#          service), ontologies/business-support/domain-models/context-map.md (section 3, Patent & trademark offices),
#          ontologies/business-support/domain-models/journey-map.md (IP registration from proposal to maintained
#          registration), mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team,
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 13)
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service,
#        mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
# Not covered, because undecided: what follows a decline beyond its record; which IP Durion registers and where; who files;
# prosecution; office fees; an application that identifies a person. See Open questions in
# capabilities/ip-registration-preparation.md.
Feature: IP registration preparation
  Patent, trademark and similar registrations are prepared for Management Team approval and filed with the offices.

  Scenario: A prepared application is put forward for Management Team approval
    Given a recorded IP asset is proposed for registration
    And the third-party expert service has prepared the application
    When the IP recorder has checked and approved the prepared application
    Then the prepared IP registration application is put forward for Management Team approval

  Scenario: Nothing is put forward before the IP recorder has approved it
    Given the third-party expert service has returned a prepared application
    And the IP recorder has not approved it
    When the prepared IP registration application is looked for
    Then no prepared IP registration application has been put forward for approval

  Scenario: Nothing is filed without Management Team approval
    Given a prepared IP registration application has been put forward for approval
    And the Management Team has not approved it
    When a filing with the offices is considered
    Then nothing has been filed with the offices

  Scenario: The offices' outcome is passed on to be recorded, granted or refused
    Given the Management Team has approved a prepared IP registration application
    And the application has been filed with the offices
    When the offices grant or refuse the registration
    Then the registration outcome is passed to IP recording, whether granted or refused

  Scenario: Preparing a registration assigns nothing and decides no ownership
    Given a recorded IP asset is proposed for registration
    When its registration is prepared
    Then no intellectual property has moved into or out of Durion
    And who owns the asset is not decided in Intellectual property support

  Scenario: A filing waits for an executed assignment
    Given Product portfolio management has approved a prepared IP registration application
    And the asset needs an assignment to be Durion's
    And the assignment has not been executed
    When a filing with the offices is considered
    Then nothing has been filed with the offices
    And the filing goes ahead once the assignment has been executed
