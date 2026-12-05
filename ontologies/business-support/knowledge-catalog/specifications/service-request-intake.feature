# id: bss:catalog/specification/service-request-intake
# status: draft
# steward: TBD
# capability: bss:capability/service-request-intake
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability's description and mode reason;
#          the description of bss:role/service-request-coordinator),
#          ontologies/business-support/domain-models/context-map.md (design principles 1 and 2; row "service usage";
#          "Service Management -> Product Teams", open host service),
#          ontologies/business-support/domain-models/journey-map.md (Preliminary screening of candidates for a team, stage 1)
# rules: bss:catalog/policy/usage-is-not-a-basis-for-charging, bss:catalog/policy/screening-is-advisory
# Limited to the journey bss:journey/candidate-screening-request, stage 1.
# The last scenario rests on the graph's candidate reason for the mode only.
# Not covered, because undecided: a request for a service the catalog does not list; a request whose
# providing domain cannot be determined; a request withdrawn or changed after intake; closing a request
# with the team; what the record may hold about a request that needs confidential handling; whether a
# screening request passes through intake at all or goes straight to Candidate screening support.
# See Open questions in capabilities/service-request-intake.md.
Feature: Service request intake

  Scenario: A team's screening request is recorded and routed to the domain that provides screening
    Given a Product Team has an open role
    When the Membership coordinator asks Business Support to screen candidates for the role
    Then the screening request is recorded
    And the screening request is routed to Candidate screening support

  Scenario: A team asks in its own terms
    Given a Product Team asks for a Business Support service in its own terms
    When the service request is received
    Then the service request is recorded as the team worded it
    And the team is not required to adopt Business Support's internal model to be served

  Scenario: Intake is a service to the team and never an approval gate
    Given a Product Team asks Business Support to screen candidates for its open role
    When the screening request is received
    Then the request is neither approved nor refused at intake
    And the team is not charged for the service

  Scenario: A request is recorded as service usage and never as a basis for charging
    Given a team's service request has been recorded
    When the record of requests is used
    Then the request is available to be recorded as service usage
    And the record is not provided as a basis for charging a team

  Scenario: A misrouted request is reviewed afterwards and reaches the domain that provides the service
    Given a service request has been routed to a domain that does not provide the service
    When the Service request coordinator reviews the routing afterwards
    Then the service request is routed to the domain that provides the service
