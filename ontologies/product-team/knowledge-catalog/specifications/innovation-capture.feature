# id: pt:catalog/specification/innovation-capture
# status: accepted
# version: 1.0.0
# steward: pt:role/innovation-liaison
# capability: pt:capability/innovation-capture
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/domain-models/domain-map.md (Product Evolution: "Local innovation");
#          ontologies/product-team/domain-models/context-map.md ("Product engineering | Local innovation | discoveries");
#          ontologies/product-team/domain-models/journey-map.md ("Sharing a local innovation with the Technical Team",
#          stage 1; "Delivering a product feature", stage 8);
#          ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode, secondary mode and mode reason);
#          pt:catalog/contract/innovation-sharing (guarantee 2); pt:catalog/contract/new-product-idea-referral (guarantee 2);
#          mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team;
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 10)
# Not specified because undecided: what follows when the review afterwards finds a record wrong; whether a record may
#          name the member who made the discovery or hold customer information; whether Intellectual property support
#          must be told; discoveries made while running the product, or models the team originated, which no
#          context-map row brings into Local innovation. See Open questions in capabilities/innovation-capture.md.
Feature: Innovation capture
  Noticing and recording innovations discovered in the team while it builds and runs its product.

  Scenario: A discovery made while building is recorded as an innovation
    Given something new has been discovered in Product engineering while the team builds its product
    When the discovery is captured
    Then the innovation is held in Local innovation in the team's own terms
    And Local innovation trials, Innovation sharing and New product idea referral can take it up

  Scenario: At a retirement, capture gathers innovations and reusable knowledge
    Given the Management Team has decided to retire the product
    And the product's records have not been disposed of and the product has not been switched off
    When the harvest is gathered
    Then the innovations held in Local innovation and the product's reusable knowledge, such as its ontology and lessons, are gathered
    And Innovation sharing can hand them to the Technical Team

  @proposed
  Scenario: A member records an innovation that only they noticed
    Given a member has noticed an innovation that was not logged from the team's work
    When the member records it
    Then the innovation is held in Local innovation in the same way as one logged from the team's work

  @proposed
  Scenario: Recording does not wait for the Innovation liaison's review
    Given an innovation has been logged from the team's work
    When the Innovation liaison has not yet reviewed it
    Then the innovation is already held in Local innovation
    And the Innovation liaison can review the record afterwards

  Scenario: Capturing an innovation shares and passes on nothing
    Given an innovation is held in Local innovation
    And no write-up and no referral of it has been approved by the Innovation liaison
    When the Technical Team looks for it, or it is looked for in New product & ontology proposals
    Then nothing has been handed to the Technical Team
    And nothing has been passed on as a new product idea

  Scenario: Capturing an innovation assigns no intellectual property
    Given a discovery has been made in the team
    When it is captured as an innovation in Local innovation
    Then no intellectual property has been recorded or assigned by the capture
    And assigning intellectual property remains reserved to the Management Team
