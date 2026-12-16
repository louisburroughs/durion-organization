# id: bss:catalog/specification/out-of-hours-security-response
# status: accepted
# version: 1.0.0
# steward: bss:role/security-incident-responder
# capability: bss:capability/out-of-hours-security-response
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: graph node bss:capability/out-of-hours-security-response (description, mode reason, relates_to
#          edges to pt:subdomain/sre and mgmt:subdomain/workplace-technology-support, candidate);
#          Business Support and Product Team context maps ("incident handling");
#          bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling;
#          bss:journey/security-incident-response, stage 1; pt:journey/security-incident-product-side, stage 1;
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 5)
# rules: bss:catalog/policy/security-incidents-coordinated-below-declared-emergency,
#        bss:catalog/policy/emergency-access-not-held-in-identity-access-management,
#        mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk (point 5)
# Not covered, because undecided: working hours, how the role on call is reached and how fast it answers; how long to wait before escalating; the route to Workplace technology & support. See Open
# questions in capabilities/out-of-hours-security-response.md.
Feature: Out-of-hours security response

  Scenario: A security alert or report outside working hours reaches a person who can start the response
    Given it is outside working hours
    When a security alert is raised or a suspected security incident is reported
    Then it is received through Out-of-hours security response
    And the Security incident responder on call is brought in to triage it, and the incident response starts once triage confirms an incident

  @proposed
  Scenario: AI receives and triages out of hours; a person starts the response
    Given AI has received and triaged an alert outside working hours
    When the incident response is to start
    Then it is started by the reachable Security incident responder
    And AI alone does not start the incident response

  Scenario: An incident in a product brings in the Product Team's SRE
    Given an alert or report outside working hours concerns a Product Team's product
    When the incident response starts
    Then the Product Team's SRE is reached for the incident in its product
    And the incident is handled jointly with the team

  Scenario: Break-glass access is reached, not held
    Given an incident outside working hours needs emergency (break-glass) access
    When the response goes on
    Then that access is sought from the Management Team's Workplace technology & support
    And no break-glass access is held or used in Security operations & incident response

  Scenario: An on-call rotation of roles answers out of hours
    Given it is outside working hours
    When an alert or report is received
    Then the role on call in the rotation is brought in to triage it

  Scenario: Nobody answers out of hours
    Given an alert or report has been received outside working hours
    When no role on call answers
    Then it escalates to the Management Team's emergency route

  Scenario: A customer report out of hours comes straight here
    Given a customer reports a suspected security incident in a product outside working hours
    When the report is passed on
    Then it is received through Out-of-hours security response, not through the team's SRE
    And it starts triage, and the incident response starts only once triage confirms
