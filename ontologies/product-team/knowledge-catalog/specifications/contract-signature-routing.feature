# id: pt:catalog/specification/contract-signature-routing
# status: accepted
# version: 1.0.0
# steward: pt:role/account-executive
# capability: pt:capability/contract-signature-routing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/domain-models/domain-map.md (Sales & customer contracts; reserved decisions),
#          ontologies/product-team/domain-models/journey-map.md (Getting an above-limit contract signed),
#          mgmt:catalog/contract/above-limit-contract-signature,
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 1, Go-to-Market 2),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-026),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-027),
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (C-01, P-41)
# rules: bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team,
#        mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance,
#        mgmt:catalog/policy/signing-authority-kept-in-governance
# Settled (fourth open register, The Board, 11 December 2026): for a customer contract, Signature routing checks that the
# team's own approval is on record (P-41) and applies P-62's rule that non-standard terms go to the Management Team; it
# checks no value (C-01; K-17: the value-based signature limit covers purchases only).
# Not covered, because undecided: whether a signing capability exists on Governance's side (Governance's call); a customer
# who withdraws before signature; what follows a contract the Management Team returned. See Open questions in
# capabilities/contract-signature-routing.md.
Feature: Contract signature routing

  Scenario: A customer contract on standard terms with the team's approval on record is signed by a Contract support signatory and the result goes to Sales
    Given the customer and the team have agreed the terms of a customer contract on the published standard terms
    And the team's own approval of the contract is on record
    And the customer's trade-screening result is clear
    When the contract is routed for signature
    Then it is signed by a Contract support role named on Governance's list of delegated signatories
    And the signed result comes back to Sales & customer contracts
    And it is not sent to the Management Team

  Scenario: A customer contract with terms outside the standard terms goes to the Management Team whatever its value
    Given the customer and the team have agreed a customer contract with a term outside the published standard terms
    And the team's own approval of the contract is on record
    And the customer's trade-screening result is clear
    When the contract is routed for signature
    Then Contract signature routing sends it to Governance for signature
    And it is not signed in the team or under the delegated authority

  Scenario: A customer contract is not routed while the team's own approval is not on record
    Given the customer and the team have agreed the terms of a customer contract
    And the approval the contract needs inside Sales & customer contracts is not on record
    When the contract is routed for signature
    Then nothing is routed and nothing is signed

  Scenario: No value is tested for a customer contract
    Given a customer contract with agreed terms is to be routed for signature
    When Signature routing checks it
    Then it checks that the team's own approval is on record and whether any term lies outside the published standard terms
    And it compares no value of the contract with any limit

  Scenario: The one check is Business Support's Signature routing, which this capability calls
    Given a customer contract with agreed terms is to be routed for signature
    When Contract signature routing needs the route
    Then it calls the one check in Business Support's Signature routing
    And it makes no check of its own
    And Signature routing routes the contract and approves nothing

  Scenario: No contract is signed while the trade-screening result is not clear
    Given the customer and the team have agreed the terms of a customer contract
    And no screening result for the customer has come back from Compliance, or a match is pending
    When the contract is routed for signature
    Then the contract is not signed
    And it is not sent to the Management Team

  Scenario: Routing signs nothing
    Given a customer contract has been routed for signature
    When no person with the authority to sign has signed it
    Then the contract is not signed
    And neither Durion nor the customer is bound

  Scenario: The team learns the result of a signature request to the Management Team
    Given a customer contract was passed to the Management Team for signature
    When the Management Team signs it or returns it with reasons
    Then the Account executive knows the result
    And a contract returned with reasons is not treated as signed

  Scenario: A contract under delegated authority the listed signer cannot sign passes to another holder on the list
    Given a customer contract on standard terms was passed on for signature under delegated authority
    And the Contract support signatory on Governance's list cannot sign it
    When another holder of the Contract support signing role on the list can sign
    Then the contract passes to that holder
    And it is not sent to Governance

  Scenario: A contract under delegated authority declined on the merits returns to the team with the reason
    Given a customer contract on standard terms was passed on for signature under delegated authority
    When a listed signer declines it on the merits, or no listed holder can sign it
    Then the contract returns to Sales & customer contracts with the reason
    And it is not treated as signed
    And it is not sent to Governance
    And the team may revise the contract and route it again

  Scenario: The signature record of a signing under delegated authority stays with Contract support
    Given a customer contract on standard terms has been signed by a Contract support signatory
    When the signed contract returns to Sales & customer contracts
    Then the Customer contract register keeps the contract, the fact that it was signed and under which authority
    And the record of who signed, when and under which entry of the signing authority register is kept in Contract support
