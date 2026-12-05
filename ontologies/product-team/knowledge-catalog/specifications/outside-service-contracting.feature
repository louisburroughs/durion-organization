# id: pt:catalog/specification/outside-service-contracting
# status: draft
# steward: TBD
# capability: pt:capability/outside-service-contracting
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/business-support/domain-models/journey-map.md; bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team; mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance; bss:catalog/contract/contract-drafting
# Roles are candidates from the graphs. No amount or limit value is stated because none is recorded.
# Not specified because undecided: who signs within the delegated limits; whether engaging a provider or accepting
#          terms needs the team's consensus; what follows when a commitment does not fit the budget; whether a team
#          may contract separately with a vendor every product depends on; renewals, terminations and notices.
Feature: Outside service contracting
  Agreeing terms with outside service providers, with contract support, and routing
  anything above the delegated limits for signature.

  # Journey: bss:journey/contract-request-to-signature, stage 1
  Scenario: The team asks for a contract for an outside service it has decided to engage
    Given the Product Team has decided to engage an outside service provider that needs a contract
    When the Team purchasing coordinator asks the Business Support Team for a contract and gives the deal facts
    Then the request for a contract carries the commercial terms the team wants
    And whether to enter the deal, with whom and on what commercial terms stays with the Product Team

  # Rule: bss policies/contract-signature-by-delegated-authority-or-the-management-team, point 1
  Scenario: Agreed terms bind nobody until the contract is signed
    Given the Team purchasing coordinator has agreed terms with the outside service provider
    And the contract has not been signed
    Then the corporation is not bound by the agreed terms
    And the provider is not a team vendor

  # Rule: same policy, point 3; mgmt policies/contracts-above-delegated-limits-signed-in-governance
  Scenario: A contract above the delegated limits goes to the Management Team for signature
    Given the Team purchasing coordinator has agreed terms with the outside service provider
    And the contract is above the published delegated signature limit
    When the contract is passed on for signature
    Then the contract goes to the Management Team for signature
    And the contract is not signed under the delegated authority

  # Rule: same policy, point 2
  Scenario: A contract within the delegated limits is not sent to the Management Team
    Given the Team purchasing coordinator has agreed terms with the outside service provider
    And the contract is within the published delegated signature limit
    When the contract is passed on for signature
    Then the contract is signed under the delegated authority
    And the contract is not brought to the Management Team for signature

  # Rule: bss contract contract-drafting, guarantee 6; bss policies/procurement-advice-is-advisory
  Scenario: Contract support leaves the deal with the team
    Given the Contract counsel of the Business Support Team has given the team a draft contract
    When the Product Team decides not to enter the deal
    Then no contract is passed on for signature
    And the Business Support Team neither approves nor refuses the team's decision
