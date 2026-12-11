# id: bss:catalog/specification/reporting-standards-definition
# status: draft
# steward: TBD
# capability: bss:capability/reporting-standards-definition
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 10)
# Roles named here are candidate roles from the graph; none is agreed.
# No scenario says which standards are needed for company-wide reporting, or who
# says so: that is open (entry, open question 1).
Feature: Reporting standards definition
  The reporting standards and common metric definitions are published once,
  so that teams report the same way and results compare like with like,
  and each team produces its own reports with them.

  Scenario: A published reporting standard is available to every team without an approval
    Given a reporting standard with its common metric definitions is published
    When a team or Product economics & profit participation looks for how to report a measure
    Then it receives the published reporting standard
    And no team needs an approval to use it

  Scenario: A draft standard is not presented as a published one
    Given a new or changed reporting standard has been drafted
    And the analytics methods steward has not settled it
    When a team looks for the reporting standards
    Then the team receives only published standards
    And the draft is not among them

  Scenario: Product economics holds the same standard the teams report by
    Given a reporting standard is published
    When the product economics analyst builds a team's product-level P&L for a closed period
    Then Product economics & profit participation holds the same published standard
    And the standard decides no team's figures and changes nothing in the books

  Scenario: An inconsistency is cleared by clarifying the standard, not by correcting a team's numbers
    Given two teams report the same measure differently
    And the cause is that the reporting standard can be read in more than one way
    When the analytics methods steward clarifies the standard
    Then the clarified standard is published for every team
    And Business Support neither judges nor corrects either team's numbers

  Scenario: A shared reporting standard is adopted by choice
    Given a reporting standard is published as a shared definition
    And it has not been approved by the Management Team's Standards
    When a team reports a measure the standard covers
    Then the team may adopt the standard or report differently
    And Business Support does not require the team to conform

  Scenario: A standard needed for company-wide reporting binds once Standards approves it
    Given a reporting standard is needed for company-wide reporting
    When the Management Team's Standards approves it
    Then the standard binds every team
    And until it is approved it stays a shared definition that binds no team

  Scenario: The team produces its own report, Business Support does not
    Given a team holds the published reporting standards
    When Business Support is asked to produce the team's report or figures
    Then Business Support declines
    And the report and its figures stay the team's own work

  # Fifth open register (bss5-037, Proposal): the archive operations of a retired standard.
  Scenario: A retired reporting standard goes to the archive after its notice period
    Given a published reporting standard was marked to retire at an approved review
    And 90 days have passed since the retirement was approved
    And the analytics methods steward has confirmed the move
    When a team looks for the standard among the published standards
    Then the standard is not presented as a published standard
    And the standard is in the archive

  Scenario: An archived reporting standard can be read for reference
    Given a retired reporting standard is in the archive
    When a team or Product economics & profit participation asks to read the archived standard
    Then it can read it without a request or an approval
    And it is marked "archived: for reference, not for new work"
    And it shows its retirement date and, where one exists, the standard that replaced it
    And it is not presented as a published standard for new reporting
