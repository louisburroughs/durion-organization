# id: mgmt:catalog/specification/new-member-onboarding
# status: accepted
# version: 1.0.0
# steward: mgmt:role/management-membership-steward
# capability: mgmt:capability/new-member-onboarding
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/knowledge-graph/graph.yaml (the capability's description and relations; a proposal),
#          ontologies/management/domain-models/journey-map.md (new-hire-employment stage 9; mgmt-member-hiring stages 7 and 8),
#          ontologies/management/domain-models/domain-map.md (Team Management; Workplace technology & support; Human Resources)
# rules: mgmt:catalog/invariant/only-management-ends-employment
# Not covered, because undecided: who judges that the member can carry their responsibilities and what follows when the
# member cannot; from when the member takes part in consensus decisions; devices and accounts that are not ready; a
# C-level member. See Open questions in capabilities/new-member-onboarding.md. A Management Team member's TMLU is
# agreed in member-tmlu-agreement, not here (Coaching & Advice 13; second confirmation cycle, Q-001).
Feature: New member onboarding
  Bringing a newly hired Management Team member into the team's own work, decisions and ways of working.

  Scenario: A newly employed member is brought into the Management Team's work
    Given a person the Management Team selected has been employed by Durion
    And the person has been handed to the team as an employee
    When the Management Team membership steward starts the member's onboarding
    Then the new member is introduced to the team's planned work
    And the new member is introduced to how the team decides and works
    And the new member learns which responsibilities they are to take on

  Scenario: Onboarding starts only for a person who is employed
    Given a person the Management Team selected has not yet been handed to the team as an employee
    When the member's onboarding is to start
    Then onboarding does not start

  Scenario: Onboarding in the team does not employ or equip the member
    Given a new member is being onboarded in the Management Team
    When the member needs devices, accounts, pay or benefits
    Then devices and accounts are set up in Workplace technology & support
    And employment, pay and benefits are handled in Human Resources

  Scenario: Business Support's onboarding materials help the team and do not gate it
    Given the Management Team onboards a new member
    When the team uses Business Support's onboarding training and materials
    Then the materials support the team's own onboarding
    And onboarding does not wait for Business Support's approval
