# id: tech:catalog/specification/hiring-within-corporate-procedures
# status: draft
# steward: TBD
# capability: tech:capability/hiring-within-corporate-procedures
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/hire-approval-on-published-conditions,
#        mgmt:catalog/policy/published-roles-and-base-pay
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, "Membership & hiring");
#          ontologies/technical/domain-models/journey-map.md ("Hiring a Technical Team member", stages 2 and 7);
#          ontologies/management/domain-models/journey-map.md ("Employing a person a team has selected", stage 1);
#          ontologies/management/domain-models/domain-map.md (Decisions from review, 4 December 2026: hire approval; who makes the offer);
#          ontologies/technical/knowledge-graph/graph.yaml (the capability's mode reason and its relates_to edges)
# Not specified because undecided: a budget that does not cover the hire; a hire that does not fit corporate
#          personnel and budget procedures (not yet defined); what the team does when a hire is declined at intake
#          or the selected person withdraws; sourcing of candidates. See Open questions in the capability entry.
Feature: Hiring within corporate procedures
  Hiring selected members in line with corporate personnel and budget procedures.

  Scenario: The budget for the hire is confirmed
    Given the Technical Team has identified a staffing need
    And the team has an operating budget
    When the Team budget steward confirms the budget for the hire
    Then the confirmation of budget for the hire is recorded for the team

  Scenario: The selected hire is handed over for employment
    Given the Technical Team has selected a person by consensus for a published role
    And the budget for the hire is confirmed
    When the Membership coordinator approves the hand-over
    Then the selected hire is handed over to the Management Team for employment

  Scenario: No hire proceeds without the Membership coordinator's approval
    Given the hand-over of a selected hire has been prepared
    When the Membership coordinator has not approved it
    Then no hire is handed over to the Management Team

  Scenario: Nobody is handed over whom the team has not selected
    Given the Technical Team has not selected a person
    When a hire is prepared for hand-over
    Then no hire is handed over to the Management Team
    And the choice of person remains the team's decision

  Scenario: The team's side of hiring neither makes the offer nor employs the person
    Given the selected hire has been handed over
    When the hire proceeds
    Then the offer of employment is made by the Management Team on the team's selection
    And the employment agreement is handled in the Management Team
