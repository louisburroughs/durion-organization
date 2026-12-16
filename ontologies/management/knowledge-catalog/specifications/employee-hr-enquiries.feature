# id: mgmt:catalog/specification/employee-hr-enquiries
# status: accepted
# version: 1.0.0
# steward: mgmt:role/payroll-and-benefits-administrator
# capability: mgmt:capability/employee-hr-enquiries
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/knowledge-graph/graph.yaml (description, mode reason and edges of the capability),
#          ontologies/management/domain-models/domain-map.md (Decisions from review: employee relations;
#          a team member's long absence),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/long-absence stage 1;
#          mgmt:journey/employee-hr-enquiry; mgmt:journey/wage-complaint stage 1),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 16)
# rules: mgmt:catalog/policy/published-roles-and-base-pay, mgmt:catalog/policy/obligations-published-once-for-every-domain
# Not covered, because undecided: what makes a question sensitive or disputed; the limits the AI agent
# answers within; a question about another person or from someone who is not the employee concerned;
# a privacy request; which role a question goes to when it goes to a person.
# See Open questions in capabilities/employee-hr-enquiries.md.
Feature: Employee HR enquiries

  Scenario: An employee's question is answered from records and published rules
    Given an employee asks a question about their pay, benefits, leave or employment
    And the employee's records and the published rules hold the answer
    When the question is answered
    Then the employee has an answer that rests on those records and published rules
    And answering changes no pay, leave, benefit or employment agreement

  Scenario: A sensitive or disputed question goes to a person
    Given an employee asks a question that is sensitive or disputed
    When the question is received
    Then the question is passed to a person in Human Resources
    And the AI agent does not settle it

  Scenario: A health or leave enquiry goes to a person first
    Given an employee asks a question about their health or their leave
    When the question is received
    Then the question is passed to a person in Human Resources first
    And the AI agent does not answer it on its own

  @proposed
  Scenario: A question that records and published rules do not answer goes to a person
    Given an employee asks a question about their pay, benefits, leave or employment
    And neither the employee's records nor the published rules hold the answer
    When the question is received
    Then no answer is made up
    And the question is passed to a person in Human Resources

  Scenario: An enquiry that is really a complaint is passed on
    Given an employee's enquiry is a complaint about conduct or pay
    When the enquiry is received
    Then the complaint is passed to complaint intake in Employment & separation
    And the complaint is not investigated or decided as an enquiry

  Scenario: Notice of a long absence that arrives as an enquiry is passed to leave administration
    Given an employee tells Human Resources that they will be or have been away for a long period
    When the enquiry is received
    Then the notice of the absence is passed to leave administration in Payroll & benefits
    And the enquiry administers no leave and plans no cover in the employee's team
