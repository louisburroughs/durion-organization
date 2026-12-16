# id: bss:catalog/specification/delegated-contract-signing
# status: accepted
# version: 1.0.0
# steward: bss:role/delegated-contract-signatory
# capability: bss:capability/delegated-contract-signing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 1),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-013),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-017),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-026),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-027)
# rules: bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team,
#        mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
# Which role signs: the Delegated contract signatory (The Board, R-02, bss3-070, third open register).
# Every scenario assumes a published delegated signature limit. Its form is set (P-31) but its dollar cap is not (the Management Team, at the first operating budget), so no purchase can be checked today; a customer contract on the standard terms is not measured against it (K-17, C-01 A).
# Not covered, because undecided: how long the record of the signing is kept (Records management & retention sets it).
# See Open questions in capabilities/delegated-contract-signing.md.
Feature: Delegated contract signing
  A contract found within the delegated signature limit is signed by a Contract support role on Governance's list of signatories.

  Background:
    Given the Management Team has set a delegated signature limit
    And Business Support has published it in the service catalog

  Scenario: A contract within the limit is signed by a person on Governance's list
    Given the check has found a final contract within the delegated signature limit
    And each result the contract's type requires is on record
    When the contract is signed under the delegated authority
    Then it is signed by a person holding a Contract support role on Governance's list of signatories
    And nobody who is not on that list signs it for the corporation

  @proposed
  Scenario: Signing waits for the result of the check
    Given a final contract has been prepared for signature
    And the check has recorded no result for it
    When someone asks for the contract to be signed under the delegated authority
    Then it is not signed
    And the team that asked is told that the check has to run first

  Scenario: A contract above the limit is not signed in Business Support
    Given the check has found a final contract above the delegated signature limit
    When someone asks for the contract to be signed under the delegated authority
    Then it is not signed in Business Support
    And it goes to the Management Team's Governance for signature

  Scenario: Sales receives the signed result
    Given a customer contract on the standard terms was signed under the delegated authority by a Contract support role on Governance's list of signatories
    When the signing is complete
    Then Sales & customer contracts receives the signed result

  Scenario: A person not on the list cannot sign
    Given a final contract has been found within the delegated signature limit
    When a person who is not on Governance's list of signatories is to sign it
    Then nothing is signed
    And the contract is taken to a person who is on the list

  Scenario: No AI agent signs
    Given a final contract has been found within the delegated signature limit
    When an AI agent is asked to sign it
    Then nothing is signed
    And the signature is given only by a person on the list

  Scenario: An unavailable signer's contract passes to another person on the list
    Given a final contract has been found within the delegated signature limit
    And the person on Governance's list who was to sign it is unavailable
    When the contract is to be signed under the delegated authority
    Then it passes to another holder of the Contract support signing role on Governance's list
    And it is not sent to Governance as above the limit

  Scenario: A signer who declines on the merits returns the contract to the team
    Given a final contract has been found within the delegated signature limit
    When a person on Governance's list declines to sign it on the merits
    Then nothing is signed
    And the contract returns to the team that asked with the reason
    And it is not sent to Governance as above the limit
    And the team may revise it and ask again

  Scenario: A contract nobody on the list can sign returns to the team
    Given a final contract has been found within the delegated signature limit
    And no holder of the Contract support signing role on Governance's list can sign it
    When the contract is to be signed under the delegated authority
    Then nothing is signed
    And the contract returns to the team that asked with the reason

  Scenario: The record of the signing is kept in Contract support
    Given a final contract was signed within the limit by a person on Governance's list
    When the signing is recorded
    Then a record of who signed, when, under which entry of Governance's signing authority register and which limit is kept in Contract support
    And the signed contract itself goes to the team that asked
    And the record is kept for as long as Records management & retention sets
