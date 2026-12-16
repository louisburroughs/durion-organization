# id: mgmt:catalog/specification/hiring-procedures
# status: accepted
# version: 1.0.0
# steward: mgmt:role/people-and-pay-framework-steward
# capability: mgmt:capability/hiring-procedures
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources; Talent acquisition),
#          ontologies/management/domain-models/context-map.md (Product Teams, Business Support Team and Compliance links to Talent acquisition),
#          mgmt:rag/organizational-operating-model (section 08; evidence, working draft)
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/published-roles-and-base-pay
# Not covered, because undecided: what the procedures require, who approves them, and what happens
# when a hire does not fit them. See Open questions in capabilities/hiring-procedures.md.
Feature: Hiring procedures

  Scenario: A team opens a vacancy within the published hiring procedures
    Given the hiring procedures are published for every team
    And a Product Team has agreed by consensus that it needs a new member
    When the Membership coordinator opens the vacancy
    Then the vacancy is opened within the published hiring procedures
    And the vacancy is for a role in the published role and pay frameworks

  Scenario: The procedures leave the choice of person to the team
    Given a Product Team is hiring within the published hiring procedures
    When the team selects a candidate
    Then the selection is the team's own decision
    And the hiring procedures do not name or choose the person

  Scenario: Employment rules reach the procedures through Compliance
    Given a change in employment rules that affects hiring is published in Compliance
    When the People and pay framework steward revises the hiring procedures
    Then the published hiring procedures reflect the changed employment rules
    And every team hires within the revised procedures from then on

  Scenario: Business Support equips teams from the current procedures
    Given the hiring procedures have been revised and published
    When the hiring training and screening criteria are aligned in Business Support's People Enablement
    Then the training and screening that teams receive match the published hiring procedures
    And the hiring decision still stays with the team
