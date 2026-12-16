# id: bss:catalog/specification/security-incident-response
# status: accepted
# version: 1.0.0
# steward: bss:role/security-incident-responder
# capability: bss:capability/security-incident-response
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Security operations & incident
#          response; Decisions from review, emergencies that cross teams),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, who declares and
#          coordinates an emergency), ontologies/business-support/domain-models/context-map.md (breach
#          notification triggers; incident handling with Product Teams; emergency referrals),
#          ontologies/business-support/domain-models/journey-map.md (Advising a team when a vendor fails
#          to deliver, stage 2), graph node bss:capability/security-incident-response (description, mode
#          reason, relates_to edges and contributing roles, candidate);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management &
#          Security 3, 5; Procurement Advisory 10);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 2; A5, pt3-047)
# rules: bss:catalog/policy/security-incidents-coordinated-below-declared-emergency,
#        bss:catalog/policy/access-follows-access-policy,
#        bss:catalog/policy/procurement-advice-is-advisory
# Scope: a security or data incident at a team's vendor that affects the product
# (bss:journey/vendor-failure-advice, stage 2).
# Not covered, because undecided: how an event is classified as an incident and rated; how the report
# and the vendor's account arrive; the escalation criteria; engaging outside responders; how evidence
# preservation links to a legal hold. See Open questions in capabilities/security-incident-response.md.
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

  # Product Team steward survey, Product Development 2.
  Scenario: A hardening is confirmed to close the cause before release
    Given SRE's Incident response has carried a confirmed report into triage and triggered incident response
    And the incident is still open
    When Product engineering has built a hardening for the cause
    Then the Security incident responder confirms to Product engineering whether the hardening closes the cause
    And the hardening is released only once that is confirmed

  # Business Support steward survey, Procurement Advisory 10.
  Scenario: Vendor failure advice receives a summary, not the incident record
    Given a security incident at a team's vendor has been handled
    When vendor failure advice reaches its stages 3 to 6
    Then Vendor management advice receives a summary of the incident's outcome
    And the incident record itself is not passed on

  # Contract guarantee 11 (third open register, conflict A5, R3-2 (a), The Board, 10 December 2026;
  # fourth open register, bss4-033).
  Scenario: A Product Team contains a suspected security incident at once and tells Security operations
    Given harm from a suspected security incident is happening now in a team's product
    When the team's Incident coordinator contains it, taking the product offline if needed
    Then the team does not wait for Security operations before containing it
    And Security operations is told in the same step
    And the evidence is kept and no log is wiped

  Scenario: Once Security operations takes part, bringing the product back online is the responder's decision
    Given a Product Team has contained a suspected security incident and told Security operations
    And Security operations has taken part in handling it
    When it is decided whether to bring the product back online
    Then the decision is made by the Security incident responder and carried out jointly with the team
    And if the team disagrees it uses Security incident escalation while the decision stands
