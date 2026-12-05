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
#          ontologies/product-team/knowledge-graph/graph.yaml (candidate capability and its mode)
# The last scenario rests on the candidate journey mgmt:journey/product-team-rebuild alone: the graph's description of the
#          capability names a transfer and cover, not a rebuild (capability entry, open question 1).
# Not specified because undecided: who hands over when most members have left; what shows that receivers are ready and who
#          confirms it; whether customer contracts, vendor arrangements, access, budget and profit participation pass by
#          this capability; the hand-back from cover; a handover to a buyer outside Durion; what personal data may pass.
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
