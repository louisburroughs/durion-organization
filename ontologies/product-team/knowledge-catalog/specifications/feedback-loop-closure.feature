# id: pt:catalog/specification/feedback-loop-closure
# status: accepted
# version: 1.0.0
# steward: pt:role/customer-insight-steward
# capability: pt:capability/feedback-loop-closure
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason, role edges),
#          ontologies/product-team/domain-models/journey-map.md (Agreeing the product roadmap, stages 7 to 9;
#          Turning customer feedback into roadmap needs, stage 4),
#          pt:catalog/contract/roadmap-prioritization (guarantees 1 and 2)
# rules: pt:catalog/invariant/consensus-not-voting
# decisions: ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 7; Product Evolution 19);
#            ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-046 code 52)
# Not covered, because undecided: how customers are split between the two subdomains that reach them; customers
# who have left.
# See Open questions in capabilities/feedback-loop-closure.md.
Feature: Feedback loop closure

  Scenario: Customers are told what became of their feedback once the roadmap is agreed
    Given the team has agreed its roadmap by consensus
    And customers gave feedback that the round considered
    When a reply has been drafted from the agreed roadmap and the Customer insight steward approves it
    Then the customers who gave the feedback are told what was taken up and what was not

  @proposed
  Scenario: No reply is given until a person has approved it
    Given a reply has been drafted telling a customer that its feedback was not taken up
    And the Customer insight steward has not approved it
    When the reply is to be given
    Then it is not given to the customer

  Scenario: A reply rests only on the agreed roadmap
    Given a prioritization proposal exists that the team has not agreed
    When a reply to customers is to be drafted
    Then nothing in the proposal is reported to customers as taken up or not taken up

  Scenario: Account customers hear the outcome through the Customer success partner
    Given a reply to an account customer has been approved
    When it is given
    Then it reaches the customer through the Customer success partner

  Scenario: Customers hear the outcome through Customer success & accounts and Customer support
    Given a reply has been approved
    When it is given
    Then it reaches customers through Customer success & accounts and Customer support
    And it does not go directly from Customer feedback & discovery

  @proposed
  Scenario: A declined reply is not given
    Given a reply has been drafted from the agreed roadmap
    When the Customer insight steward declines it
    Then it is not given to the customer

  Scenario: Feedback not yet in the body of feedback is added before a reply
    Given a customer gave feedback that is not yet in the body of feedback
    When a reply to the customer about that feedback is to be drafted
    Then the feedback is first added to the body of feedback through Feedback collection and consolidation
    And no reply about it is given before it is there

  # Open register 3, pt3-046 code 52 (ROUND-2-OUTCOME 2.2): the cases settled in this capability.
  Scenario: Feedback the round did not consider is acknowledged and kept
    Given a customer gave feedback that the round did not consider
    When a reply to the customer is drafted and approved
    Then the reply says the feedback was received and is kept for a later round

  Scenario: A reply promises no date before the item is handed to planning
    Given a reply concerns an improvement on the agreed roadmap
    And the roadmap item has not been handed to planning
    When the reply is drafted
    Then it promises no date

  Scenario: A customer who asked not to be contacted gets no reply
    Given a customer gave feedback and asked not to be contacted
    When replies for the round are given
    Then that customer gets no reply
