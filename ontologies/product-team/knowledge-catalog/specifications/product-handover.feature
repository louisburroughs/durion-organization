# id: pt:catalog/specification/product-handover
# status: accepted
# version: 1.0.0
# steward: pt:role/continuity-steward
# capability: pt:capability/product-handover
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio, mgmt:catalog/invariant/only-management-ends-employment,
#        pt:catalog/policy/team-keeps-its-own-tmlu-records, mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
# sources: ontologies/product-team/domain-models/domain-map.md (Product succession & continuity: the Management Team decides
#          on splitting the team, recruiting successors and transferring the product; Decisions from review: cover is
#          arranged by the Management Team; rebuilding sits in Product portfolio management);
#          ontologies/product-team/domain-models/journey-map.md ("Transferring a product to successors or another team";
#          "Handing a product to cover when the team cannot run it");
#          ontologies/management/domain-models/journey-map.md ("Rebuilding a Product Team", stage 4);
#          ontologies/product-team/knowledge-graph/graph.yaml (candidate capability and its mode);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 11, 14 and 15);
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-059);
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-039; R-36, pt3-076; P-54, pt3-059);
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-044; P-38; R-13; bss4-032)
# The rebuild scenario rests on the journey mgmt:journey/product-team-rebuild (accepted in round 4b) and the entry's Starts when: the graph's description of
#          the capability names a transfer and cover, not a rebuild (capability entry, open question 1).
# R-36 (pt3-076) prevails over pt-059 on who confirms readiness: the Portfolio steward (The Board, round 5b, 15 December 2026, G6).
# Not specified because undecided: whether customer contracts, vendor arrangements, budget and profit participation pass
#          by this capability; what personal data may pass beyond what the privacy policy allows.
Feature: Product handover
  Passing the product and its knowledge to successors or a receiving team once the Management Team has decided on a
  transfer, or to whoever the Management Team arranges as cover when the team cannot run its product.

  Scenario: A product is handed to the receiving team after the Management Team has decided the transfer
    Given the Management Team has decided to transfer the product to a receiving team
    When the Continuity steward hands the product over
    Then the product's ontology and knowledge pass to the receiving team
    And the running procedures pass to the receiving team
    And the handover is confirmed only after a person has confirmed that the receivers are ready

  Scenario: Nothing is handed over without the Management Team's decision
    Given the Management Team has not decided a transfer of the product
    And the Management Team has arranged no cover and is not rebuilding the team
    When a handover of the product is asked for
    Then nothing is handed over
    And the transfer remains a decision of the Management Team

  Scenario: A product its team cannot run is handed to the cover the Management Team arranged
    Given the team cannot run its product
    And the Management Team has arranged cover in Product portfolio management
    When what is needed to run the product is handed over
    Then it passes to the people arranged as cover
    And Product handover has chosen none of them

  Scenario: The members of a rebuilt team receive the product's knowledge
    Given the team is being rebuilt in Product portfolio management
    And a formed member has joined the team
    When the product's knowledge is handed over
    Then the product's knowledge passes to the new member
    And the new member's commitments are negotiated in Responsibilities & TMLUs, not set by the handover
    And the handover has ended nobody's employment

  Scenario: A transfer's handover is confirmed only on its four conditions
    Given the Management Team has decided to transfer the product to a receiving team
    And the transfer plan in the continuity plan is agreed
    And the product's catalog version history is complete
    And the runbooks are approved
    And the receiving members are on call and have production access
    When a person confirms that the receivers are ready
    Then the handover is confirmed
    And if any of the four is missing, the handover is not confirmed

  # Open register, pt-059; third open register R-36 (pt3-076, The Board's choice): the Portfolio steward confirms.
  Scenario: Product handover records the confirmation, which the Portfolio steward gives
    Given the Management Team has decided to transfer the product to a receiving team
    When the Portfolio steward confirms in Product handover that the receivers are ready on the four conditions
    Then Product handover records the confirmation
    And that the transfer is complete is recorded in Product portfolio management, at stage 7 of the product transfer journey

  Scenario: On-call and access overlap during a transfer
    Given the Management Team has decided to transfer the product to a receiving team
    When the product's operation and access are transferred
    Then both teams hold on-call duty and production access for an overlap
    And the receivers' access is granted and the handing-over team's revoked in Identity & access management, under Business Support's policy
    And the whole catalog history passes to the receiving team with its holds

  # Third open register, P-54 (pt3-059), 10 December 2026.
  Scenario: The overlap ends after one rotation and at most 30 days
    Given a transfer's handover has been confirmed
    When the receiving team has carried one full on-call rotation alone without calling the handing-over team, or 30 days have passed since the confirmation, whichever comes first
    Then the overlap ends
    And the handing-over team's access is removed in Identity & access management

  # Third open register, pt3-039; fourth open register P-38 (pt4-080) and R-13 (pt4-086), The Board, 11 December 2026.
  Scenario: The hand-back from cover is recorded
    Given a product handed to cover comes back to a team
    And the people arranged as cover hold the Continuity steward role for the product
    When the cover's Continuity steward hands back what changed while the cover ran the product
    Then the hand-back lists releases made, incidents and their reviews, changed runbooks, and catalog changes with their version history and holds
    And it lists commitments made to customers, vendor arrangements started, changed or ended, access granted during cover and its revocation, and open matters
    And it holds no assessment of any individual, and personal data passes only as Business Support's privacy policy allows
    And the hand-back is recorded in Product handover once the receiving team's Continuity steward acknowledges receipt

  # Fourth open register, pt4-044, 11 December 2026.
  Scenario: An existing team agrees by consensus before it receives a product
    Given the Management Team has decided to transfer the product to an existing Product Team
    And the receiving team has not recorded its consensus to take the product
    When the Portfolio steward is to confirm that the receivers are ready
    Then readiness is not confirmed and the handover is not confirmed
    And if the receiving team cannot agree, Business Support's facilitation is tried and then the Management Team decides
    And a member who moves with the product joins the receiving team only by that team's consensus on membership

  # Third open register, pt3-039; fourth open register bss4-032, 11 December 2026.
  Scenario: Customer personal data waits for a privacy check and held records stay
    Given the Management Team has decided a sale of the product and the transaction contracts are signed
    And no privacy check on passing customer personal data to the buyer is on record
    And some of the product's records are under a legal hold
    When the product is handed over to the buyer
    Then no customer personal data passes to the buyer
    And the records under the legal hold do not leave until the hold is dealt with

  # Third open register, pt3-039, 10 December 2026.
  Scenario: A sale to a buyer outside Durion passes only what the transaction contracts list
    Given the Management Team has decided a sale of the product and the transaction contracts are signed
    When the product is handed over to the buyer
    Then only what the signed transaction contracts and the approved IP assignment list passes
    And personal data passes only as those contracts and Business Support's privacy policy allow
    And Product handover chooses no buyer, assigns no intellectual property and signs nothing

  Scenario: A team with no remaining members is spoken for in the handover
    Given the Management Team has arranged cover for a product whose team has no remaining members
    When the team's side is needed in the handover
    Then the role in Product portfolio management that holds the rebuild speaks for the team, with the people arranged as cover
    And where members remain, they speak for the team instead
