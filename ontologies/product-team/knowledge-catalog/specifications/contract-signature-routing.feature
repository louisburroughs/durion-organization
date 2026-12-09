# id: pt:catalog/specification/contract-signature-routing
# status: draft
# steward: TBD
# capability: pt:capability/contract-signature-routing
# sources: ontologies/product-team/domain-models/domain-map.md (Sales & customer contracts; reserved decisions),
#          ontologies/product-team/domain-models/journey-map.md (Getting an above-limit contract signed),
#          mgmt:catalog/contract/above-limit-contract-signature,
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 1, Go-to-Market 2),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10)
# rules: bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team,
#        mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance,
#        mgmt:catalog/policy/signing-authority-kept-in-governance
# Not covered, because undecided: the value of the delegated signature limit and how a contract is measured
# against it; whether a signing capability exists on Governance's side (Governance's call); a customer who withdraws before signature; what
# follows a returned contract. See Open questions in capabilities/contract-signature-routing.md.
Feature: Contract signature routing

  Scenario: A customer contract within the delegated signature limit is signed by a Contract support signatory and the result goes to Sales
    Given the customer and the team have agreed the terms of a customer contract
    And the customer's trade-screening result is clear
    And the contract is within the published delegated signature limit
    When the contract is routed for signature
    Then it is signed by a Contract support role named on Governance's list of delegated signatories
    And Sales & customer contracts receives the signed result
    And it is not sent to the Management Team

  Scenario: A customer contract above the delegated signature limit goes to the Management Team
    Given the customer and the team have agreed the terms of a customer contract
    And the customer's trade-screening result is clear
    And the contract is above the published delegated signature limit
    When the contract is routed for signature
    Then Contract signature routing sends it to Governance for signature
    And it is not signed in the team

  Scenario: The one check against the limit is Business Support's Signature routing, which this capability calls
    Given a customer contract with agreed terms is to be routed for signature
    When Contract signature routing needs to know whether the contract is within the delegated signature limit
    Then it calls the one check in Business Support's Signature routing
    And it makes no limit check of its own
    And Signature routing routes the contract and approves nothing

  Scenario: No contract is signed while the trade-screening result is not clear
    Given the customer and the team have agreed the terms of a customer contract
    And Compliance has returned no result for the customer, or a match is pending
    When the contract is routed for signature
    Then the contract is not signed
    And it is not sent to the Management Team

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
