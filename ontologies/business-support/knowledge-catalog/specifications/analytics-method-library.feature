# id: bss:catalog/specification/analytics-method-library
# status: draft
# steward: TBD
# capability: bss:capability/analytics-method-library
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 1),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 4),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 15)
# Roles named here are candidate roles from the graph; none is agreed.
# No scenario states how long a retired method stays readable: the notice period is not recorded.
Feature: Analytics method library
  The shared analytics methods are published and kept current, and
  Product Teams and the Management Team use them to produce their own
  analysis.

  Scenario: An approved analytics method is published for every team
    Given a shared analytics method has been drafted
    And the analytics methods steward has approved it
    When the method is published in the shared library
    Then Product Teams and the Management Team can pick the method up
    And no team needs an approval to use it

  Scenario: A method that is not approved is not published
    Given a new or revised analytics method has been drafted
    And the analytics methods steward has not approved it
    When a team picks up the shared analytics methods
    Then the team receives only methods that were approved
    And the draft is not among them

  Scenario: A method whose data-use check has not passed is not published
    Given a new or changed analytics method has been drafted
    And its data-use check has not passed
    When the method is to be published
    Then the method is not published
    And what was last published stays the published method

  Scenario: At the scheduled review each method is marked to keep, revise or retire
    Given the scheduled review point of the library is reached
    And usage and satisfaction evidence for the methods has been gathered
    When the analytics methods steward approves the review of the methods
    Then each published analytics method is marked to keep, to revise or to retire
    And a method marked to revise stays published as last approved until a revised method is approved
    And a method marked to retire stays readable, marked retired, for a notice period
    And Service catalog & service levels receives all three marks

  Scenario: A legal question raised in method help is referred to Legal
    Given a team asks for help applying a published analytics method
    And the question turns on a legal constraint
    When the analytics methods steward takes the question
    Then the steward refers it to Regulatory & compliance advisory
    And the alternatives Legal finds go to the team subdomain that asked
    And if no compliant path is found the team decides with Legal's advice on record
    And the legal obligations still bind the team

  Scenario: The team produces its own analysis, Business Support does not
    Given a team holds a published analytics method
    When Business Support is asked to produce the team's analysis
    Then Business Support declines
    And the team still holds the method
    And the analysis stays the team's own work

  Scenario: The Management Team gathers its own market intelligence with the methods
    Given the corporate strategy is due for renewal
    And shared analytics methods are published
    When the Management Team gathers market intelligence
    Then the Management Team uses the published methods itself
    And Business Support gathers and interprets no market intelligence for it
