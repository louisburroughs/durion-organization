# id: bss:catalog/specification/new-member-onboarding
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-membership-coordinator
# capability: bss:capability/new-member-onboarding
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: mgmt:catalog/policy/hire-approval-on-published-conditions, mgmt:catalog/invariant/only-management-ends-employment
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Membership & hiring", "Responsibilities & TMLUs";
#          Decisions from review, "Who keeps TMLU records?");
#          ontologies/business-support/domain-models/journey-map.md ("Onboarding a new Business Support Team member", stages 1 to 5, stages 1 to 4 before open register 2, bss2-001);
#          ontologies/management/domain-models/journey-map.md ("Employing a person a team has selected", stages 6 to 9);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 5, Team Management 16)
# Decided 7 December 2026 (steward survey, Team Management 5): first responsibilities are allocated by the team's
#          consensus, then the first TMLU is negotiated and agreed by consensus, then recorded, all in Responsibilities &
#          TMLUs; the same for a transferred member.
# Decided 7 December 2026 (steward survey, Team Management 16): coaching is offered on request, not built into every
#          introduction; Business Support may coach its own team and facilitate its TMLUs by a member not party to the matter.
# Not specified because undecided: what onboarding must cover and when it has ended; a member handed over before
#          devices, accounts and access are ready; a member who leaves during onboarding; what is handed over with a
#          member who arrives by transfer. See Open questions in capabilities/new-member-onboarding.md.
Feature: New member onboarding
  Bringing a new member into the team's ways of working and first responsibilities.

  Background:
    Given a person employed by Durion has been handed to the Business Support Team as its new member

  Scenario: A new member is brought into the team's ways of working
    When the Business Support membership coordinator and the members introduce the new member to the team's ways of working
    Then the new member has been brought into the team's ways of working
    And the new member is passed on for the allocation of first responsibilities

  Scenario: The first TMLU is negotiated and kept by the team, not by onboarding
    Given the new member has been introduced to the team's ways of working
    And the team has allocated the new member's first responsibilities by consensus
    When the new member is passed on for the first TMLU
    Then the first TMLU is negotiated with the rest of the team and agreed by the team's consensus in Responsibilities & TMLUs
    And the Business Support TMLU record keeper records it in the team's own TMLU records once it is agreed
    And onboarding holds no content of the TMLU

  # Steward survey, Team Management 16 (7 December 2026).
  Scenario: Coaching is offered on request, not built into the introduction
    When the new member is introduced to the team's ways of working
    Then team coaching is not part of the introduction unless the new member or the team asks for it
    And coaching asked for is given by a Coaching & Advice member who is not party to the matter

  Scenario: Onboarding does not employ or equip the new member
    When the new member is onboarded by the team
    Then the employee record, payroll and benefits are handled in the Management Team
    And devices and accounts are provided by the Management Team
    And access is granted in Identity & access management
