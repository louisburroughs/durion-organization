# id: pt:catalog/specification/product-handover
# status: draft
# steward: TBD
# capability: pt:capability/product-handover
# rules: mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio, mgmt:catalog/invariant/only-management-ends-employment,
#        pt:catalog/policy/team-keeps-its-own-tmlu-records
# sources: ontologies/product-team/domain-models/domain-map.md (Product succession & continuity: the Management Team decides
#          on splitting the team, recruiting successors and transferring the product; Decisions from review: cover is
#          arranged by the Management Team; rebuilding sits in Product portfolio management);
#          ontologies/product-team/domain-models/journey-map.md ("Transferring a product to successors or another team";
#          "Handing a product to cover when the team cannot run it");
#          ontologies/management/domain-models/journey-map.md ("Rebuilding a Product Team", stage 4);
#          ontologies/product-team/knowledge-graph/graph.yaml (candidate capability and its mode);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 11, 14 and 15);
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-059)
# The rebuild scenario rests on the candidate journey mgmt:journey/product-team-rebuild alone: the graph's description of
#          the capability names a transfer and cover, not a rebuild (capability entry, open question 1).
# Not specified because undecided: which role holds the confirmation that receivers are ready (a role question); whether customer contracts, vendor arrangements,
#          budget and profit participation pass by this capability; how long the on-call and access overlap lasts; the
#          hand-back from cover; a handover to a buyer outside Durion; what personal data may pass.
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
    Given Product portfolio management is rebuilding the team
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

  # Open register, pt-059. Which role holds the confirmation stays a parked role question (R).
  Scenario: Product handover records the confirmation and Product portfolio management records only the completed transfer
    Given the Management Team has decided to transfer the product to a receiving team
    When a person confirms in Product handover that the receivers are ready on the four conditions
    Then Product handover records the confirmation
    And Product portfolio management records only that the transfer is complete, at stage 7 of the product transfer journey
    And Product portfolio management does not confirm that the receivers are ready

  Scenario: On-call and access overlap during a transfer
    Given the Management Team has decided to transfer the product to a receiving team
    When the product's operation and access are transferred
    Then both teams hold on-call duty and production access for an overlap
    And Identity & access management grants the receivers' access and revokes the handing-over team's under Business Support's policy
    And the whole catalog history passes to the receiving team with its holds

  Scenario: A team with no remaining members is spoken for in the handover
    Given the Management Team has arranged cover for a product whose team has no remaining members
    When the team's side is needed in the handover
    Then the role in Product portfolio management that holds the rebuild speaks for the team, with the people arranged as cover
    And where members remain, they speak for the team instead
