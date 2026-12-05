# id: mgmt:catalog/specification/signing-authority-register
# status: draft
# steward: TBD
# capability: mgmt:capability/signing-authority-register
# sources: ontologies/management/domain-models/domain-map.md (Governance; Decisions from review, "Who keeps the
#          corporation's own records and the list of who may bind it ...?"),
#          ontologies/management/domain-models/context-map.md (section 1, Governance to Capital planning,
#          "Signing authority and the bank mandate"),
#          ontologies/management/knowledge-graph/graph.yaml (candidate capability: description and edges)
# rules: mgmt:catalog/policy/signing-authority-kept-in-governance
# The third scenario rests on the capability's candidate description ("keeps it current as people and roles
# change"); when the removal takes effect is undecided and is not stated.
# The fourth scenario is a proposed shape: it follows the credit facility management contract, where the fact
# received from Governance is yes or no and the signer's name stays in Governance. No decision records it.
# Not covered, because undecided: who is on the list and for which matters; whether a change needs a board
# resolution or whose approval; whether authority is removed on the signal alone; a signature given without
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
    When the person leaves the corporation
    Then the list is brought up to date so that it no longer shows the person as able to sign
    And the change is made known to Capital planning for the bank controls

  Scenario: A check discloses only whether a person may sign
    Given Business Support's Contract counsel prepares a contract for signature
    When the Contract counsel checks whether a person may sign it
    Then the answer says only whether the person may sign
    And the list itself stays in Governance
