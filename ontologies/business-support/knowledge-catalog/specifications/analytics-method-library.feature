# id: bss:catalog/specification/analytics-method-library
# status: draft
# steward: TBD
# capability: bss:capability/analytics-method-library
# Roles named here are candidate roles from the graph; none is agreed.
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
