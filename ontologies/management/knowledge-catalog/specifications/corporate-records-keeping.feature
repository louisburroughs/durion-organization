# id: mgmt:catalog/specification/corporate-records-keeping
# status: accepted
# version: 1.0.0
# steward: mgmt:role/corporate-secretary
# capability: mgmt:capability/corporate-records-keeping
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Governance; Decisions from review: the
#          corporation's own records, who sets the C-level roles, board membership changes),
#          ontologies/management/domain-models/context-map.md (Registered agent and Governance),
#          ontologies/management/knowledge-graph/graph.yaml (the capability's description, mode and edges),
#          mgmt:catalog/contract/board-reporting,
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1, 8, 9),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-027, bss2-027)
# rules: bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything (one scenario: the hold
#        notice reaches Governance as a holder; no period is set)
# Not covered, because undecided: what Delaware law and the corporate documents require the records to hold;
# a matter the board declined; retention, disposal and correction of a record; how a share issue reaches
# the shareholder register.
# See Open questions in capabilities/corporate-records-keeping.md.
Feature: Corporate records keeping

  Scenario: A legal hold on the corporate records reaches Governance as a holder
    Given Records management & retention issues a legal hold that covers board minutes and resolutions
    When the hold notice is sent to the Management Team's list of holders
    Then it is received in Governance as the holder of the corporate records
    And the records it covers are not disposed of while the hold lasts

  Scenario: The record of a within-limit signing is not kept with the corporate records
    Given Contract support has signed a contract within the delegated signature limit
    When the record of the signing is kept
    Then it is kept by Contract support with the signing
    And it is not added to the corporate records

  @proposed
  Scenario: A decision of the board is kept as a minute and a resolution
    Given the board has decided a matter put to it
    And Board reporting has brought the board's decision back for the corporate record
    When the Corporate secretary approves the drafted minute and resolution
    Then the minute and the resolution are part of the corporate records
    And they state the decision as the board gave it

  @proposed
  Scenario: A drafted record is not a corporate record until a role holder has approved it
    Given a minute, a resolution or a register change has been drafted
    And the Corporate secretary has not approved it
    When the corporate records are read
    Then the draft is not shown as part of the corporate records

  Scenario: A board resolution that sets a C-level role is kept and the register of officers follows it
    Given the board has resolved to set a C-level role
    When the resolution is kept in the corporate records
    Then the register of directors and officers shows the C-level role as the board set it

  Scenario: A change to the board's membership is kept in the register of directors
    Given a change to the board's membership has been decided
    When the change is kept in the corporate records
    Then the register of directors shows the board's membership after the change

  Scenario: Official mail received for the corporation is recorded and passed to where it must be acted on
    Given the Registered agent hands over a lawsuit served on the corporation
    When the item is received in the corporate records
    Then the receipt of the item is recorded
    And the item is passed to Disputes & claims

  Scenario: Official mail is routed by rule with no approval
    Given an item of official mail of a kind a routing rule names has been handed over
    When the item is received in the corporate records
    Then the item is passed to the subdomain the rule names
    And no role holder's approval is waited for

  Scenario: A matter about a person is recorded only as a decision made
    Given a matter about a person, such as a complaint about a Management Team member, has been decided
    When the matter is kept in the corporate records
    Then the corporate records say only that a decision was made
    And nothing about the person or the grounds is kept there

  Scenario: The shareholder register is kept with the corporate records
    Given a change to who holds shares has been decided and carried out
    When the change is kept in the corporate records
    Then the shareholder register in Governance shows the holdings after the change

  Scenario: A failed transaction is recorded as abandoned with its reasons
    Given a company-level transaction or a product sale has failed at the vote or at signature
    When the outcome is kept in the corporate records
    Then the transaction is recorded as abandoned
    And the reasons are recorded with it
