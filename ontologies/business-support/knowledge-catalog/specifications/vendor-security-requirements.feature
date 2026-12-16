# id: bss:catalog/specification/vendor-security-requirements
# status: accepted
# version: 1.0.0
# steward: bss:role/security-risk-architect
# capability: bss:capability/vendor-security-requirements
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Data Management & Security; Procurement Advisory;
#          Decisions from review, "Who buys, and who advises?"),
#          ontologies/business-support/domain-models/context-map.md (section 1, "vendor security requirements"),
#          ontologies/business-support/domain-models/journey-map.md (Contract from request to signature, stage 3),
#          ontologies/business-support/knowledge-graph/graph.yaml,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 12),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-100) and
#          BOARD-ANSWERS.md (C-27, 10 December 2026),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 3)
# rules: bss:catalog/policy/procurement-advice-is-advisory
# Not covered, because undecided: which evidence from a vendor is acceptable; whether the requirements bear on a customer or partner contract; the
# context-map row that carries the results to Contract support. See Open questions in
# capabilities/vendor-security-requirements.md.
Feature: Vendor security requirements
  The security requirements vendors must meet are defined, and vendors are assessed against them with help for
  the team that asks.

  @proposed
  Scenario: Vendor security requirements are published once the Security risk architect has approved them
    Given vendor security requirements have been drafted
    When the Security risk architect has reviewed and approved the draft
    Then the vendor security requirements are published
    And Vendor management advice has the published requirements to use in its guidance

  @proposed
  Scenario: A draft that is not approved is not a vendor security requirement
    Given vendor security requirements have been drafted
    And the Security risk architect has not approved the draft
    When a team looks for the security requirements its vendor must meet
    Then the team finds only the requirements already approved and published
    And nothing in the draft is applied to a vendor or to a contract

  Scenario: An assessment result reaches the team only once it is approved
    Given vendor security requirements have been published
    And a team has asked for a vendor to be assessed and has provided the vendor's evidence
    And the evidence has been assessed against the published requirements
    When the Security risk architect has approved the assessment result
    Then the team is told which published requirements the vendor's evidence meets and what is missing
    And no vendor has been chosen and no purchase approved or refused by the assessment

  Scenario: The published requirements that bear on a vendor contract are identified before it is drafted
    Given vendor security requirements have been published
    And a request for a vendor contract has been taken in and a starting template chosen
    When the Vendor security liaison identifies the published requirements that bear on the contract
    Then only approved and published requirements are named for the contract
    And the contract is drafted in Contract support, not in Security policy & risk

  Scenario: The data classification sets which vendor security requirements apply
    Given vendor security requirements have been published
    And the data a vendor would touch has been classified
    When the requirements that apply to the vendor are identified
    Then the requirements named are those the data classification calls for

  Scenario: The vendor check comes before the team's choice and its results reach contract drafting as recommended terms
    Given a team is considering a vendor that would touch Durion data or systems
    When the vendor's evidence has been assessed and the Security risk architect has approved the result
    Then the team has the approved result before it chooses the vendor
    And the result reaches contract drafting as recommended terms
    And the team decides which recommended terms it adopts, and chooses and buys itself

  Scenario: The vendor check is held here and Vendor security requirements guidance only explains it
    Given a team has asked for a vendor check and has provided the vendor's evidence
    When the evidence is checked against the published requirements
    Then the check is carried out in Security policy & risk and the Security risk architect signs off the result
    And Vendor security requirements guidance explains the requirements, helps work out which evidence to gather and reads the signed-off result
    And Vendor security requirements guidance produces no check result and approves or declines none

  Scenario: A Product Team receives the signed-off result as advice before its choice
    Given a Product Team's Purchasing & outside services has asked for a vendor check and has provided the vendor's evidence
    When the Security risk architect has signed off the result
    Then the result goes back to Purchasing & outside services before the team chooses the vendor
    And the result is advice, not an approval of the purchase
    And the team's contract request does not wait on the result as a precondition

  # Contract guarantee 13 (P-13, The Board, 10 December 2026; fourth open register, bss4-033).
  Scenario: A vendor that receives no personal or restricted data is checked by a self-declaration
    Given a team is buying from a vendor that will receive no personal data and no restricted data
    When the vendor is checked
    Then the check is the vendor's self-declaration only
    And the self-declaration is recorded with the purchase

  Scenario: A renewal is re-checked only when something has changed
    Given a vendor was checked when it was first bought
    When the purchase comes up for renewal
    Then the vendor is checked again only if what it receives or reaches has changed, 24 months have passed since its check, or an incident has occurred
    And otherwise the renewal goes ahead on the earlier check

  # Contract guarantee 14 (R-11, The Board, 10 December 2026; fourth open register, bss4-033).
  Scenario: The Security risk architect signs off each check, with the Privacy officer where personal data is involved
    Given a vendor's evidence has been assessed against the published requirements
    And the vendor will handle personal data
    When the result is signed off
    Then the Security risk architect signs it off
    And the Privacy officer has contributed to the result before it is signed off
