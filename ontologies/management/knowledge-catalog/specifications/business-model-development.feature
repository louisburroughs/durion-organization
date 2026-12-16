# id: mgmt:catalog/specification/business-model-development
# status: accepted
# version: 1.0.0
# steward: mgmt:role/chief-executive-officer
# capability: mgmt:capability/business-model-development
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/knowledge-graph/graph.yaml (description, mode reason and edges of
#          the capability; mgmt:journey/business-model-revision; candidates),
#          ontologies/management/domain-models/domain-map.md (Decisions from review, "Who owns the
#          profit participation rules?" and "The Management Team sets the profit rules it is paid
#          under. Is there a check?"),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1, 2)
# rules: mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
# Not covered, because undecided: what the business model holds; what happens when a revision is not approved; a product's
# business model that no longer fits the corporate one.
# See Open questions in capabilities/business-model-development.md.
Feature: Business model development

  Scenario: A revision is drafted from evidence of how the model works in practice
    Given feedback from teams, product results or investors shows the business model is not working as intended
    When a revised corporate business model is drafted
    Then the draft rests on that evidence
    And the draft is not the corporate business model

  Scenario: A drafted revision is not the business model until it is approved
    Given a revised corporate business model has been drafted
    And those with the right to change the business model have not approved it
    When the corporate business model is asked for
    Then the model in force is given
    And the drafted revision is not given in its place

  Scenario: A revision does not change the profit participation rules
    Given a drafted revision would change a profit participation rule
    When the revision is drafted
    Then the profit participation rule is not changed by the revision
    And the change to the rule is left to Accounting & financial reporting, where the rules are set
