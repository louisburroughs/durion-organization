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
    When the template is published
    Then Product Teams can pick the template up for their own marketing
    And no team needs an approval to use it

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
