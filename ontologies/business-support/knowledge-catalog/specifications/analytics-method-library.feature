# id: bss:catalog/specification/analytics-method-library
# status: accepted
# version: 1.0.0
# steward: bss:role/analytics-methods-steward
# capability: bss:capability/analytics-method-library
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 1),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 4),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 15),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-02, P-03, R-04),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-053; R-04, bss4-077)
# Roles named here are roles from the graph, accepted in approval round 4a.
# The notice period (90 days, P-02) and the review point (yearly, early if unused for six months, P-03) are
# policy content The Board set in the third open register; the apply was confirmed (CONFIRMATIONS-3.md).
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

  @proposed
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

  @proposed
  Scenario: At the scheduled review each method is marked to keep, revise or retire
    Given the scheduled review point of the library is reached
    And usage and satisfaction evidence for the methods has been gathered
    When the analytics methods steward proposes and approves the review of the methods
    Then each published analytics method is marked to keep, to revise or to retire
    And a method marked to revise stays published as last approved until a revised method is approved
    And a method marked to retire stays readable, marked retired, for 90 days after the retirement is approved
    And Service catalog & service levels receives all three marks

  Scenario: A method unused for six months is reviewed early
    Given an analytics method was published less than a year ago
    And usage reports show no use of it for six months
    Then the method's review point is reached

  Scenario: A retired method goes to the archive after its notice period
    Given a published analytics method was marked to retire at an approved review
    And 90 days have passed since the retirement was approved
    When a team looks for the method in the shared library
    Then the method is not presented as a shared method
    And the method is in the archive

  Scenario: An archived method can be read for reference
    Given a retired analytics method is in the archive
    When a team asks to read the archived method
    Then the team can read it without a request or an approval
    And it is marked "archived: for reference, not for new work"
    And it shows its retirement date and, where one exists, the method that replaced it
    And it is not presented as a shared method for new work

  Scenario: The analytics methods steward sets a method's review date
    Given the analytics methods steward approves an analytics method for publication
    When the method is published
    Then the steward records its review date, one year from publication
    And the steward brings the date forward when usage reports show no use for six months

  Scenario: A legal question raised in method help is referred to Legal
    Given a team asks for help applying a published analytics method
    And the question turns on a legal constraint
    When the analytics methods steward takes the question
    Then the steward refers it to Regulatory & compliance advisory
    And the alternatives found in Regulatory & compliance advisory go to the team subdomain that asked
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
