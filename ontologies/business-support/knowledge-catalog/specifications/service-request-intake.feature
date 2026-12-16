# id: bss:catalog/specification/service-request-intake
# status: accepted
# version: 1.0.0
# steward: bss:role/service-request-coordinator
# capability: bss:capability/service-request-intake
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability's description and mode reason;
#          the description of bss:role/service-request-coordinator),
#          ontologies/business-support/domain-models/context-map.md (design principles 1 and 2; row "service usage";
#          "Service Management -> Product Teams", open host service),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 4;
#          People Enablement 1; Team Management other 18)
# rules: bss:catalog/policy/usage-is-not-a-basis-for-charging,
#        bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall
# Covers requests for Coaching & Advice services (Coaching & Advice 4). A screening request does not pass
# through intake (People Enablement 1).
# The misroute scenario rests on the graph's candidate reason for the mode only.
# Not covered, because undecided: a request for a service the catalog does not list; a request whose
# providing domain cannot be determined; a request withdrawn or changed after intake; what the record may
# hold about a request that needs confidential handling; closing a request for a service outside
# Coaching & Advice. See Open questions in capabilities/service-request-intake.md.
Feature: Service request intake

  Scenario: A team's request for a Coaching & Advice service is recorded and routed to the domain that provides it
    Given a member of a team asks for consensus facilitation through the team's own request operation
    When the request reaches Service request intake
    Then the request is recorded
    And the request is routed to Consensus facilitation & escalation support

  Scenario Outline: Each Coaching & Advice service listed in the catalog has a request route
    Given a member of a team asks for <service> through the team's own request operation
    When the request reaches Service request intake
    Then the request is routed to <providing subdomain>

    Examples:
      | service                 | providing subdomain                        |
      | consensus facilitation  | Consensus facilitation & escalation support |
      | conflict coaching       | Conflict coaching & advice                 |
      | individual coaching     | Team & individual coaching                 |
      | team coaching           | Team & individual coaching                 |
      | a kaizen or gemba walk  | Team & individual coaching                 |
      | TMLU facilitation       | TMLU facilitation                          |

  Scenario: Only a request a person made is recorded
    Given an AI agent has drafted a request for consensus facilitation for a team
    And no person in the team has made the request
    When intake is asked to record it
    Then no request is recorded
    And the draft stays with the team until a person makes the request

  Scenario: A new team accepts the facilitation offered at start-up by asking
    Given a new team has been offered consensus facilitation at its start-up
    When a member of the team asks for it through the team's own request operation
    Then the request is recorded and routed like any other request
    And intake does not wait for the team's first TMLUs

  Scenario: A screening request does not pass through intake
    Given a Product Team with an open role wants candidates screened
    When the team asks for screening
    Then the request goes straight to Candidate screening support
    And Service request intake records nothing about the request or the candidates

  Scenario: A request closes when the providing domain reports that help has ended
    Given a team's request for conflict coaching was recorded and routed
    When Business Support reports, from Conflict coaching & advice, that the help has ended
    Then the team's request is closed with the team
    And intake records no content of the coaching

  Scenario: A team asks in its own terms
    Given a team asks for a Business Support service in its own terms
    When the service request is received
    Then the service request is recorded as the team worded it
    And the team is not required to adopt Business Support's internal model to be served

  Scenario: Intake is a service to the team and never an approval gate
    Given a member of a team asks for conflict coaching
    When the request is received
    Then the request is neither approved nor refused at intake
    And the team is not charged for the service

  Scenario: A request is recorded as service usage and never as a basis for charging
    Given a team's service request has been recorded
    When the record of requests is used
    Then the request is available to be recorded as service usage
    And the record is not provided as a basis for charging a team

  @proposed
  Scenario: A misrouted request is reviewed afterwards and reaches the domain that provides the service
    Given a service request has been routed to a domain that does not provide the service
    When the Service request coordinator reviews the routing afterwards
    Then the service request is routed to the domain that provides the service
