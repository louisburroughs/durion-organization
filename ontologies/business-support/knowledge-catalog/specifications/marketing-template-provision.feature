# id: bss:catalog/specification/marketing-template-provision
# status: accepted
# version: 1.0.0
# steward: bss:role/marketing-methods-steward
# capability: bss:capability/marketing-template-provision
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 1),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 3),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 4),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 5),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 9),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-02, P-03, R-04),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-053; R-04, bss4-077)
# Roles named here are roles from the graph, accepted in approval round 4a.
# The notice period (90 days, P-02) and the review point (yearly, early if unused for six months, P-03) are
# policy content The Board set in the third open register; the apply was confirmed (CONFIRMATIONS-3.md).
Feature: Marketing template provision
  Reusable marketing templates are approved and published once, and each
  team adapts them for its own product and produces its own marketing.

  Scenario: An approved marketing template is published for teams to adapt
    Given a marketing template has been drafted on a team's method need
    And the marketing methods steward has approved it
    And its advertising, consent and privacy check has passed
    When the template is published
    Then Product Teams and the Management Team can pick the template up for their own marketing
    And no team needs an approval to use it

  Scenario: A template whose check has not passed is not published
    Given a new or changed marketing template has been drafted
    And its advertising, consent and privacy check has not passed
    When the template is to be published
    Then the template is not published
    And the last approved release of that template stays the published one

  Scenario: At the scheduled review each template is marked to keep, revise or retire
    Given the scheduled review point of the library is reached
    When the marketing methods steward proposes and approves the review of the templates
    Then each published template is marked to keep, to revise or to retire
    And Service catalog & service levels receives all three marks
    And a template marked to retire stays readable, marked retired, for 90 days after the retirement is approved

  Scenario: A template unused for six months is reviewed early
    Given a marketing template was published less than a year ago
    And usage reports show no use of it for six months
    Then the template's review point is reached

  Scenario: A retired template goes to the archive after its notice period
    Given a published template was marked to retire at an approved review
    And 90 days have passed since the retirement was approved
    When a team looks for the template
    Then the template is not presented as a shared template
    And the template is in the archive

  Scenario: An archived template can be read for reference
    Given a retired marketing template is in the archive
    When a team asks to read the archived template
    Then the team can read it without a request or an approval
    And it is marked "archived: for reference, not for new work"
    And it shows its retirement date and, where one exists, the template that replaced it
    And it is not presented as a shared template for new work

  Scenario: The marketing methods steward sets a template's review date
    Given the marketing methods steward approves a marketing template for publication
    When the template is published
    Then the steward records its review date, one year from publication
    And the steward brings the date forward when usage reports show no use for six months

  Scenario: A template whose built-in rule has changed is flagged, not withdrawn
    Given a published template carries a constraint that has changed
    And the updated template has not yet been approved
    When a team picks up the template
    Then the template is still available, flagged as carrying a superseded constraint
    And teams using it are told, and each team re-checks its own material

  Scenario: The corporate brand's usage rules are advice in a template
    Given the corporate brand's usage rules have not been approved as a standard
    When a template refers to them
    Then the template carries them as advice
    And the team's adaptation of the template is not conditioned on them

  @proposed
  Scenario: A template that is not approved is not published
    Given a new or revised marketing template has been drafted
    And the marketing methods steward has not approved it
    When a team picks up the shared marketing templates
    Then the team receives only templates that were approved
    And the last approved release of that template stays the published one

  Scenario: The team adapts the template to its own product
    Given a Product Team holds a published marketing template
    When the product marketer adapts the template for the team's product
    Then the adaptation is the team's own work
    And Business Support neither makes nor approves the adaptation
    And the product brand stays with the team

  Scenario: Business Support does not produce the team's marketing
    Given a Product Team holds a published marketing template
    When Business Support is asked to produce the team's campaign or marketing material from it
    Then Business Support declines
    And the team still holds the template
    And the marketing stays the team's own work
