# id: pt:catalog/specification/campaign-management
# status: draft
# steward: TBD
# capability: pt:capability/campaign-management
# sources: ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode, secondary mode and mode reason,
#          its role edges); ontologies/product-team/domain-models/domain-map.md (Marketing; authority table; Decisions
#          from review on purchasing); ontologies/product-team/domain-models/context-map.md (Marketing channels &
#          agencies; Business analytics to Marketing, insights); ontologies/product-team/domain-models/journey-map.md
#          ("Running a marketing campaign"); pt:catalog/contract/marketing-materials-production;
#          bss:catalog/policy/marketing-and-analytics-methods-and-training-only
# Not specified because undecided: funding before a profit share exists; whether a plan needs the team's consensus;
#          the advertising and marketing-consent rules and who checks them; how an agency is engaged; how results and
#          spend reach the team budget; prospect data. See Open questions in capabilities/campaign-management.md.
Feature: Campaign management
  Planning, running and reviewing the team's campaigns through marketing channels and agencies.

  Scenario: A campaign runs only on an approved plan and spend
    Given a campaign plan has been prepared with its goals, channels, materials and spend
    When the Product marketer checks and approves the plan and its spend
    Then the campaign can be run through the marketing channels and agencies in the plan
    And AI may run it within the approved spend

  Scenario: Without an approved plan no campaign runs and nothing is spent
    Given a campaign plan has been prepared
    And the Product marketer has not approved it
    When the campaign is asked to start
    Then the campaign does not run
    And nothing is spent on it

  Scenario: A campaign is not run beyond its approved spend
    Given a campaign is running on an approved plan
    When continuing it would spend more than the approved spend
    Then the campaign does not spend beyond the approved spend
    And a changed plan and spend is put to the Product marketer for approval

  Scenario: A campaign uses only approved material
    Given a campaign is planned with pieces of marketing material
    When a piece has not been approved in Marketing materials production
    Then that piece is not used in the campaign

  Scenario: The team runs its own campaigns with Business Support's methods
    Given Business Support has published marketing methods and templates
    When the team plans a campaign
    Then the team plans, runs and reviews the campaign itself
    And Business Support provides methods, templates and training, not the campaign
