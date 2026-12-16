# id: pt:catalog/specification/feedback-collection-and-consolidation
# status: accepted
# version: 1.0.0
# steward: pt:role/customer-insight-steward
# capability: pt:capability/feedback-collection-and-consolidation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 4 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason, role edges),
#          ontologies/product-team/domain-models/context-map.md (rows "questions & complaints",
#          "renewal & expansion signals", "feedback & needs"),
#          ontologies/product-team/domain-models/journey-map.md (Off-boarding a customer, stage 6;
#          Agreeing the product roadmap, stage 2),
#          pt:catalog/contract/customer-off-boarding (guarantee 7)
# rules: pt:catalog/invariant/consensus-not-voting
# decisions: ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-024);
#            ontologies/management/domain-models/reviews/open-register-4/README.md (pt4-024);
#            ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-26)
# Not covered, because undecided: the two minimums for aggregated feedback evidence (open register 5, P-26: not yet set); feedback straight from customers; whether feedback may name a person;
# how long feedback is kept; a customer who asks that what it said not be used; feedback that reveals a
# support matter; whether a role reviews the consolidated feedback afterwards.
# See Open questions in capabilities/feedback-collection-and-consolidation.md.
Feature: Feedback collection and consolidation

  @proposed
  Scenario: Questions, complaints and signals from support and accounts become one body of feedback
    Given the Support specialist has passed on questions and complaints from support cases
    And the Customer success partner has passed on renewal and expansion signals from accounts
    When they reach Customer feedback & discovery
    Then each is part of one body of feedback, with where it came from kept

  @proposed
  Scenario: The same feedback from several sources is held once
    Given the same customer problem has reached Customer feedback & discovery from more than one source
    When the feedback is consolidated
    Then the problem is held once in the body of feedback
    And every source it came from is kept with it

  Scenario: The reasons a departing customer gives join the body of feedback
    Given a customer is being off-boarded
    And Customer off-boarding has recorded the reasons the customer gave for leaving and passed them on
    When the reasons reach Customer feedback & discovery
    Then they are part of the body of feedback, available to Customer need synthesis

  @proposed
  Scenario: Feedback is consolidated without waiting for a person
    Given an item of feedback has reached Customer feedback & discovery
    When it is gathered and merged
    Then it is part of the body of feedback without a person approving it first

  Scenario: Consolidated feedback is not a stated need and decides nothing on the roadmap
    Given the body of feedback holds feedback on a customer problem
    When it is asked for as a stated need or as a decision on the roadmap
    Then it is not given as either
    And it is taken to Customer need synthesis to be stated as a need, or to the team's consensus for the roadmap

  # Open register 3, pt3-024 (the Q-140 fallback, accepted as an optional addition); written for open register 4, pt4-024.
  Scenario: Feedback evidence on an improvement under review is aggregated and names no person
    Given an improvement is under review in Improvement outcome review
    And the body of feedback holds feedback about that improvement
    When the Customer insight steward issues feedback evidence on it
    Then the evidence goes to Improvement outcome review only, aggregated and anonymised
    And it names no person unless the privacy check has been done for that use
    And it is not given as a stated need or a decision

  # Open register 5, P-26 (option A; draft, needs evidence). The two minimums are not yet set.
  @proposed
  Scenario: A figure below either minimum is left out of the feedback evidence
    Given feedback evidence on an improvement under review is being issued
    And one figure in it draws on fewer customers, or fewer people, than the minimum set for aggregated feedback
    When the Customer insight steward issues the evidence
    Then that figure is left out
    And every figure issued draws on at least the minimum number of customers and at least the minimum number of people
