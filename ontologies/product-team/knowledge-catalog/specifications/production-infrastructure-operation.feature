# id: pt:catalog/specification/production-infrastructure-operation
# status: accepted
# version: 1.0.0
# steward: pt:role/delivery-engineer
# capability: pt:capability/production-infrastructure-operation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 5 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; bss:catalog/policy/access-follows-access-policy; bss:catalog/policy/emergency-access-not-held-in-identity-access-management; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 12); ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 13)
# Roles are from the Product Team and Business Support graphs (accepted, approval round 4a). No times or thresholds are stated because none is recorded.
# The approval by the Delivery engineer rests on the graph's candidate mode (AI-led and human-approved) and its reason.
# Not specified because undecided: when the handing-over members' access is removed in a transfer and which team's
#          Delivery engineer approves; whether provider
#          accounts and arrangements pass with the product; what happens when a provider is unavailable.
Feature: Production infrastructure operation
  Running the product's production hosting and services, including its cloud
  and technology providers and access to them.

  # Context map: DevOps to SRE, operational signals.
  Scenario: Running production gives SRE its operational signals
    Given the product's production hosting and services are running
    Then operational signals from production are available to the Site reliability engineer

  @proposed
  Scenario: A change to production takes effect only once the Delivery engineer has approved it
    Given a change to the product's production hosting or services has been drafted
    And the Delivery engineer has not approved it
    Then production runs as it did before the draft
    When the Delivery engineer approves the change
    Then the change takes effect in production

  # Journey: pt:journey/production-access, stages 1 and 2. Rule: bss policies/access-follows-access-policy.
  @proposed
  Scenario: A member's need for production access is passed on as an access request and is not granted here
    Given a member of the Product Team needs access to the product's production systems or providers
    When the Delivery engineer approves the request
    Then an access request for that member is passed to Identity & access management
    And no access is granted within Production infrastructure operation

  # Journey: pt:journey/product-transfer, stage 3.
  @proposed
  Scenario: Access for the receiving team is asked for when a product is transferred
    Given the Management Team has decided to transfer the product to a receiving team
    And a member of the receiving team needs access to the product's production systems or providers
    When operation of the product is transferred
    Then an access request for that member is passed to Identity & access management once the Delivery engineer has approved it
    And the transfer decision grants nobody access by itself
    And the product's production hosting and services keep running

  # Decisions from review: "What is reserved to the Management Team in an emergency?"
  Scenario: Break-glass access is not held in DevOps
    Given emergency access to a critical production account is needed
    When it is asked for from Production infrastructure operation
    Then no break-glass access is given there
    And the request is directed to the Management Team, which holds break-glass access

  # Product Team decisions-steward-survey.md, Product Development 12; pt:journey/product-retirement, stage 7.
  Scenario: A retired product is switched off only once every customer environment closure is settled
    Given the Management Team has decided to retire the product
    And a customer environment closure is neither confirmed nor recorded as an exception
    When the product's switch-off is asked for
    Then the product is not switched off

  # Product Team decisions-steward-survey.md, Product Development 12; bss policy retention-schedule-and-legal-holds-reach-everything.
  @proposed
  Scenario: Data under a legal hold is preserved before the product is switched off
    Given every customer environment closure is confirmed or recorded as an exception
    And a legal hold covers data held in the product
    When the product's switch-off is asked for
    Then the data under the hold is preserved first
    And only then is the product switched off on the Delivery engineer's approval

  # Product Team decisions-steward-survey.md, Product Evolution 13: Product retirement execution holds the plan and
  # orders the switch-off; Production infrastructure operation carries it out.
  @proposed
  Scenario: The switch-off is carried out on Product retirement execution's order
    Given every customer environment closure is confirmed or recorded as an exception
    And data under any legal hold is preserved
    And Product retirement execution has not ordered the switch-off
    When the product's switch-off is asked for
    Then the product is not switched off
    When Product retirement execution orders the switch-off
    And the Delivery engineer approves it
    Then the product is switched off

  # Third open register pt3-047 (production-change-approval-scope); contract guarantee 10.
  Scenario: An automatic adjustment inside approved limits needs no further approval
    Given the Delivery engineer has approved limits within which production adjusts itself
    When production adjusts itself automatically inside those limits
    Then the adjustment takes effect without a further approval
    When a change to production would go outside those limits
    Then it takes effect only once the Delivery engineer has approved it
