# id: mgmt:catalog/specification/complaint-intake
# status: draft
# steward: TBD
# capability: mgmt:capability/complaint-intake
# sources: ontologies/management/domain-models/domain-map.md (Employment & separation row; Decisions from review,
#          "Who owns employee relations ...?", "Who handles a complaint about a Management Team member?"),
#          ontologies/management/domain-models/journey-map.md (Handling a conduct complaint; Handling a wage complaint),
#          ontologies/management/knowledge-graph/graph.yaml (description, mode reason, relates_to edges)
# rules: mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance,
#        mgmt:catalog/policy/people-risk-reported-in-aggregate-only
# Not covered, because undecided: what a complaint holds; a complaint from someone who is not a current employee;
# a person at intake named in the complaint; complaint or peer disagreement; a withdrawn complaint; how long the
# record is kept. See Open questions in capabilities/complaint-intake.md.
Feature: Complaint intake

  Scenario: A conduct complaint is received by a person, recorded and passed on
    Given an employee in any team raises a conduct complaint about someone who is not a Management Team member
    When the complaint is brought to complaint intake
    Then a person receives it and it is recorded in Employment & separation
    And it is passed on for investigation
    And the person who raised it is handed over for protection and support in Organizational well-being

  Scenario: A wage complaint is received and recorded for investigation against time and pay records
    Given an employee complains they were not paid correctly
    When the complaint is brought to complaint intake, directly or passed on from an HR enquiry
    Then it is recorded in Employment & separation as a wage complaint
    And it is passed on for investigation
    And it is not answered as an HR enquiry

  Scenario: A complaint about a Management Team member is not received here
    Given an employee raises a complaint about a Management Team member
    When it is brought to complaint intake
    Then it is not recorded here
    And the person who brought it is told that such complaints are received in Governance

  Scenario: A report about Governance is not taken in as a conduct complaint
    Given someone raises a report about Governance itself
    When it is brought to complaint intake
    Then it is not recorded as a conduct complaint
    And it stays in Human Resources, where governance report handling receives it

  Scenario: Nothing about the people concerned leaves Human Resources
    Given a complaint is recorded in Employment & separation
    When someone outside Human Resources asks for it
    Then nothing about the person who raised it or the person it is about is returned
    And only complaint trends in aggregate reach people-risk reporting
