# id: mgmt:catalog/specification/accounting-policy-maintenance
# status: draft
# steward: TBD
# capability: mgmt:capability/accounting-policy-maintenance
# sources: ontologies/management/knowledge-graph/graph.yaml (capability description and candidate mode),
#          ontologies/management/domain-models/domain-map.md (Accounting & financial reporting; Decisions
#          from review, "Who runs the corporation's HR/payroll and finance systems?"),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/period-close stage 3;
#          mgmt:journey/finance-system-change stage 1)
# rules: mgmt:catalog/policy/books-kept-per-team-and-consolidated
# Not covered, because undecided: which accounting standards the books follow; the revenue recognition
# policy; who agrees a policy besides the accountable role holder; what a changed policy does to a closed
# period; whether the cost allocation method is an accounting policy.
# See Open questions in capabilities/accounting-policy-maintenance.md.
Feature: Accounting policy maintenance

  Scenario: A published accounting policy is what the books follow
    Given the Financial controller has set an accounting policy for a matter the books must treat
    When the policy is published
    Then the per-team books and the consolidated books follow that policy for the matter
    And the policy is documented where those who keep and read the books can find it

  Scenario: A drafted policy is not followed until the accountable role holder has set it
    Given a draft of an accounting policy has been prepared
    And the Financial controller has not set it
    When an entry is recorded for the matter the draft covers
    Then the draft is not treated as the policy the books follow

  Scenario: A policy states what the finance system must do to apply it
    Given the Financial controller has set an accounting policy that the finance system does not yet apply
    When the policy is published
    Then what the finance system must do to apply the policy is stated
    And the statement is available for the change to the finance system's configuration

  Scenario: Maintaining a policy does not change the finance system
    Given a published accounting policy states what the finance system must do to apply it
    When the policy is published
    Then the configuration of the finance system is unchanged by the publication
    And the change to the configuration is made and approved as a configuration change
