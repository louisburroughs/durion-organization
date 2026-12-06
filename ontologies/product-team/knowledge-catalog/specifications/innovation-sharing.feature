# id: pt:catalog/specification/innovation-sharing
# status: draft
# steward: TBD
# capability: pt:capability/innovation-sharing
# sources: ontologies/product-team/domain-models/domain-map.md (Product Evolution: "Local innovation");
#          ontologies/product-team/domain-models/context-map.md (Technical Team: "Local innovation | innovations discovered locally | Out to the Technical Team");
#          ontologies/technical/domain-models/context-map.md (design rule 3, "Generalize at the boundary"; Product Teams:
#          "Technology research & experiments | innovations discovered locally | Into the Technical Team");
#          ontologies/product-team/domain-models/journey-map.md ("Sharing a local innovation with the Technical Team", stage 5;
#          "Retiring a product", stage 8);
#          ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode and mode reason);
#          mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
# Not specified because undecided: whether a local trial or the recording of intellectual property must come
#          first; what a write-up must contain and whether it may hold customer information or name a person;
#          whether the team agrees by consensus what is shared; whether the Technical Team may decline an
#          innovation and whether the outcome comes back; at a retirement, what reusable knowledge is beyond the
#          innovations held, and whether the harvest can still be done after records are disposed of and the
#          product is switched off. See Open questions in capabilities/innovation-sharing.md.
Feature: Innovation sharing
  Handing locally discovered innovations to the Technical Team to generalize and reuse.

  Scenario: An innovation the Innovation liaison approves is handed to the Technical Team
    Given an innovation discovered in the team is held in Local innovation
    And a write-up of the innovation has been drafted in the team's own terms
    When the Innovation liaison approves the write-up
    Then the innovation is with the Technical Team in Technology research & experiments
    And the Technical Team can take it in to generalize and reuse

  Scenario: A write-up that is not approved hands nothing over
    Given a write-up of an innovation has been drafted
    And the Innovation liaison has not approved the write-up
    When the Technical Team looks for the innovation
    Then no innovation has been handed over

  Scenario: The innovations of a product being retired are handed over in the same way
    Given the Management Team has decided to retire the product
    And an innovation discovered in the team is held in Local innovation
    And a write-up of the innovation has been drafted
    When the Innovation liaison approves the write-up
    Then the innovation is with the Technical Team in Technology research & experiments

  Scenario: Sharing an innovation assigns no intellectual property
    Given the Innovation liaison has approved the write-up of an innovation
    When the innovation is handed to the Technical Team
    Then no intellectual property has been assigned by the sharing
    And assigning intellectual property remains reserved to the Management Team
