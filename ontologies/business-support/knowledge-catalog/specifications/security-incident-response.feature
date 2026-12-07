# id: bss:catalog/specification/security-incident-response
# status: draft
# steward: TBD
# capability: bss:capability/security-incident-response
# sources: ontologies/business-support/domain-models/domain-map.md (Security operations & incident
#          response; Decisions from review, emergencies that cross teams),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, who declares and
#          coordinates an emergency), ontologies/business-support/domain-models/context-map.md (breach
#          notification triggers; incident handling with Product Teams; emergency referrals),
#          ontologies/business-support/domain-models/journey-map.md (Advising a team when a vendor fails
#          to deliver, stage 2), graph node bss:capability/security-incident-response (description, mode
#          reason, relates_to edges and contributing roles, candidate);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management &
#          Security 3, 5)
# rules: bss:catalog/policy/security-incidents-coordinated-below-declared-emergency,
#        bss:catalog/policy/access-follows-access-policy,
#        bss:catalog/policy/procurement-advice-is-advisory
# Scope: a security or data incident at a team's vendor that affects the product
# (bss:journey/vendor-failure-advice, stage 2).
# Not covered, because undecided: how an event is classified as an incident and rated; how the report
# and the vendor's account arrive; the escalation criteria; engaging outside responders; evidence
# preservation. See Open questions in capabilities/security-incident-response.md.
Feature: Security incident response

  Scenario: A product incident at a vendor is contained and recovered jointly with the Product Team
    Given a team has reported that a security incident at its vendor affects its product
    When the incident is handled
    Then containment and recovery are coordinated by the Security incident responder jointly with the Product Team's SRE
    And the Product Team keeps its product

  Scenario: The containment and recovery decisions are the Security incident responder's
    Given AI has helped investigate the incident and document what is known
    When containment or recovery is decided
    Then the decision is made by the Security incident responder
    And the incident record shows what was decided

  Scenario: Facts that may trigger notification duties are handed to Privacy & data protection
    Given the incident involves, or may involve, personal data
    When its facts and scope are known
    Then they are handed to Privacy & data protection as breach notification triggers
    And no notification duty is decided in Security operations & incident response

  Scenario: An incident that crosses teams or cannot wait for consensus is not led here
    Given a security incident crosses teams or cannot wait for consensus
    When it is recognised as such
    Then it is referred to the Management Team, which declares and coordinates it and makes the binding decisions
    And Security operations & incident response does not declare or lead the emergency

  Scenario: The team's course with its vendor stays the team's
    Given the incident at the vendor has been contained and recovered as far as it affects Durion
    When the team considers remedy, claim, replacement or exit
    Then the course is the team's to choose, with advice from other Business Support domains
    And Security incident response has chosen no course with the vendor

  Scenario: An alert, a customer report or an exploited vulnerability starts triage, not incident response
    Given a security alert has been raised, a customer has reported a suspected incident, or a vulnerability has been found exploited
    When it reaches Security operations & incident response
    Then triage starts
    And incident response starts only once triage confirms a security incident

  Scenario: A customer report in working hours comes through the team's SRE
    Given a customer reports a suspected security incident in a product during working hours
    When the report is passed on
    Then it reaches triage through the Product Team's SRE

  Scenario: A customer report out of working hours goes straight to out-of-hours response
    Given a customer reports a suspected security incident outside working hours
    When the report is passed on
    Then it goes straight to Out-of-hours security response for triage

  Scenario: An AI agent involved in a confirmed incident is suspended after its team has halted it
    Given the owning team's halt control has stopped an AI agent
    When triage confirms a security incident involving the agent
    Then Identity & access management is asked to suspend the agent's identity
    And the owning team restores the agent only once the Security incident responder agrees
    And a corporate agent is handled the same way as a Product Team agent
