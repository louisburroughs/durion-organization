# id: tech:catalog/specification/technology-scouting
# status: accepted
# version: 1.0.0
# steward: tech:role/technology-researcher
# capability: tech:capability/technology-scouting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Technology research & experiments; purpose
#          "Practices and tooling, not execution" and "Demonstrate, don't police"),
#          ontologies/technical/domain-models/context-map.md (section 3, anti-corruption layer; "Technology
#          vendors & open-source communities | Technology research & experiments | tools to evaluate"),
#          ontologies/technical/domain-models/journey-map.md (Recommending an agent framework or automation
#          tool, stage 1; Scouting a new technology into an experiment; Setting the research agenda, stage 1),
#          ontologies/technical/knowledge-graph/graph.yaml (mode and mode reason; candidate)
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions;
#        tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
# The first two scenarios rest on the graph's candidate mode (AI-autonomous) and its reason, not on a
# recorded decision. "Watch list" is the mode reason's word; "within the scouting scope" names the "set
# scope" of the mode reason, which is not yet set.
# Not covered, because undecided: what the scouting scope is and who sets it; what follows when the
# review afterwards finds an entry wrong; how a candidate passes to Vendor and licence assessment or the
# research agenda; signals from AI & Agent Engineering. See Open questions in
# capabilities/technology-scouting.md.
Feature: Technology scouting

  @proposed
  Scenario: A technology spotted within the scouting scope is put on the watch list
    Given a new technology, tool or method is found in a source within the scouting scope
    When technology scouting records it
    Then it is on the watch list, described in Durion's own terms with where it was found
    And it is available as a candidate topic for the research agenda

  @proposed
  Scenario: Entries an AI agent records unattended are reviewed afterwards by a person
    Given an AI agent has recorded entries on the watch list with no person present
    When the Technology researcher reviews the watch list
    Then every entry recorded since the last review is open to that review

  Scenario: Scouting commits Durion to nothing with a vendor or a community
    Given a vendor or an open-source community offers a tool to evaluate
    When technology scouting records the tool on the watch list
    Then nothing has been bought, licensed or agreed with the vendor or the community
    And nothing of the tool runs in production

  Scenario: An entry on the watch list is not a recommendation
    Given a candidate agent framework is on the watch list
    When a team reads the watch list
    Then the framework is not shown as recommended by the Technical Team
    And no team is asked to adopt it
