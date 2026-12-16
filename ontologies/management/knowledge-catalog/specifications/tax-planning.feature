# id: mgmt:catalog/specification/tax-planning
# status: accepted
# version: 1.0.0
# steward: mgmt:role/financial-controller
# capability: mgmt:capability/tax-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Tax & statutory filings; Capital planning;
#          Decisions from review, degree of automation),
#          ontologies/management/domain-models/context-map.md (Compliance to Tax & statutory filings, "Tax rules",
#          "Filings follow the law"),
#          ontologies/management/domain-models/journey-map.md (Filing tax returns and statutory financial filings,
#          stage 1; Registering for tax where Durion newly creates an obligation, stages 1 and 2),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode, provider and relates_to links),
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 11, 12)
# rules: mgmt:catalog/policy/obligations-published-once-for-every-domain
# Not covered, because undecided: what a tax plan holds and how often it is made; how the outside tax firm
# is engaged (one firm advises on planning: Finance & Investor Relations 11); how where employees work
# reaches Tax & statutory filings; what is passed to Capital planning and when; which states and provinces
# are involved.
# See Open questions in capabilities/tax-planning.md.
Feature: Tax planning

  Scenario: The obligations due rest on the tax rules Compliance publishes
    Given a filing obligation falls due
    And the tax rules for the corporation's jurisdictions have been published from Compliance in the obligations register
    When the Financial controller plans the corporation's tax position
    Then the obligations due in the plan are those the published tax rules give for those jurisdictions
    And no tax rule is decided in Tax & statutory filings

  Scenario: No obligation is assumed absent because the register is silent
    Given a jurisdiction where the corporation's people, customers or revenue are located
    And nothing is published in the obligations register for that jurisdiction
    When the tax position is planned
    Then the plan does not record that the jurisdiction creates no obligation
    And the jurisdiction is put to Compliance to be identified

  Scenario: A new location is taken into the plan
    Given a team hires in a new state, or customers or revenue arrive from a new state or from Canada
    When the new location is detected
    Then the Financial controller assesses the obligation it may create against the tax rules Compliance publishes

  @proposed
  Scenario: The plan is decided by the Financial controller, not by the adviser or the AI
    Given the outside adviser or an AI agent has proposed a tax position
    When the position is to stand in the plan
    Then the Financial controller has decided it

  Scenario: Expected tax payments go to Capital planning, and nothing is paid here
    Given the plan shows expected tax payments
    When the plan is decided
    Then the expected tax payments are passed to Capital planning for the cash plan
    And no tax is paid from Tax & statutory filings
