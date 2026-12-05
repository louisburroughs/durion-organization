# id: mgmt:catalog/specification/treasury-controls-administration
# status: draft
# steward: TBD
# capability: mgmt:capability/treasury-controls-administration
# sources: ontologies/management/domain-models/domain-map.md (Capital planning; Governance; Decisions from
#          review, who keeps the list of who may bind the company),
#          ontologies/management/domain-models/context-map.md (Governance to Capital planning, "Signing
#          authority and the bank mandate"), ontologies/management/domain-models/journey-map.md (Raising
#          capital from new investors, stage 7), ontologies/management/knowledge-graph/graph.yaml
#          (candidate mode)
# rules: mgmt:catalog/policy/signing-authority-kept-in-governance
# Not covered, because undecided: what the treasury procedures and release controls are; who may release a
# payment run and whether two authorizations are needed; a removal of authority before approval; the
# bank not acting on a change; capital that does not arrive or cannot be matched; payroll release; the
# testing of the controls. See Open questions in capabilities/treasury-controls-administration.md.
Feature: Treasury controls administration

  Scenario: The bank controls are operated under the authority Governance records
    Given the signing authority and the bank mandate are in the list Governance keeps
    When a bank account or a payment-release control is opened, changed or closed
    Then the change is made by a person the list shows may act for the company in that matter
    And the bank controls match the authority Governance records

  Scenario: A change of authority in Governance is carried into the bank controls
    Given Governance has made known that the signing authority or the bank mandate has changed
    When the Treasurer brings the bank controls into line
    Then the bank controls reflect the authority as it now stands in Governance's list
    And no list of who may bind the company is kept in Capital planning

  Scenario: A change of authority that is not in Governance's list is not acted on
    Given a change to who may sign has been proposed and is not in the list Governance keeps
    When the bank controls are to be changed to match it
    Then the bank controls stay as the recorded authority has them

  Scenario: Help from AI changes no bank account and no release control
    Given a change to a treasury procedure or a release control has been prepared with the help of AI
    When the prepared change is given to the Treasurer
    Then no bank account and no release control is changed by the preparation
    And the change is made by an authorised person

  Scenario: Capital from a raise is received into a bank account operated under the bank mandate
    Given new investors are to pay in the capital they have committed
    When the capital is received
    Then it is received into a bank account of the corporation operated under the bank mandate
    And the receipt is available to Accounting & financial reporting for recording
