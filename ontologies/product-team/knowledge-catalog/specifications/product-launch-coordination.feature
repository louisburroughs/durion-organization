# id: pt:catalog/specification/product-launch-coordination
# status: accepted
# version: 1.0.0
# steward: pt:role/product-marketer
# capability: pt:capability/product-launch-coordination
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (the capability, its description, mode and mode reason, its relations and role edges);
#          ontologies/product-team/domain-models/journey-map.md ("Launching a product or major release to market", trigger, outcome, stages 1 and 4;
#          "Preparing customers and support for a release", stage 4);
#          pt:catalog/invariant/consensus-not-voting; pt:catalog/contract/roadmap-item-handoff;
#          pt:catalog/contract/release-deployment; pt:catalog/contract/release-planning-and-rollback;
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 10; Customer Experience 10)
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-109: the billing setup is a condition
#          of sales readiness, see specifications/sales-readiness-confirmation.feature);
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-51, pt3-056);
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-003)
# Not specified because undecided: whether the market launch
#          waits for deployment. See Open questions in capabilities/product-launch-coordination.md.
# Settled: launch messages pass no disclosure gate (Marketing & Analytics Enablement 9).
Feature: Product launch coordination
  Preparing and running the market launch of a product or major release,
  checking that the team is ready for it and reviewing it afterwards.

  Scenario: What is launched and when comes from the roadmap
    Given the Roadmap steward has handed on a confirmed roadmap item scheduling a release for customers
    When the Product marketer takes in the launch
    Then the launch carries the content and timing the roadmap item states
    And launch coordination changes neither the content nor the timing of the release

  Scenario: A launch is ready only when sales, support and education have each confirmed readiness
    Given a launch has been taken in
    And the team's positioning is agreed, the marketing material is approved and the plans for the release are agreed
    When the Account executive has confirmed sales readiness
    And it has been confirmed through release education readiness in Customer Experience that support and education are ready
    Then the launch readiness is recorded as confirmed in every area

  Scenario: An area that has not confirmed is not recorded as ready
    Given a launch has been taken in
    When one of sales, support or education has not confirmed its readiness
    Then the launch readiness is not recorded as confirmed
    And that area's readiness is not confirmed in Marketing on its behalf

  Scenario: Support and education readiness come from release education readiness
    Given a launch has been taken in
    When the launch's readiness check needs support and education readiness
    Then it takes Customer Experience's result of release education readiness
    And it does not call a support readiness or training readiness capability directly

  @proposed
  Scenario: AI tracks readiness and drafts the review but decides nothing
    Given AI has tracked the readiness checklists and drafted a launch review
    When no person has made the launch decision or recorded the review
    Then the launch has not been decided to go
    And the drafted review is not the launch review

  Scenario: The team decides the launch by consensus
    Given every area has confirmed its readiness for the launch
    When the team reaches consensus that the launch goes
    And the consensus is recorded in the Team decision record
    Then the launch decision is recorded as go
    And no launch goes ahead before the team's consensus is recorded

  Scenario: An area that is not ready: the team decides to wait or go without it
    Given one of sales, support or education has not confirmed its readiness
    When the team decides by consensus whether to wait or to go without that area
    Then the launch waits, unless the team has decided to go without the area
    And a launch that goes without an area records which area it went without

  Scenario: The launch is reviewed afterwards
    Given the launch has run
    And post-launch results have passed from Business analytics to Marketing
    When the Product marketer records the launch review on stage 6
    Then the launch review is recorded in Marketing
    And nothing in the review changes the agreed roadmap

  Scenario: Each area's confirmation means its minimum list is met
    Given the policy sets a minimum list for sales and for support
    And the team may have added items for this launch
    When launch coordination tracks readiness
    Then an area's readiness is recorded as confirmed only when that area confirms its own list is met
    And launch coordination confirms no item for another area
