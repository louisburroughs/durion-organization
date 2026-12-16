# id: pt:catalog/specification/new-venture-proposal
# status: accepted
# version: 1.0.0
# steward: pt:role/venture-proposer
# capability: pt:capability/new-venture-proposal
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/invariant/consensus-not-voting
# sources: ontologies/product-team/domain-models/domain-map.md (Product Evolution: "New product & ontology proposals";
#          "What the team decides, and what is reserved");
#          ontologies/product-team/domain-models/context-map.md (section 2: "The roadmap and proposals are collective decisions";
#          Management Team: "New product & ontology proposals | proposals ⇄ venture, succession & failure decisions");
#          ontologies/product-team/domain-models/journey-map.md ("Proposing a new product or ontology", stages 5 to 8);
#          ontologies/management/domain-models/journey-map.md ("Authorizing and establishing a new venture", outcome);
#          ontologies/product-team/knowledge-graph/graph.yaml (the capability and its edges)
# Not specified because undecided: whether every part must be present; withdrawal and resubmission; what the
#          proposal is decided against; proposals from the Technical or Management Team. Incubation criteria are set
#          per venture at authorization (fourth open register P-36, C-08); contract guarantee 5 has no scenario.
#          See Open questions in capabilities/new-venture-proposal.md.
Feature: New venture proposal
  Preparing and submitting a proposal for a new ontology or application for the Management
  Team to decide whether to authorize.

  Scenario: A proposal the team agreed by consensus is submitted for the venture decision
    Given an opportunity assessment, a proposed ontology and a business model outline have been approved for a new product idea
    And the Product Team has agreed by consensus to propose the new product
    When the Venture proposer submits the venture proposal
    Then Product portfolio management holds the venture proposal for the Management Team's decision
    And the proposal carries the opportunity assessment, the proposed ontology and the business model outline

  Scenario: A proposal without the team's consensus is not submitted
    Given a venture proposal has been assembled
    And the Product Team has not reached consensus to propose the new product
    When submission of the venture proposal is asked for
    Then the venture proposal is not submitted

  Scenario: A submitted proposal starts no venture
    Given a venture proposal has been submitted
    And the Management Team has not authorized the venture
    When the Product Team considers replacing its product mandate with the new product
    Then the venture is not started
    And the decision whether to authorize it remains with the Management Team

  Scenario: The proposing team receives the venture decision
    Given a venture proposal has been submitted
    When the Management Team decides whether to authorize the venture
    Then the proposing Product Team holds the venture decision
    And a decision to decline is held with its reasons
