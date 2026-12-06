# id: bss:catalog/specification/out-of-hours-security-response
# status: draft
# steward: TBD
# capability: bss:capability/out-of-hours-security-response
# sources: graph node bss:capability/out-of-hours-security-response (description, mode reason, relates_to
#          edges to pt:subdomain/sre and mgmt:subdomain/workplace-technology-support, candidate);
#          Business Support and Product Team context maps ("incident handling");
#          bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling;
#          bss:journey/security-incident-response, stage 1; pt:journey/security-incident-product-side, stage 1
# rules: bss:catalog/policy/security-incidents-coordinated-below-declared-emergency,
#        bss:catalog/policy/emergency-access-not-held-in-identity-access-management,
#        mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk (point 5)
# Not covered, because undecided: working hours, who is reachable and how fast; what happens when nobody
# answers; the route to Workplace technology & support. See Open questions in
# capabilities/out-of-hours-security-response.md.
Feature: Out-of-hours security response

  Scenario: A security alert or report outside working hours reaches a person who can start the response
    Given it is outside working hours
    When a security alert is raised or a suspected security incident is reported
    Then it is received through Out-of-hours security response
    And a reachable Security incident responder is brought in to start the incident response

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
