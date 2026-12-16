# id: pt:catalog/specification/authorized-venture-handover
# status: accepted
# version: 1.0.0
# steward: pt:role/venture-proposer
# capability: pt:capability/authorized-venture-handover
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/domain-models/domain-map.md (Product Evolution: "New product & ontology proposals";
#          reserved column: "assign IP"; Decisions from review: "Who forms the first members of a new Product Team");
#          ontologies/management/domain-models/domain-map.md (Decisions from review: "Who approves IP assignments and owns
#          Durion's intellectual property?");
#          ontologies/product-team/domain-models/journey-map.md ("Handing over an authorized venture");
#          ontologies/management/domain-models/journey-map.md ("Authorizing and establishing a new venture", stages 5 and 6);
#          ontologies/product-team/knowledge-graph/graph.yaml (the capability and its edges);
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 13)
# Not specified because undecided: whether members of the proposing team may join the venture; a venture taken
#          up by the proposing team or another existing team; what "what the team learned" holds; whether the
#          receiver acknowledges the hand-over; the order of hand-over and IP assignment for IP Durion already owns.
#          See Open questions in capabilities/authorized-venture-handover.md.
Feature: Authorized venture handover
  Passing the proposal, the drafted ontology and what the proposing team learned to whoever
  takes up the venture once the Management Team has authorized it, including the first
  members it forms for a new Product Team.

  Scenario: An authorized venture is handed over to those who take it up
    Given the Management Team has authorized the proposed venture
    And the first members of the new Product Team have been formed in Product portfolio management
    When the Venture proposer hands over the venture
    Then the first members hold the venture proposal, the drafted ontology and what the proposing team learned

  Scenario: A venture that is not authorized is not handed over
    Given a venture proposal has been submitted
    And the Management Team has not authorized the venture
    When a hand-over of the venture is asked for
    Then nothing is handed over as an authorized venture

  Scenario: The hand-over assigns no intellectual property
    Given the Management Team has authorized the proposed venture
    When the Venture proposer hands over the venture
    Then no intellectual property is assigned by the hand-over
    And approval of any IP assignment remains with Product portfolio management

  Scenario: The hand-over waits for the assignment of IP from outside Durion
    Given the Management Team has authorized the proposed venture
    And the venture needs intellectual property from outside Durion
    And its assignment to Durion has not been executed
    When a hand-over of the venture is asked for
    Then nothing is handed over
    And the hand-over goes ahead once the assignment has been approved in Product portfolio management and signed by a listed signatory

  Scenario: The proposing team keeps its own product
    Given the Management Team has authorized the proposed venture
    When the Venture proposer hands over the venture
    Then the proposing Product Team's existing product and its mandate are not handed over
