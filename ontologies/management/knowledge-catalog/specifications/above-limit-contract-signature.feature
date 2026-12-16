# id: mgmt:catalog/specification/above-limit-contract-signature
# status: accepted
# version: 1.0.0
# steward: mgmt:role/chief-executive-officer
# capability: mgmt:capability/above-limit-contract-signature
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Governance; Decisions from review),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/above-limit-contract-signature;
#          mgmt:journey/product-sale-or-spin-off, stage 4), ontologies/management/knowledge-graph/graph.yaml (candidate),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 5, 9)
# rules: mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
# Not covered, because undecided: the upper dollar cap's figure (draft relative values set, P-31, P-62; the figure follows P-03's rule at the first operating budget, P-02); who on the list signs which contract; what the
# review tests; what a team does after a return; where a signed contract is registered.
# See Open questions in capabilities/above-limit-contract-signature.md.
Feature: Above-limit contract signature

  Scenario: A contract above a team's delegated signature limit is signed for the corporation
    Given a contract exceeds a team's delegated signature limit
    And the contract has been passed on for signature
    When a person on the list of who may sign for or bind the company decides to sign it
    Then the contract is signed for the corporation by that authorized signatory
    And the team that brought the contract is told it is signed

  Scenario: A contract that is not signed is returned to the team with reasons
    Given a contract above a team's delegated signature limit has been passed on for signature
    When the authorized signatory decides not to sign it
    Then the contract is returned to the team with reasons
    And the corporation is not bound by it

  Scenario: Nobody signs who is not on the list of who may sign for the company
    Given a contract above a team's delegated signature limit has been passed on for signature
    When a person who is not on the list of who may sign for or bind the company is asked to sign it
    Then the contract is not signed

  Scenario: The review of a contract signs nothing
    Given a contract above a team's delegated signature limit has been reviewed and its issues flagged
    And no authorized signatory has decided on it
    When the contract is asked for as signed
    Then the contract is not signed
    And the corporation is not bound by it

  Scenario: A corporate contract with no team limit is signed here
    Given the Management Team makes a contract for the corporation that falls under no team's delegated limit
    And the contract has been passed on for signature
    When a person on the list of who may sign for or bind the company decides to sign it
    Then the contract is signed for the corporation by that authorized signatory

  Scenario: The transaction contracts of a product sale are signed by someone who may bind the company
    Given the sale or spin-off of a product has been decided
    And the board has resolved on it and any required vote has been certified
    And the transaction contracts have been passed on for signature
    When an authorized signatory signs them
    Then the transaction contracts are signed for the corporation
    And the product's intellectual property still passes only on an approved assignment

  Scenario: A transaction is not signed without the board's resolution
    Given a company-level transaction or the sale or spin-off of a product has been negotiated
    And the board has not resolved on it, or a required vote has not been certified
    When the transaction contracts are to be signed
    Then the transaction contracts are not signed

  Scenario: A failed vote ends the transaction as abandoned
    Given a company-level transaction or the sale or spin-off of a product needs a vote
    When the vote fails, or the signature does not take place
    Then the transaction ends as abandoned
    And the reasons are recorded in the corporate records
