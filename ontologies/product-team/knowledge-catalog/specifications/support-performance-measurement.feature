# id: pt:catalog/specification/support-performance-measurement
# status: draft
# steward: TBD
# capability: pt:capability/support-performance-measurement
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode, secondary mode and mode reason,
#          role edges, relations to Customer feedback & discovery and Business analytics),
#          ontologies/product-team/domain-models/context-map.md (row "questions & complaints"; section 2),
#          ontologies/product-team/domain-models/journey-map.md (Resolving a customer complaint, stage 6;
#          Designing and reviewing the support service, stages 1 and 5),
#          pt:catalog/contract/support-request-handling
# rules: pt:catalog/invariant/consensus-not-voting,
#        bss:catalog/policy/marketing-and-analytics-methods-and-training-only
# decisions: ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 5)
# Not covered, because undecided: which measures and rules; how satisfaction is gathered and whether a
# response may name a person; support data to and analysis
# from Business analytics; measurement against promised service levels; how long results are kept.
# See Open questions in capabilities/support-performance-measurement.md.
Feature: Support performance measurement

  Scenario: Handling of support requests and complaints is measured from the recorded resolutions
    Given customer support requests and their recorded resolutions for a period are held in Customer support
    And the team has set the measures of support handling and satisfaction
    When support performance is measured for the period
    Then each measure is computed by its rule from the support records, with customers' satisfaction with the handling and resolution
    And the results are available to the Support specialist for improving support

  Scenario: Satisfaction results reach Customer feedback & discovery as customer signals
    Given support performance has been measured for a period
    When the results are recorded
    Then the satisfaction results are available to Customer feedback & discovery as customer signals
    And the Customer insight steward can use them in gathering customer needs and signals

  Scenario: Results inform the team and decide nothing
    Given support performance results have been recorded
    When they are asked for as a decision on how support changes or on the roadmap
    Then they are not given as a decision
    And changes to support are taken to the team's consensus decision, and needs to Customer need synthesis

  Scenario: The team measures its own support
    Given the team wants its support performance measured
    When Business Support is asked to do the measuring
    Then the measuring stays with the team in Customer support
    And the team may use Business Support's published analytics methods without approval

  Scenario: Complaints are reported separately, with their remedy or referral
    Given support requests for a period are held in Customer support, some of them marked as complaints
    When support performance is measured for the period
    Then complaints are reported apart from ordinary support requests
    And each complaint's report includes the remedy chosen or the dispute referral
    And the complaints are available to Customer feedback & discovery to be turned into needs
