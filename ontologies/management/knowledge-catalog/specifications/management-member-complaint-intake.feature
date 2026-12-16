# id: mgmt:catalog/specification/management-member-complaint-intake
# status: accepted
# version: 1.0.0
# steward: mgmt:role/corporate-secretary
# capability: mgmt:capability/management-member-complaint-intake
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Governance row; Decisions from review on complaints
#          about Management Team members), ontologies/management/domain-models/context-map.md (section 1; section 3),
#          ontologies/management/domain-models/journey-map.md (Handling a complaint about a Management Team member;
#          Investigating a complaint about a Management Team member)
# rules: mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance,
#        mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list
# Decided in Strategy & Governance 14 and Human Resources 5 (decisions-steward-survey.md): the Corporate secretary role
# receives; a complaint about several members goes wholly to the board; protection starts at intake; a party is replaced.
# Decided in open register 2, mgmt2-013 (ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md):
# the routes of a referral from the Management Team's own conduct journey.
# Not covered, because undecided: what a complaint holds; a withdrawn complaint; a decider who is party to the matter;
# where the complaint is kept. See Open questions in capabilities/management-member-complaint-intake.md.
Feature: Management member complaint intake

  Scenario: A conduct concern the Management Team has not settled comes to Governance's intake
    Given members of the Management Team have not settled a conduct concern about a member in conversation
    And the member is below C-level and does not work in Governance
    When the team refers the concern
    Then it is received in Governance's intake as a complaint
    And it is investigated in Employment & separation

  Scenario: A concern about the whole Management Team or a Governance member's disputed stake goes to Employment & separation
    Given the Management Team refers a concern about the whole team, or a disputed personal stake of someone working in Governance
    When the referral is made
    Then it goes to complaint intake in Employment & separation
    And it is not received in Governance

  Scenario: A complaint about a member below C-level is passed to Employment & separation for investigation
    Given someone raises a complaint about a Management Team member who is not a C-level executive
    When the complaint is received in Governance
    Then it is passed to Employment & separation for investigation
    And the C-level executives are named as the deciders of its outcome
    And it is not taken to the Management Team's consensus

  Scenario: A complaint about a C-level executive is taken to the board
    Given someone raises a complaint about a C-level executive
    When the complaint is received in Governance
    Then it is taken to the board, which manages an external investigator and decides the outcome
    And it is not passed to Employment & separation for investigation
    And its outcome is given to neither the CEO nor the CTO

  Scenario: A complaint about several members goes wholly to the board
    Given someone raises a complaint about several Management Team members, some at C-level and some below
    When the complaint is received in Governance
    Then the whole complaint is taken to the board

  Scenario: Protection of the complainant starts at intake
    Given a complaint about a Management Team member has been received in Governance
    When the complaint is recorded
    Then protection of the complainant is started with Organizational well-being
    And for a C-level case the board does the same

  Scenario: A coordinator or investigator who is party to the matter is replaced
    Given a named coordinator or investigator is party to a complaint
    When the complaint is handled
    Then another person takes the part

  Scenario: A report about Governance itself is not received in Governance
    Given someone raises a report about Governance itself
    When it is brought to Governance
    Then it is not received in Governance
    And the place that takes it is Human Resources

  Scenario: A complaint about someone who is not a Management Team member is not received here
    Given someone raises a conduct or wage complaint about a person who is not a Management Team member
    When it is brought to Governance
    Then it is not received as a complaint about a Management Team member
    And the place that receives it is complaint intake in Employment & separation

  Scenario: A complaint is never routed to its subject
    Given a complaint about a Management Team member has been received in Governance
    When it is routed for investigation
    Then it is never passed to the member it is about to investigate
