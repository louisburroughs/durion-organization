# id: pt:catalog/specification/innovation-sharing
# status: accepted
# version: 1.0.0
# steward: pt:role/innovation-liaison
# capability: pt:capability/innovation-sharing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/domain-models/domain-map.md (Product Evolution: "Local innovation");
#          ontologies/product-team/domain-models/context-map.md (Technical Team: "Local innovation | innovations discovered locally | Out to the Technical Team");
#          ontologies/technical/domain-models/context-map.md (design rule 3, "Generalize at the boundary"; Product Teams:
#          "Technology research & experiments | innovations discovered locally | Into the Technical Team");
#          ontologies/product-team/domain-models/journey-map.md ("Sharing a local innovation with the Technical Team", stage 5;
#          "Retiring a product", stage 8);
#          ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode and mode reason);
#          mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team;
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 1, 5, 10 and 11);
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 2 and 14);
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-062, pt-075, pt-076, tech-079);
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-044, pt2-054, pt2-055)
# Not specified because undecided: what a write-up must contain and whether it may hold customer information or name a person;
#          whether the Technical Team may decline an innovation at intake. See Open questions in
#          capabilities/innovation-sharing.md.
Feature: Innovation sharing
  Handing locally discovered innovations to the Technical Team to generalize and reuse.

  # Decisions from the steward survey (Technical Team), Experimentation & Innovation 14.
  Scenario: A trial is optional and its result travels with the write-up
    Given an innovation is held in Local innovation
    And a local trial of it has been run and its result recorded
    When the Innovation liaison approves the write-up
    Then the write-up handed to the Technical Team carries the trial result
    And an innovation with no trial is handed over in the same way, without a trial result

  # Decisions from the steward survey (Technical Team), Experimentation & Innovation 2.
  Scenario: The origin team receives the adoption report
    Given an innovation has been handed to the Technical Team
    When Innovation adoption reporting sends the origin team its adoption report
    Then the adoption report is recorded and attached to the innovation's record in Local innovation
    And nothing in the hand-over waited for it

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

  Scenario: The Innovation liaison passes an innovation on without waiting for the team's consensus
    Given a write-up of an innovation has been drafted
    And the team has not been asked to agree the sharing by consensus
    When the Innovation liaison approves the write-up
    Then the innovation is with the Technical Team

  Scenario: The hand-over ends Local innovation's part and the outcome comes back
    Given the Innovation liaison has approved the write-up of an innovation
    When the innovation is handed to the Technical Team
    Then Local innovation's journey ends at the hand-over to the Technical Team's generalization and validation journey
    And the outcome and the credit for the discovery later come back to Local innovation from that journey

  # Open register, pt-075 and tech-079 (one sender); pt-062 (the record).
  Scenario: The outcome and credit are sent by the Technical Team's innovation intake and recorded
    Given the Technical Team has validated and generalized an innovation handed over by the team
    When the Technical Team's innovation intake sends the origin team the outcome and the credit for the discovery
    Then the outcome and the credit are recorded against the innovation in Local innovation
    And no other capability sends them

  # Open register 2, tech2-044 (Board choice C).
  Scenario: The experiment's findings come back from the Technical Team's innovation intake and are recorded
    Given an innovation handed over by the team has been tried in a Technical Team experiment
    When the Technical Team's innovation intake sends the origin team the experiment's findings
    Then the findings are recorded against the innovation in Local innovation
    And nothing in the hand-over waited for them

  # Open register 2, tech2-044 (Board choice C), with the condition of pt-product-evolution; open register, pt-076.
  Scenario: The origin team's advice on meaning does not bind it to adopt the generalized result
    Given the Innovation generalizer has asked the origin team, through the Technical Team's innovation intake, what the innovation means
    When the origin team gives its answer
    Then the answer is advice and the approval of the generalized draft does not wait for it
    And the origin team is not bound by its advice to adopt the generalized result

  Scenario: The harvest of a product being retired comes first and covers reusable knowledge
    Given the Management Team has decided to retire the product
    And the product's records have not been disposed of and the product has not been switched off
    And Innovation capture has gathered the product's innovations and its reusable knowledge, such as its ontology and lessons
    When the Innovation liaison approves the harvest's write-up
    Then the innovations reach the Technical Team through its innovation intake
    And the ontology reaches it through its intake
    And the ontology is also offered to the shared semantic model registry, without any obligation to take it
    And the retirement may then go on to dispose of records and switch the product off

  Scenario: A team that has lost most of its people still has someone to speak for it in a harvest
    Given the Management Team has decided to retire the product
    And the product's team has no remaining members
    When the harvest is to be handed over
    Then the role in Product portfolio management that holds the rebuild speaks for the team, with the people arranged as cover

  Scenario: Sharing an innovation assigns no intellectual property
    Given the Innovation liaison has approved the write-up of an innovation
    When the innovation is handed to the Technical Team
    Then no intellectual property has been assigned by the sharing
    And assigning intellectual property remains reserved to the Management Team

  # Third open register P-65 (pt3-069). Added by the fourth open register (pt4-032). The law behind it is not in the RAG (pt4-096).
  Scenario: Sharing inside Durion does not wait for the IP to be recorded, and nothing leaves Durion first
    Given the Innovation liaison has approved the write-up of an innovation
    And the innovation has not yet been recorded as Durion intellectual property
    When the innovation is handed to the Technical Team
    Then the hand-over goes ahead while the recording runs alongside it
    And Innovation sharing discloses nothing outside Durion
    And any disclosure outside Durion waits until the recording is done
