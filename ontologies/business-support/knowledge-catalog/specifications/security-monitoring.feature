# id: bss:catalog/specification/security-monitoring
# status: draft
# steward: TBD
# capability: bss:capability/security-monitoring
# sources: graph node bss:capability/security-monitoring (description, mode reason, relates_to edge to
#          Security policy & risk, candidate); role bss:role/security-incident-responder (description);
#          Business Support domain map (Security operations & incident response); Business Support context
#          map ("security policies"); bss:journey/security-incident-response, stages 1 and 2;
#          graph node bss:capability/out-of-hours-security-response (description)
# rules: bss:catalog/policy/security-incidents-coordinated-below-declared-emergency
# Not covered, because undecided: which systems and accounts are watched and how their events arrive; what
# "needs action" means; personal data in monitoring. See Open questions in capabilities/security-monitoring.md.
Feature: Security monitoring

  Scenario: A security event that needs action raises an alert for the Security incident responder
    Given detection rules and AI triage watch Durion's systems and accounts
    When a security event needs action
    Then an alert is raised for the Security incident responder
    And whether the event is a security incident is decided in Security incident response, not here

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
