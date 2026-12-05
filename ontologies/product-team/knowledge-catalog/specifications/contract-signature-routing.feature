# id: pt:catalog/specification/contract-signature-routing
# status: draft
# steward: TBD
# capability: pt:capability/contract-signature-routing
# sources: ontologies/product-team/domain-models/domain-map.md (Sales & customer contracts; reserved decisions),
#          ontologies/product-team/domain-models/journey-map.md (Getting an above-limit contract signed),
#          mgmt:catalog/contract/above-limit-contract-signature
# rules: bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team,
#        mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance,
#        mgmt:catalog/policy/signing-authority-kept-in-governance
# Not covered, because undecided: the value of the delegated signature limit and how a contract is measured
# against it; who signs within the limit; whether this capability or Business Support's Signature routing
# does the check; a customer who withdraws before signature; what follows a returned contract.
# See Open questions in capabilities/contract-signature-routing.md.
Feature: Contract signature routing

  Scenario: A customer contract within the delegated signature limit goes for signature under the delegated authority
    Given the customer and the team have agreed the terms of a customer contract
    And the contract is within the published delegated signature limit
    When the contract is routed for signature
    Then it goes for signature under the delegated authority
    And it is not sent to the Management Team

  Scenario: A customer contract above the delegated signature limit goes to the Management Team
    Given the customer and the team have agreed the terms of a customer contract
    And the contract is above the published delegated signature limit
    When the contract is routed for signature
    Then it is passed to the Management Team for signature
    And it is not signed in the team

  Scenario: Routing signs nothing
    Given a customer contract has been routed for signature
    When no person with the authority to sign has signed it
    Then the contract is not signed
    And neither Durion nor the customer is bound

  Scenario: The team learns the result of an above-limit signature request
    Given a customer contract was passed to the Management Team for signature
    When the Management Team signs it or returns it with reasons
    Then the Account executive knows the result
    And a contract returned with reasons is not treated as signed
