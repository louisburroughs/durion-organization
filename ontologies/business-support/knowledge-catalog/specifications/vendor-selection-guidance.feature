# id: bss:catalog/specification/vendor-selection-guidance
# status: accepted
# version: 1.0.0
# steward: bss:role/vendor-relationship-advisor
# capability: bss:capability/vendor-selection-guidance
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability's description, mode reason and role edges),
#          ontologies/business-support/domain-models/domain-map.md (Procurement Advisory; scope decisions "Procurement" and "Funding";
#          Decisions from review, "Who buys, and who advises?"),
#          ontologies/business-support/domain-models/context-map.md (design principle 2; rows "vendors chosen",
#          "vendor security requirements" and "sourcing and vendor advice"),
#          bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements (Permitted interactions),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12)
# rules: bss:catalog/policy/procurement-advice-is-advisory
# Scenarios cover only what recorded sources settle.
# No scenario covers the content of the criteria or steps, how a vendor reaches sanctions and export screening, a team that is not a Product Team, a vendor
# already held in the Management Team's Procurement, or the review after the guidance is handed over: each is an
# open question in the capability entry.
Feature: Vendor selection guidance
  Guidance on the criteria and steps a team uses to choose a vendor.
  The team chooses its vendor; the guidance never becomes a choice or an approval.

  Background:
    Given a Product Team that has decided to buy from outside
    And the team has stated what it is buying and the vendors it is considering

  Scenario: A team receives guidance on the criteria and steps for choosing its vendor
    When the team asks the Business Support Team for guidance on choosing a vendor
    Then the team receives guidance on the criteria and steps for its choice, tailored to what it is buying
    And which criteria the team uses stays the team's decision

  Scenario: The team chooses its vendor; the guidance chooses nothing and approves nothing
    Given the team has received vendor selection guidance
    When the team chooses a vendor
    Then the choice is the team's own
    And no approval from the Business Support Team is needed for the choice
    And no vendor is chosen, no contract is signed, no order is placed and no payment is made by the Business Support Team
    And no charge for the guidance is made to the team

  Scenario: The team sets the guidance aside and its own choice stands
    Given the team has received vendor selection guidance
    When the team uses criteria of its own or chooses a vendor the guidance did not point to
    Then the vendor is the one the team chose

  Scenario: Security criteria in the guidance are the published vendor security requirements, unchanged
    Given security requirements that vendors must meet are published
    When vendor selection guidance is prepared for the team
    Then the security criteria in the guidance are those requirements as published
    And no security requirement is set, changed or waived by the guidance

  Scenario: The guidance places the security and privacy checks before the team's choice
    Given the data the vendor will handle has a classification that makes vendor security requirements apply
    When vendor selection guidance is prepared for the team
    Then the guidance places the vendor security and privacy checks before the team's choice
    And the choice remains the team's own
