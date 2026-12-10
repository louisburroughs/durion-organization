# id: mgmt:catalog/specification/break-glass-access-custody
# status: draft
# steward: TBD
# capability: mgmt:capability/break-glass-access-custody
# sources: ontologies/management/domain-models/domain-map.md (Decisions from review, who holds emergency
#          (break-glass) access to critical accounts held by one person or one team),
#          ontologies/business-support/domain-models/domain-map.md (Decisions from review, does Identity &
#          access management hold emergency access),
#          ontologies/management/domain-models/journey-map.md (Holding and using emergency access to
#          critical accounts, stages and outcome),
#          ontologies/technical/domain-models/journey-map.md (Handling a member's resignation, stage 4),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's mode and relates_to edges),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 14; Team Management 5)
# rules: bss:catalog/policy/emergency-access-not-held-in-identity-access-management,
#        mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
# Scope: a critical account that a departing Technical Team member holds alone
# (journey tech:journey/member-resignation, stage 4).
# Decided by The Board, C-17 (10 December 2026): the two-person rule for a use of emergency access.
# Not covered, because undecided: which roles may ask for emergency access and authorise its use; whether
# emergency access is used while the departing member is still available; what makes an account critical;
# who the authorised holder is and who names them; who is told of a use.
# See Open questions in capabilities/break-glass-access-custody.md.
Feature: Break-glass access custody

  Scenario: Emergency access to a critical account held by one person is held in Workplace technology & support
    Given a critical account that one team member holds alone is registered for emergency access
    When the Workplace technology administrator holds the emergency access to it
    Then the emergency access is held in Workplace technology & support
    And it is not held in Identity & access management
    And it is not held in the member's own team

  Scenario: A recovered critical account is handed to an authorised holder
    Given emergency access has been used to recover a critical account whose holder is unavailable
    When the recovery is complete
    Then the account is handed to an authorised holder
    And the use of the emergency access is recorded
    And the emergency access is reset

  Scenario: Emergency access works within the access policy
    Given Business Support's access policy applies to the critical account
    When emergency access to the account is held or used
    Then it is held and used within that access policy

  Scenario: Only a person uses emergency access
    Given emergency access to a critical account is held
    When the account has to be recovered
    Then a person holding the Workplace technology administrator role uses the emergency access
    And no AI agent uses it

  Scenario: A departing person's sole-held account goes into custody first
    Given a person is leaving
    And an account is held by that person alone
    When the leaver's access is revoked
    Then the account is taken into custody in Workplace technology & support
    And no account is closed, licence released or device wiped before it is in custody and the legal hold check has cleared

  Scenario: A use of emergency access needs two people
    Given a registered critical account whose holder is unavailable
    And the team that depends on the account has asked for emergency access to be used
    When a holder of a role different from the requester's authorises the use
    Then the Workplace technology administrator may use the emergency access
    And without that authorisation nothing is recovered

  Scenario: Nobody authorises their own request
    Given a use of emergency access has been requested
    When the requester, or the Workplace technology administrator who would carry out their own request, tries to authorise it
    Then the use is not authorised
    And a holder of a different role has to authorise it
