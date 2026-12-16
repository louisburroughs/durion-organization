# id: bss:catalog/specification/security-incident-escalation
# status: accepted
# version: 1.0.0
# steward: bss:role/security-incident-responder
# capability: bss:capability/security-incident-escalation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: graph node bss:capability/security-incident-escalation (description, mode reason, relates_to edges
#          and contributing role, candidate); ontologies/business-support/domain-models/domain-map.md
#          (Decisions from review, emergencies that cross teams); ontologies/management/domain-models/domain-map.md
#          (Decisions from review, who declares and coordinates an emergency); Business Support context map,
#          Management Team row "Emergency referrals to the Management Team; its emergency declaration and
#          coordination back"; mgmt:journey/cross-team-emergency, stage 1;
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 2)
# rules: bss:catalog/policy/security-incidents-coordinated-below-declared-emergency,
#        mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk,
#        mgmt:catalog/policy/outside-communications-in-the-corporations-name
# Not covered, because undecided: the escalation criteria; who runs which part of the security response once
# an emergency is declared; whether the Product Team, Business Support or both refer a product security
# incident that grows. See Open questions in capabilities/security-incident-escalation.md.
Feature: Security incident escalation

  Scenario: An incident that crosses teams or cannot wait for consensus is referred to the Management Team
    Given a security incident handled in Security operations & incident response crosses teams or cannot wait for consensus
    When the Security incident responder recognises it as such
    Then it is referred to the Management Team's Enterprise risk as an emergency referral, with what is known of it
    And Business Support declares no emergency

  @proposed
  Scenario: The referral is the Security incident responder's judgement
    Given AI has flagged a security incident that may cross teams or may not wait for consensus
    When it is decided whether to refer the incident
    Then the decision to refer is made by the Security incident responder
    And no emergency referral is made by AI alone

  Scenario: A referral the Management Team does not declare stays with Security operations
    Given a security incident has been referred
    And the Management Team has decided not to declare an emergency
    When the decision comes back
    Then the incident goes on being handled in Security operations & incident response below the level of a declared emergency

  Scenario: Under a declared emergency the security response goes on under the Management Team's coordination
    Given the Management Team has declared the referred incident an emergency
    When the security response continues
    Then it runs under the coordination of Enterprise risk, and the binding decisions are the Management Team's
    And Business Support leads no part of the emergency
    And no outside message is approved in Security operations & incident response

  Scenario: The notification assessment informs the escalation without being decided in it
    Given the incident involves, or may involve, personal data
    When the escalation is considered
    Then the Privacy officer's notification assessment is taken into account where it is available
    And no notification duty is decided in Security incident escalation

  # Management steward survey, Risk & Compliance 2.
  Scenario: A security referral does not wait for the notification assessment
    Given a security case is to be referred to Enterprise risk
    And the Privacy officer's notification assessment is not yet available
    When the Security incident responder refers the case
    Then the referral goes to Enterprise risk without waiting for the assessment
    And if a referral for the same situation has already opened a case, this one joins it
