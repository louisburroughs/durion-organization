# id: bss:catalog/specification/new-member-onboarding
# status: draft
# steward: TBD
# capability: bss:capability/new-member-onboarding
# rules: mgmt:catalog/policy/hire-approval-on-published-conditions, mgmt:catalog/invariant/only-management-ends-employment
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Membership & hiring", "Responsibilities & TMLUs";
#          Decisions from review, "Who keeps TMLU records?");
#          ontologies/business-support/domain-models/journey-map.md ("Onboarding a new Business Support Team member", stages 1 to 4);
#          ontologies/management/domain-models/journey-map.md ("Employing a person a team has selected", stages 6 to 9)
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
    When the new member is passed on for the first TMLU
    Then the first TMLU is negotiated with the rest of the team in Responsibilities & TMLUs
    And the Business Support TMLU record keeper records it in the team's own TMLU records
    And onboarding holds no content of the TMLU

  Scenario: Onboarding does not employ or equip the new member
    When the new member is onboarded by the team
    Then the employee record, payroll and benefits are handled in the Management Team
    And devices and accounts are provided by the Management Team
    And access is granted in Identity & access management
