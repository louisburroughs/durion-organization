# id: bss:catalog/specification/security-monitoring
# status: accepted
# version: 1.0.0
# steward: bss:role/security-incident-responder
# capability: bss:capability/security-monitoring
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: graph node bss:capability/security-monitoring (description, mode reason, relates_to edge to
#          Security policy & risk, candidate); role bss:role/security-incident-responder (description);
#          Business Support domain map (Security operations & incident response); Business Support context
#          map ("security policies"); bss:journey/security-incident-response, stages 1 and 2;
#          graph node bss:capability/out-of-hours-security-response (description);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 1, 5)
# rules: bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
# Not covered, because undecided: which security events each holder sends; what "needs action" means;
# personal data in monitoring. See Open questions in capabilities/security-monitoring.md.
Feature: Security monitoring

  Scenario: Products, corporate systems and AI agent activity are watched from the events their holders send
    Given a Product Team runs its product, Workplace technology & support runs the corporate systems, and a team runs an AI agent
    And the Technical Team's trail tooling records the agent's trail
    When a holder's own observability forwards an agreed security event
    Then Security monitoring watches that event
    And the holder keeps running its own system, and nothing beyond the agreed events crosses

  Scenario: An alert starts triage, not incident response
    Given an alert has been raised
    When it reaches Security operations & incident response
    Then triage starts in Security incident response
    And incident response starts only once triage confirms an incident

  Scenario: A security event that needs action raises an alert for the Security incident responder
    Given detection rules and AI triage watch Durion's systems and accounts
    When a security event needs action
    Then an alert is raised for the Security incident responder
    And whether the event is a security incident is decided in Security incident response, not here

  @proposed
  Scenario: An event that needs no action raises no alert and stays open to review
    Given AI triage finds that a security event needs no action
    When the event has been triaged
    Then no alert is raised
    And the triage outcome is kept for the Security incident responder to review afterwards

  Scenario: An alert outside working hours is received through Out-of-hours security response
    Given it is outside working hours
    When an alert is raised
    Then it is received through Out-of-hours security response, where a person can start the incident response

  Scenario: Monitoring enforces the security policies and sets none
    Given security policies are set in Security policy & risk
    When systems and accounts are watched
    Then they are watched against those policies
    And no policy is set or changed by Security monitoring
