# id: pt:catalog/specification/on-call-and-operating-procedures
# status: accepted
# version: 1.0.0
# steward: pt:role/site-reliability-engineer
# capability: pt:capability/on-call-and-operating-procedures
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 5 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/contract/product-handover
# Roles are from the Product Team graph (accepted, approval round 4a). No hours, response times or rotation are stated because none is recorded.
# That members agree among themselves, and that the Site reliability engineer approves runbooks, rest on the graph's
# candidate mode (AI-assisted, with AI-led and human-approved for runbooks) and its reason.
# Not specified because undecided: who answers for the product out of hours between the transfer decision and the
#          receiving members taking on duty; what happens when no member agrees to be on call; how on-call is
#          compensated or balanced; what the on-call members are given to reach security operations.
Feature: On-call and operating procedures
  Arranging who answers for the product outside working hours and keeping the
  runbooks they work from.

  # Journey: pt:journey/on-call-arrangement, stage 1. Graph edge to Responsibilities & TMLUs.
  @proposed
  Scenario: On-call duty is taken on by agreement among the members and recorded
    Given the members of the Product Team have agreed among themselves who is on call for the product
    When the on-call arrangement is recorded
    Then each member on call is one who agreed to take the duty on
    And who has taken on on-call duty is on record in Responsibilities & TMLUs

  @proposed
  Scenario: On-call duty is not placed on a member who has not agreed
    Given a member of the Product Team has not agreed to take on on-call duty
    When the on-call arrangement is recorded
    Then that member is not recorded as on call

  # Journey: pt:journey/on-call-arrangement, stage 2.
  @proposed
  Scenario: A drafted runbook is not worked from until the Site reliability engineer has approved it
    Given a runbook has been drafted or updated
    And the Site reliability engineer has not approved it
    Then the draft is not among the runbooks the members on call work from
    When the Site reliability engineer approves the runbook
    Then the members on call work from it

  # Journey: pt:journey/product-transfer, stage 3. Product handover contract: running procedures pass to the receivers.
  @proposed
  Scenario: The approved runbooks pass to the receiving team when a product is transferred
    Given the Management Team has decided to transfer the product to a receiving team
    When operation of the product is transferred
    Then the approved runbooks are at hand for the handover as the product's running procedures
    And no draft that is not approved is passed on as a runbook

  # Journey: pt:journey/product-transfer, stage 3.
  @proposed
  Scenario: Members of the receiving team take on on-call duty by their own agreement
    Given the Management Team has decided to transfer the product to a receiving team
    When on-call duty for the product is arranged in the receiving team
    Then each member on call for the product is one who agreed to take the duty on
    And the transfer decision places on-call duty on nobody by itself
