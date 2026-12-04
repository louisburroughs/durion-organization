# id: bss:catalog/specification/vacancy-definition
# status: draft
# steward: TBD
# capability: bss:capability/vacancy-definition
# rules: mgmt:catalog/policy/hiring-within-corporate-procedures, mgmt:catalog/policy/published-roles-and-base-pay,
#        pt:catalog/invariant/consensus-not-voting (as the Business Support domain map and the operating model extend it to this team)
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Consensus decisions & escalation", "Membership & hiring");
#          ontologies/business-support/domain-models/journey-map.md ("Hiring a Business Support Team member", stages 1 to 3);
#          ontologies/business-support/knowledge-graph/graph.yaml (the capability, its mode reason and its role edges);
#          mgmt:catalog/contract/hiring-procedures (guarantee 1)
# Not specified because undecided: whether opening a vacancy needs a Management Team step beyond following the procedures;
#          a vacancy whose budget is not confirmed; a vacancy that does not fit corporate personnel and budget procedures
#          (not yet defined); what follows when the role is not published (whether a team may request a new role);
#          a vacancy that is withdrawn or changed. See Open questions in capabilities/vacancy-definition.md.
Feature: Vacancy definition
  Describing the role the team needs to fill and asking for the vacancy to be opened under the corporate hiring procedures.

  Background:
    Given the Management Team has published the hiring procedures
    And the Business Support Team has identified a staffing need

  Scenario: The team's vacancy is opened for a published role within the hiring procedures
    Given the Business Support Team has agreed by consensus to open a vacancy
    And the role the team needs to fill is in the published role and pay frameworks
    And the Business Support budget steward has confirmed the budget for the vacancy
    And the role description has been approved
    When the Business Support membership coordinator asks for the vacancy to be opened
    Then the vacancy is opened within corporate hiring procedures for that published role
    And the vacancy carries the published base pay for the role

  Scenario: No vacancy is defined without the team's consensus
    Given the Business Support Team has not agreed by consensus to open a vacancy
    When a vacancy is to be defined for the staffing need
    Then no role description is put forward
    And no vacancy is opened

  Scenario: A role description is not put forward until it is approved
    Given the Business Support Team has agreed by consensus to open a vacancy
    And a role description has been drafted from the staffing need
    And the role description has not been approved
    When the vacancy is to be opened
    Then the vacancy is not asked to be opened on the drafted role description

  Scenario: No vacancy is opened for a role that is not published
    Given the Business Support Team has agreed by consensus to open a vacancy
    And the role the team needs to fill is not in the published role and pay frameworks
    When the Business Support membership coordinator asks for the vacancy to be opened
    Then no vacancy is opened for that role
    And the vacancy definition sets no role and no base pay of its own
