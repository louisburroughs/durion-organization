# id: mgmt:catalog/specification/lawsuit-and-claim-intake
# status: accepted
# version: 1.0.0
# steward: mgmt:role/disputes-and-claims-coordinator
# capability: mgmt:capability/lawsuit-and-claim-intake
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Risk & Compliance, Disputes & claims; Decisions from
#          review, who owns disputes and litigation; chargebacks; who may request a legal hold),
#          ontologies/management/domain-models/context-map.md (sections 1 and 3),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/lawsuit-defence, stages 2 and 3),
#          ontologies/management/knowledge-graph/graph.yaml (candidate),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 7; Data Management & Security 13),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-19),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-043, mgmt3-044; R-18),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 17)
# rules: mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims,
#        bss:catalog/policy/who-may-request-a-legal-hold
# Not covered, because undecided: when a vendor issue becomes a claim; what passes back to Employment &
# separation for a claim by an employee or former employee; what must be done by when after service; the release of the
# hold. See Open questions in capabilities/lawsuit-and-claim-intake.md.
Feature: Lawsuit and claim intake

  # Third open register, mgmt3-043.
  @proposed
  Scenario: Served papers reach Disputes & claims from Governance on the day received
    Given legal papers are served on the corporation through its registered agent
    When they are received in Governance
    Then they are passed to Disputes & claims on the day received
    And intake prepares the claim record for the role holder to confirm

  Scenario: A lawsuit or claim against the corporation is recorded once the role holder confirms it
    Given a lawsuit, claim or legal demand has been made against the corporation
    And it has reached Disputes & claims
    When the Disputes and claims lead confirms the prepared claim record
    Then the claim is recorded in Disputes & claims
    And Enterprise risk is told of the claim
    And the handling of the claim has started

  @proposed
  Scenario: Nothing is recorded or requested until the role holder has confirmed it
    Given a claim record or a legal hold request has been prepared
    And the claim is not a chargeback the billing provider has handed back
    And the Disputes and claims lead has not confirmed it
    When the claim is asked for as recorded or the hold as requested
    Then no claim is recorded
    And no legal hold request has gone to Records management & retention

  Scenario: A legal hold is requested directly from Records management & retention
    Given a claim is recorded in Disputes & claims
    When the Disputes and claims lead confirms the prepared legal hold request
    Then the legal hold request goes directly to Records management & retention
    And what the hold covers is set there, not in Disputes & claims

  Scenario: A claim is taken in whoever the other party is
    Given the corporation has a claim against another party, or another party has one against it
    When the claim reaches Disputes & claims
    Then it is taken in as a claim, whoever the other party is

  Scenario: A card chargeback is taken in only once the billing provider has handed it back
    Given a card chargeback is still handled as routine in Revenue collection & billing operations
    And the third-party billing provider has not handed it back to Durion
    When the chargeback is brought to Disputes & claims as a claim
    Then it is not taken in as a claim
    And it stays in Revenue collection & billing operations

  Scenario: Intake runs beside Legal's first reading
    Given a claim has reached Disputes & claims
    And Business Support's Legal domain has not yet given its first legal reading
    When the Disputes and claims lead confirms the prepared claim record
    Then the claim is recorded
    And the first legal reading is added when it comes

  Scenario: A claim by an employee comes straight from Employment & separation
    Given an employee or former employee has brought a claim against the corporation
    When it is passed on from Employment & separation
    Then it reaches Disputes & claims directly
    And it is taken in as any other claim

  Scenario: A vendor claim arrives with the contract facts from Procurement
    Given an issue with a corporate or shared vendor has become a claim
    When the Corporate buyer hands the contract facts over from Procurement
    Then they reach Disputes & claims with the contract, its terms and the record of the issue
    And the claim is recorded only once the Disputes and claims lead confirms the prepared claim record
    And nothing about the claim is decided in Procurement

  Scenario: A contract-obligation question that has become a dispute is taken in whole
    Given advice has been given in Contract support on what a contract obliges
    And the question has become a dispute
    When the matter is passed from Contract support to Disputes & claims
    Then the whole matter is taken in as a claim in Disputes & claims
    And Contract support continues only as dispute case support
