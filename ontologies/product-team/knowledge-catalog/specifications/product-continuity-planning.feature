# id: pt:catalog/specification/product-continuity-planning
# status: accepted
# version: 1.0.0
# steward: pt:role/continuity-steward
# capability: pt:capability/product-continuity-planning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team,
#        pt:catalog/invariant/consensus-not-voting, pt:catalog/policy/team-keeps-its-own-tmlu-records,
#        mgmt:catalog/invariant/only-management-ends-employment
# sources: ontologies/product-team/domain-models/domain-map.md (Product succession & continuity: "Keeping a successful
#          product supported. The Management Team decides on splitting the team, recruiting successors, transferring
#          the product");
#          ontologies/product-team/domain-models/journey-map.md ("Transferring a product to successors or another team",
#          stage 1; "Reviewing product health and continuity", stages 4 and 5);
#          ontologies/product-team/knowledge-graph/graph.yaml (candidate capability and its mode);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 1 and 14);
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-111)
# The steps "the members have agreed it" rest on the graph's candidate mode and its reason ("which they must discuss
#          and agree"), on the candidate journey's consensus stage and on Product Evolution 1 (consensus at the
#          periodic review).
# The last scenario rests on the candidate journey pt:journey/product-transfer, stage 1, and on Product Evolution 14.
# Not specified because undecided: what a continuity plan must hold and how often the periodic review takes place; what
#          may be recorded of a member's intentions and circumstances; who plans when most members have left.
# A review the members cannot agree leaves the earlier plan standing and follows the team's consensus-failure route
#          (Product Evolution 1; third open register, escalation path E-0 to E-3, open-register-3/REVISIT.md, 10 December 2026, and K-03, superseding Strategy & Governance 6 and 7 and open register 2, confirmation 16); that route is specified with Consensus
#          decisions & escalation, not here.
Feature: Product continuity planning
  Planning how a successful product stays supported as the team and its members change.

  Scenario: A continuity plan stands once the members have agreed it
    Given the Continuity steward has proposed a continuity plan for the product at its periodic review
    And the members have discussed their own intentions and circumstances
    When the members agree the plan by consensus
    Then the continuity plan stands as the team's plan for keeping the product supported
    And it shows how the product stays supported as the team and its members change

  Scenario: A plan the members have not agreed does not stand
    Given the Continuity steward has proposed a continuity plan for the product
    And the members have not agreed it
    When the plan is relied on
    Then the proposed continuity plan does not stand
    And an earlier agreed plan stays as it was

  Scenario: The plan decides nothing that is reserved to the Management Team
    Given the continuity plan shows that the team cannot keep the product supported by its own means
    When the plan is agreed
    Then the plan has not split the team, recruited successors or transferred the product
    And the team's situation and options go to the Management Team as a succession case
    And the plan has changed no TMLU and ended nobody's employment

  Scenario: The plan is brought up to date for a transfer the Management Team has decided
    Given the Management Team has decided to transfer the product to a receiving team
    When the Continuity steward brings the continuity plan up to date for the handover
    Then the plan shows how the product stays supported until the receiving team runs it
    And the transfer plan, of what passes, in what order and by when, is part of the continuity plan
    And the plan has chosen no receiver

  Scenario: The Continuity steward updates the plan between reviews
    Given the team has an agreed continuity plan
    And the periodic review of the plan is not yet due
    When the Continuity steward brings the plan up to date
    Then the updated plan stands without waiting for the team's consensus
    And the update is taken into the next periodic review, which the team agrees by consensus

  # Open register, pt-111 (Board choice, option B).
  Scenario: A vendor failure notice is recorded against the matching vendor dependency
    Given the team has a continuity plan
    And Reliability monitoring has published the vendor services the product depends on
    When a vendor failure notice arrives for one of those vendors
    Then the notice is recorded against the matching vendor dependency in the plan
    And the sections of the plan that depend on that vendor are found from the published vendor services
    And the plan is marked as needing review
    And the Continuity steward may update the plan before the next periodic review without waiting for consensus
    And the next periodic review takes the change to the team's consensus
    And no budget limit and no purchasing limit has changed

  Scenario: A vendor failure that leads the team to leave the vendor hands the plan to exit planning
    Given a vendor failure notice has been recorded and the plan is marked as needing review
    When the team decides by consensus to start exit planning for that vendor
    Then the plan hands over to Team vendor exit planning
    And the plan has not itself started the exit
