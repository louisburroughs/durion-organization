# id: bss:catalog/specification/delegated-contract-signing
# status: draft
# steward: TBD
# capability: bss:capability/delegated-contract-signing
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 1),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-013),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-017)
# rules: bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team,
#        mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
# Roles named here are candidate roles from the graph; none is agreed (which role signs is bss-014, parked).
# Every scenario assumes a published delegated signature limit. None has a value yet, so none can be run today.
# Not covered, because undecided: a person on the list who does not sign; where the signed contract is kept.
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
    Given a customer contract was signed within the limit by a Contract support role on Governance's list of signatories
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
