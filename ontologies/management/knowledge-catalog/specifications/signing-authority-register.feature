# id: mgmt:catalog/specification/signing-authority-register
# status: accepted
# version: 1.0.0
# steward: mgmt:role/corporate-secretary
# capability: mgmt:capability/signing-authority-register
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Governance; Decisions from review, "Who keeps the
#          corporation's own records and the list of who may bind it ...?"),
#          ontologies/management/domain-models/context-map.md (section 1, Governance to Capital planning,
#          "Signing authority and the bank mandate"),
#          ontologies/management/knowledge-graph/graph.yaml (candidate capability: description and edges),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1, 8),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-026; a Proposal carried
#          in the final answer)
# rules: mgmt:catalog/policy/signing-authority-kept-in-governance
# The fourth scenario is a proposed shape: it follows the credit facility management contract, where the fact
# received from Governance is yes or no and the signer's name stays in Governance. No decision records it.
# Not covered, because undecided: who is on the list and for which matters; a signature given without
# authority.
# See Open questions in capabilities/signing-authority-register.md.
Feature: Signing authority register

  Scenario: Who may sign for the company is answered from the list kept in Governance
    Given a document is to be signed for the corporation
    When it is checked whether a person may sign it
    Then the answer is taken from the list of who may sign for or bind the company kept in Governance
    And nobody the list does not show is confirmed as able to bind the company

  Scenario: Capital planning operates the bank controls under the authority recorded
    Given the list of who may sign and the bank mandate are recorded in Governance
    When a bank control is to be operated
    Then it is operated in Capital planning under that authority
    And no bank control is operated in Governance

  Scenario: The list is kept current when a person with signing authority leaves
    Given the list shows a person as able to sign for the company
    When the signal that the person leaves the corporation is received
    Then the list no longer shows the person as able to sign, at once
    And no approval is waited for before the authority is removed
    And the change is made known to Capital planning for the bank controls

  Scenario: A change to the signatories or the bank mandate takes effect only on the board's approval
    Given a person is to be added to the list of who may sign, or the bank mandate is to change
    And the board has not approved the change
    When the list is read
    Then the list does not show the change

  Scenario: The within-limit signer is a Contract support role on Governance's list
    Given a contract is within the delegated signature limit
    When it is checked who may sign it
    Then the signer is a Contract support role named on Governance's list of delegated signatories
    And nobody signs above the limit, which goes to Governance

  Scenario: An unavailable within-limit signer is replaced from the list, never by Governance
    Given a contract is within the delegated signature limit
    And the Contract support signer named on Governance's list is unavailable
    When the contract is to be signed
    Then another holder of the Contract support signing role on the list may sign it
    And if no listed holder can sign, the contract returns to the requesting team with the reason
    And it does not go to Governance as above the limit

  @proposed
  Scenario: A check discloses only whether a person may sign
    Given Business Support's Contract counsel prepares a contract for signature
    When the Contract counsel checks whether a person may sign it
    Then the answer says only whether the person may sign
    And the list itself stays in Governance
