# id: mgmt:catalog/specification/complaint-intake
# status: accepted
# version: 1.0.0
# steward: mgmt:role/employee-relations-investigator
# capability: mgmt:capability/complaint-intake
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Employment & separation row; Decisions from review,
#          "Who owns employee relations ...?", "Who handles a complaint about a Management Team member?"),
#          ontologies/management/domain-models/journey-map.md (Handling a conduct complaint; Handling a wage complaint),
#          ontologies/management/knowledge-graph/graph.yaml (description, mode reason, relates_to edges),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 5; Team Management 8, 9),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Management 14)
# rules: mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance,
#        mgmt:catalog/policy/people-risk-reported-in-aggregate-only
# Not covered, because undecided: what a complaint holds; who says a
# matter is a peer disagreement; a withdrawn complaint; how long the record is kept.
# See Open questions in capabilities/complaint-intake.md.
Feature: Complaint intake

  Scenario: A complaint about the whole Management Team is received here
    Given a complaint or concern is about the whole Management Team, and not about a C-level executive alone
    When it is brought to complaint intake
    Then a person receives it and it is recorded in Employment & separation
    And it is not sent to Governance's intake

  Scenario: A complaint raised in coaching is brought by the person
    Given a complaint surfaces in Business Support's conflict coaching
    And the law does not put the employer on notice of it
    When the complaint reaches complaint intake
    Then it has been brought by the person who raised it
    And intake asks coaching for nothing about it

  Scenario Outline: Intake accepts complaints from employees and from people outside the workforce
    Given <person> raises a conduct or wage complaint about someone who is not a Management Team member
    When the complaint is brought to complaint intake
    Then a person receives it and it is recorded in Employment & separation
    And the person who raised it is handed over for protection in Organizational well-being at intake

    Examples:
      | person            |
      | an employee       |
      | a former employee |
      | an applicant      |
      | a contractor      |

  Scenario: A peer disagreement is offered conflict coaching
    Given a matter brought to complaint intake is a disagreement between peers
    When it is received
    Then the person is offered conflict coaching in Business Support's Conflict coaching & advice
    And it is not passed on for investigation as a complaint

  Scenario: A complaint about a member of Governance is a report about Governance
    Given someone raises a complaint about a member of Governance
    When it is brought to complaint intake
    Then it is not recorded as a conduct complaint
    And governance report handling receives it as a report about Governance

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

  # Third open register, R-25 (The Board, 10 December 2026)
  Scenario: A holder of the intake role who is named in the complaint does not take it
    Given a complaint names a holder of the Employee relations investigator role
    And another holder of that role is not named in it
    When the complaint is received
    Then the holder who is not named takes it from intake to investigation
    And the holder who is named does not record it or pass it on
