# id: pt:catalog/specification/support-performance-measurement
# status: accepted
# version: 1.0.0
# steward: pt:role/support-specialist
# capability: pt:capability/support-performance-measurement
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode, secondary mode and mode reason,
#          role edges, relations to Customer feedback & discovery and Business analytics),
#          ontologies/product-team/domain-models/context-map.md (row "questions & complaints"; section 2),
#          ontologies/product-team/domain-models/journey-map.md (Resolving a customer complaint, stage 6;
#          Designing and reviewing the support service, stages 1 and 5),
#          pt:catalog/contract/support-request-handling
# rules: pt:catalog/invariant/consensus-not-voting,
#        bss:catalog/policy/marketing-and-analytics-methods-and-training-only
# decisions: ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 5);
#            ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-39);
#            ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-27), FINAL-SET.md (pt5-056)
# Not covered, because undecided: the satisfaction answer scale and business or calendar hours (P-27, not yet set); support data to and analysis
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

  # Open register 4, P-39 (The Board, 11 December 2026; draft): the measures.
  Scenario: Support is measured monthly by five handling measures and one satisfaction measure
    Given customer support requests and their recorded resolutions for a month are held in Customer support
    And the team has not changed P-39's list of measures by consensus
    When support performance is measured for the month
    Then time to first response, time to resolution, the share resolved without escalation and the share reopened within 30 days are computed
    And the number of complaints is computed and reported apart
    And the share of customers satisfied is computed from the answers to the one optional question asked after resolution

  Scenario: Results are totals and name no customer contact
    Given support performance has been measured for a month
    When the results are recorded or passed to Customer feedback & discovery
    Then each result is a total for the period
    And no result names a customer contact or ties a satisfaction answer to a person

  # Open register 5, P-27 (option A; draft). The answer scale and business or calendar hours are not yet set;
  # the 30-day reopen window is P-39's figure, not sourced.
  Scenario: Each support measure is computed monthly by its rule over the whole team
    Given cases recorded resolved in a calendar month are held in Customer support
    When support performance is measured for that month
    Then time to first response and time to resolution are given as medians over those cases
    And the share resolved without escalation is the cases never escalated out of Customer support divided by all resolved cases
    And the share reopened is the cases reopened within the reopen window divided by the cases resolved in the month that ends one window earlier
    And complaints are counted and reported apart
    And satisfaction is the share of responses that say satisfied
    And the results are for the whole team

  # Open register 5, pt5-056 (draft; needs evidence, pt5-089).
  Scenario: The satisfaction question is asked once, in the case's own channel
    Given a support case has been recorded as resolved
    When the one satisfaction question is asked
    Then it is asked once, in the channel the case was handled in
    And no reminder is sent and no phone call or text message is used
    And the responses are held only as monthly totals
