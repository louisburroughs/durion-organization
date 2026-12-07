# id: bss:catalog/specification/marketing-template-provision
# status: draft
# steward: TBD
# capability: bss:capability/marketing-template-provision
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 1),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 3),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 4),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 5),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 9)
# Roles named here are candidate roles from the graph; none is agreed.
# No scenario states how long a retired template stays readable: the notice period is not recorded.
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
    When the marketing methods steward approves the review of the templates
    Then each published template is marked to keep, to revise or to retire
    And Service catalog & service levels receives all three marks
    And a template marked to retire stays readable, marked retired, for a notice period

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
