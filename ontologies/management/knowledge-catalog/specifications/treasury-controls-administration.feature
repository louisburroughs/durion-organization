# id: mgmt:catalog/specification/treasury-controls-administration
# status: accepted
# version: 1.0.0
# steward: mgmt:role/financial-controller
# capability: mgmt:capability/treasury-controls-administration
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Capital planning; Governance; Decisions from
#          review, who keeps the list of who may bind the company),
#          ontologies/management/domain-models/context-map.md (Governance to Capital planning, "Signing
#          authority and the bank mandate"), ontologies/management/domain-models/journey-map.md (Raising
#          capital from new investors, stage 7), ontologies/management/knowledge-graph/graph.yaml
#          (candidate mode),
#          ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4, 15;
#          Human Resources 14),
#          ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (R-02),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-13, K-10)
# rules: mgmt:catalog/policy/signing-authority-kept-in-governance
# Not covered, because undecided: what the treasury procedures and release controls are; whether the bank
# mandate needs two authorizations for a release; a removal of authority before approval; the bank not
# acting on a change; capital that cannot be matched to an investor; the testing of the
# controls. See Open questions in capabilities/treasury-controls-administration.md.
Feature: Treasury controls administration

  Scenario: An approved payment run is released by a separate role under the bank mandate
    Given payment run planning has scheduled a payment run and a role holder has approved it within the cash plan
    When a role holder the bank mandate shows may release it releases the run
    Then the run is released at the bank
    And Payables has it as a released run to pay from

  Scenario: A run is not released by the role that scheduled or pays it
    Given an approved payment run
    When the role holder who scheduled it, or the one who pays from it, would release it
    Then the run is not released

  @proposed
  Scenario: An investor whose capital falls short stays with New investor relations
    Given an investor has signed the financing documents
    When the capital the investor committed does not arrive in full
    Then the receipt records only what the bank has confirmed
    And the investor is not handed to Existing investor relations

  Scenario: The bank controls are operated under the authority Governance records
    Given the signing authority and the bank mandate are in the list Governance keeps
    When a bank account or a payment-release control is opened, changed or closed
    Then the change is made by a person the list shows may act for the company in that matter
    And the bank controls match the authority Governance records

  Scenario: A change of authority in Governance is carried into the bank controls
    Given it has been made known from Governance that the signing authority or the bank mandate has changed
    When the bank controls are brought into line
    Then the bank controls reflect the authority as it now stands in Governance's list
    And no list of who may bind the company is kept in Capital planning

  Scenario: A change of authority that is not in Governance's list is not acted on
    Given a change to who may sign has been proposed and is not in the list Governance keeps
    When the bank controls are to be changed to match it
    Then the bank controls stay as the recorded authority has them

  @proposed
  Scenario: Help from AI changes no bank account and no release control
    Given a change to a treasury procedure or a release control has been prepared with the help of AI
    When the prepared change is given to the Financial controller
    Then no bank account and no release control is changed by the preparation
    And the change is made by an authorised person

  Scenario: Capital from a raise is received into a bank account operated under the bank mandate
    Given new investors are to pay in the capital they have committed
    When the capital is received
    Then it is received into a bank account of the corporation operated under the bank mandate
    And the receipt is available to Accounting & financial reporting for recording
