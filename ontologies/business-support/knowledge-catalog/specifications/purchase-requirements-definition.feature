# id: bss:catalog/specification/purchase-requirements-definition
# status: accepted
# version: 1.0.0
# steward: bss:role/sourcing-advisor
# capability: bss:capability/purchase-requirements-definition
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability's description, mode reason and role edges),
#          ontologies/business-support/domain-models/domain-map.md (Procurement Advisory; scope decisions "Procurement" and "Funding";
#          Decisions from review, "Who buys, and who advises?"),
#          ontologies/business-support/domain-models/context-map.md (design principle 2; row "sourcing and vendor advice"),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 4)
# rules: bss:catalog/policy/procurement-advice-is-advisory
# Scenarios cover only what recorded sources settle.
# No scenario covers the use at stage 4 of bss:journey/contract-request-to-signature as distinct from any other use,
# what passes to Contract support for a vendor contract, a request drafted when no vendor security requirements are
# published, a team that is not a Product Team, or the review after the drafts are handed over: each is an open
# question in the capability entry.
Feature: Purchase requirements definition
  Helps a team turn a need into clear requirements and a request it can send to vendors.
  The team reviews and sends the request; the help never becomes approval.

  Background:
    Given a Product Team that has stated a need for a good or an outside service

  Scenario: A team receives draft requirements and a draft request to vendors for its need
    When the team asks the Business Support Team for help defining its purchase requirements
    Then the team receives draft requirements drawn from the need it stated
    And the team receives a draft request it can send to vendors
    And what the team requires stays the team's decision

  Scenario: The team reviews and sends the request; the help sends nothing and approves nothing
    Given the team has received draft requirements and a draft request to vendors
    When the team decides to approach vendors
    Then the team sends its own request to the vendors it chooses
    And no approval from the Business Support Team is needed for the request
    And no request is sent to a vendor by the Business Support Team
    And no vendor is chosen, no order is placed and no payment is made by the Business Support Team
    And no charge for the help is made to the team

  Scenario: The team changes the drafts and its own version stands
    Given the team has received draft requirements and a draft request to vendors
    When the team changes or sets aside what was drafted
    Then the requirements and the request are what the team decides they are

  Scenario: A draft request carries the published vendor security requirements unchanged
    Given security requirements that vendors must meet are published
    When a draft request to vendors is prepared for the team
    Then the draft request states those requirements as published
    And no security requirement is set, changed or waived by the help

  Scenario: A technical component is pointed to the Technical Team by service request
    Given the need the team stated is a technical component
    When the team asks the Business Support Team for help defining its purchase requirements
    Then the team is pointed to a service request for the Technical Team's build-or-buy evaluation and vendor and licence assessment
    And no build-or-buy decision is taken by the Business Support Team
