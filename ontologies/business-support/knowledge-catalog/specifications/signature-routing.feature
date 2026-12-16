# id: bss:catalog/specification/signature-routing
# status: accepted
# version: 1.0.0
# steward: bss:role/delegated-contract-signatory
# capability: bss:capability/signature-routing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/domain-map.md (Contract support; Scope decisions, Contract
#          signature; Decisions from review, who sets the limits),
#          ontologies/business-support/domain-models/context-map.md (section 4, Management Team, "contracts above
#          delegated limits"), ontologies/management/domain-models/context-map.md,
#          ontologies/business-support/knowledge-graph/graph.yaml,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 1),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 2),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 7),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 12),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 12),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 2),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-013),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-017),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-11, P-31, P-62),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-050, pt4-054, C-01, C-02, P-13),
#          ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-044, bss5-045, bss5-046), BOARD-ANSWERS.md (P-32),
#          ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 6)
# The signing itself within the limit is the capability bss:capability/delegated-contract-signing (its own specification); the scenarios here that mention it state only what this capability promises.
# rules: bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team,
#        mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
# Every scenario assumes a published delegated signature limit. Its form is set (P-31) but its dollar cap is not (the Management Team, at the first operating budget), so no purchase can be checked today; a customer contract on the standard terms is not measured against it (K-17, C-01 A).
# Not covered, because undecided: a contract tested with no limit value; a contract the Management Team
# returns with reasons; a limit that changes before signature. See Open questions in
# capabilities/signature-routing.md.
Feature: Signature routing
  A contract is checked once before signature. A purchase contract is checked against the delegated signature limit, and one above it goes to the Management Team. A customer contract is checked only for the team's own approval and for standard terms, and non-standard terms go to the Management Team. A partner or other contract with no purchase goes to the Management Team for signature.

  Background:
    Given the Management Team has set a delegated signature limit
    And Business Support has published it in the service catalog

  Scenario: A contract above the delegated signature limit goes to the Management Team for signature
    Given a final purchase contract has been prepared for signature
    When the check finds the contract above the delegated signature limit
    Then the contract is sent to the Management Team for signature
    And the team that asked is told that the contract is above the limit

  Scenario: A contract within the delegated signature limit is not sent to the Management Team
    Given a final purchase contract has been prepared for signature
    When the check finds the contract within the delegated signature limit
    Then the contract is not sent to the Management Team
    And the team that asked is told that the contract is signed under the delegated authority

  Scenario: Within the limit a Contract support role on Governance's list of signatories signs
    Given a final contract has been found within the delegated signature limit
    When the contract is signed under the delegated authority
    Then it is signed by a person holding a Contract support role on Governance's list of signatories
    And nobody who is not on that list signs it for the corporation

  Scenario: A Product Team's contract is checked by the one check in Contract support
    Given Sales & customer contracts or Purchasing & outside services has a final contract ready for signature
    When it asks for the contract to be checked before signature
    Then the one check is made here, by the rule for the contract's type, against the limit Governance set and the service catalog published for a purchase
    And the Product Team keeps no second check of its own
    And the Product Team keeps the request, the customer relationship and the hand-over of an above-limit contract to Governance

  Scenario: Sales receives the signed result of a contract signed under the delegated authority
    Given a customer contract on the standard terms was signed under the delegated authority by a Contract support role on Governance's list of signatories
    When the signing is complete
    Then Sales & customer contracts receives the signed result

  Scenario: Supplier risk is checked only for being on record
    Given a vendor contract whose type requires the supplier risk result Procurement records
    When the contract is put forward for signature routing
    Then the check confirms only that the supplier risk result is on record
    And it does not judge the result

  Scenario: A Product Team's own vendor contract within its limits needs no Procurement supplier risk result
    Given a Product Team's own vendor contract, within the team's limits
    And the vendor is not one every product depends on
    When the contract is put forward for signature routing
    Then the check confirms only that the results that apply to that route are on record
    And it neither asks for a supplier risk result from Procurement nor stops for the lack of one
    And it does not judge any result the team made and keeps itself

  Scenario: A sale's terminations and assignments go straight to Management Team signature
    Given a termination or an assignment prepared for a product's sale
    When it is ready for signature
    Then it is sent to the Management Team for signature
    And it is not checked against the delegated signature limit

  Scenario: The check confirms that each required result is on record and does not judge it
    Given a final contract whose type requires a result before signature
    When the contract is put forward for signature routing
    Then the check confirms only that each required result is on record
    And it does not judge the result or ask for checks the contract's type does not require

  @proposed
  Scenario: A contract with a required result missing is not routed for signature
    Given a final contract whose type requires a result that is not on record
    When the contract is put forward for signature routing
    Then it is neither signed under the delegated authority nor sent to the Management Team
    And the team that asked is told which result is missing

  Scenario: The check compares the contract with the published limit and judges nothing else
    Given a final purchase contract has been prepared for signature
    When the contract is checked against the delegated signature limit
    Then the result says only whether the contract is within the limit or above it
    And whether to enter the deal and on what terms stays with the team that asked

  Scenario: Routing above the limit is not an approval
    Given a final contract has been found above the delegated signature limit
    When it is sent to the Management Team for signature
    Then the sending neither approves nor refuses the contract
    And the only limit read is the one Governance set and the service catalog published

  Scenario: A vendor contract's signature outcome returns to Outside service contracting
    Given a Product Team's vendor contract was put forward for signature
    When it is signed, or returned with reasons
    Then the outcome goes to Outside service contracting in Purchasing & outside services

  Scenario: The check and the sending bind nobody
    Given a contract has been sent to the Management Team for signature
    When anyone relies on the result of the check as a signature
    Then nobody is bound by it
    And the contract binds only when a person who may sign it has signed

  # The Board, third open register, P-11 (bss3-058), 10 December 2026; draft. Screening rests on mgmt:rag/research-note-sanctions-reporting-dealing-and-compliance-programmes (finding 4) and bss:rag/research-note-vendor-contracts-sanctions-screening-and-processor-terms (finding 1);
  # still marked "needs evidence" for the security check, the privacy check and the obligations-register result.
  Scenario: A team's own vendor contract within its limits needs four results on record
    Given a Product Team's own vendor contract, within the team's limits
    When the contract is put forward for signature routing
    Then the check confirms that Compliance's screening of the vendor is on record
    And that the vendor security check is on record where the vendor will receive personal or restricted data
    And that the privacy check is on record where the contract involves personal data
    And that each legal obligation the obligations register lists for that kind of contract is on record
    And it asks for trade advice only where Contract support raised a trade question
    And it judges none of the results

  # The Board, third open register, P-31 and P-62 (pt3-067), 10 December 2026; fourth open register,
  # bss4-050 item 2 and C-01 A, 11 December 2026; draft.
  Scenario: A customer contract with non-standard terms goes to the Management Team whatever its value
    Given a final customer contract with Sales & customer contracts' own approval on record
    And it carries a liability, indemnity, extra-credit or termination term outside the published standard terms
    When the contract is put forward for signature routing
    Then the contract is sent to the Management Team for signature
    And no value is compared with any limit

  # Fourth open register, bss4-050 item 2 and C-01 A (K-17), 11 December 2026; draft.
  Scenario: A customer contract is checked for the team's approval, not against the delegated signature limit
    Given a final customer contract on the published standard terms
    When the contract is put forward for signature routing
    Then the check confirms that Sales & customer contracts' own approval is on record
    And the contract's value is not compared with the delegated signature limit
    And the contract is not sent to the Management Team

  @proposed
  Scenario: A customer contract without the team's approval on record is not routed
    Given a final customer contract whose Sales & customer contracts' approval is not on record
    When the contract is put forward for signature routing
    Then it is neither signed under the delegated authority nor sent to the Management Team
    And the team that asked is told that its approval is missing

  # Fourth open register, bss4-050 item 1 and C-01 A, 11 December 2026; draft. A purchase with non-standard
  # terms goes to the Management Team (P-31: a purchase not on standard terms is outside the delegated limit;
  # fifth open register, bss5-044 B, 11 December 2026).
  Scenario Outline: A purchase contract is measured by its total payable over the committed term
    Given a final <kind> contract on the published standard terms
    And its total payable over the committed term, one-off and recurring fees together after discounts, is <position> the outside-buying limit
    And it runs 12 months or less
    When the contract is checked against the delegated signature limit
    Then the result is that the contract is <result>

    Examples:
      | kind                            | position | result                |
      | vendor                          | within   | within the limit      |
      | partner where Durion pays       | within   | within the limit      |
      | vendor                          | above    | above the limit       |

  Scenario: A purchase contract with no fixed term counts 12 months of fees
    Given a final vendor contract with no fixed term
    When its value is measured for the delegated signature limit
    Then 12 months of its fees are counted

  # Fourth open register, bss4-050 item 3 and C-02 A, 11 December 2026; draft.
  Scenario Outline: A contract with no purchase goes to the Management Team for signature
    Given a final <kind> ready for signature
    When the contract is put forward for signature routing
    Then it is sent to the Management Team for signature
    And it is not signed under the delegated authority

    Examples:
      | kind                                    |
      | partner contract with no purchase       |
      | standard non-disclosure agreement       |
      | research agreement                      |
      | settlement                              |

  # The Board, fourth open register, P-13 (bss4-067), 11 December 2026; draft.
  Scenario Outline: Each contract type has its own list of results on record
    Given a final <kind> ready for signature
    When the contract is put forward for signature routing
    Then the check confirms that sanctions screening of the counterparty is on record
    And that the privacy check is on record where <privacy condition>
    And that each obligation the obligations register lists for that kind of contract is on record
    And it asks for trade advice only where Contract support raised a trade question
    And it judges none of the results

    Examples:
      | kind               | privacy condition                                      |
      | customer contract  | Durion will process personal data for the customer     |
      | partner contract   | personal data is shared                                |
      | research agreement | personal data is shared                                |

  Scenario: A partner contract also needs the vendor security check where the partner receives personal or restricted data
    Given a final partner contract under which the partner will receive personal or restricted data
    When the contract is put forward for signature routing
    Then the check confirms that the vendor security check is on record

  # Fourth open register, pt4-054; The Board, P-32 A, 11 December 2026; draft.
  Scenario: A renegotiated contract that changes price, term, scope or terms passes the check again
    Given a signed vendor contract is renegotiated, or an amendment changes its price, term, scope or terms
    When the changed contract is ready for signature
    Then it passes signature routing again, measured as it will stand after the change
    And the results that apply are on record again before signature

  Scenario: An amendment that changes none of price, term, scope or terms does not pass the check again
    Given a signed contract is amended only to give a new contact address
    When the amendment is ready for signature
    Then it is not checked against the delegated signature limit again

  Scenario: A renewal on unchanged terms is not re-measured
    Given a signed vendor contract is renewed on unchanged terms
    When the renewal is ready
    Then it is not measured against the limits again

  # Fifth open register, bss5-045 A as narrowed by bss-legal, 11 December 2026; draft (contract guarantee 18).
  Scenario Outline: A termination or assignment other than a sale's is routed as the contract it ends or transfers was
    Given a signed contract that was routed <original route>
    And a termination or an assignment of it on its existing terms, not for a product's sale
    When the termination or assignment is put forward for signature routing
    Then it is routed <same route>

    Examples:
      | original route             | same route                                  |
      | within the delegated limit | for signature under the delegated authority |
      | to the Management Team     | to the Management Team                      |

  Scenario: A termination that adds a payment or a release of claims is a settlement
    Given a termination that adds a payment or a release of claims beyond the contract's own terms
    When it is put forward for signature routing
    Then it is sent to the Management Team as a settlement

  Scenario: A notice on the existing terms is not measured again
    Given a notice given under a signed contract's existing terms
    When it is ready
    Then it is not measured against the limits again

  Scenario: A payment that ending or transferring a contract commits is measured as a purchase of its own
    Given a termination or an assignment that commits Durion to a payment
    When it is put forward for signature routing
    Then the payment is measured against the limits as a purchase of its own
