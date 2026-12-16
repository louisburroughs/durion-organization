# id: pt:catalog/specification/succession-case-preparation
# status: accepted
# version: 1.0.0
# steward: pt:role/continuity-steward
# capability: pt:capability/succession-case-preparation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# rules: mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team,
#        mgmt:catalog/policy/team-failure-determination-reserved-to-the-management-team,
#        mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio
# sources: ontologies/product-team/knowledge-graph/graph.yaml (candidate capability, basis proposal, its description and
#          its mode reason);
#          ontologies/product-team/domain-models/domain-map.md (Product succession & continuity; Decisions from review:
#          arranging cover when the team cannot run its product is reserved to the Management Team; rebuilding sits in
#          Product portfolio management);
#          ontologies/management/domain-models/journey-map.md ("Deciding the succession, transfer or retirement of a
#          product", stage 1);
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-040);
#          ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 11)
# The steps "the members have written it themselves" and "the Continuity steward records" rest on the graph's candidate
#          mode, its reason and its owner.
# Not specified because undecided: how the case reaches the Management Team; what a case must hold and whether it may
#          put a retirement; what it may say about named members;
#          whether a recorded case can be changed or withdrawn.
Feature: Succession case preparation
  Setting out the team's situation and options for the Management Team's decision on splitting the team, recruiting
  successors or transferring the product, including telling it when the team can no longer run its product and needs
  cover or a rebuild.

  Scenario: A succession case sets out the team's situation and its options
    Given the members have set out the team's situation and the options for its product themselves
    When the Continuity steward records the succession case
    Then the succession case stands with the situation and the options it sets out
    And it is ready to be a ground for the Management Team's succession decision

  @proposed
  Scenario: A drafted text alone is not the team's succession case
    Given an AI agent has drafted a succession case
    And the Continuity steward has not recorded it as the members' own
    When the succession case is relied on
    Then no succession case stands
    And the draft is given as a draft only

  Scenario: A succession case decides nothing
    Given a succession case stands and favours one of its options
    When the team relies on the case
    Then no split of the team, recruiting of successors or transfer of the product has been decided
    And the decision remains for the Management Team to make
    And no team has been declared failing

  Scenario: A team that can no longer run its product says so in its case
    Given the team can no longer run its product
    When the Continuity steward records the succession case
    Then the case says that the team can no longer run its product and needs cover or a rebuild
    And the team has arranged no cover and begun no rebuild
    And arranging cover and rebuilding the team remain with the Management Team

  # Third open register pt3-040; Product Evolution 11. Added by the fourth open register (pt4-032).
  Scenario: The case goes to the Management Team only on the team's consensus
    Given a succession case stands
    And the team has not agreed by consensus to submit it
    When the case is to go to the Management Team
    Then the case is not sent
    And where the team has lost most of its people, the remaining members agree it
    And where none remain, the role in Product portfolio management that holds the rebuild speaks for the team

  # Third open register pt3-040; escalation path E-0 to E-3 and K-03. Added by the fourth open register (pt4-032).
  Scenario: Members who cannot agree the case take the common route
    Given a succession case stands
    And the members cannot reach consensus on submitting it
    When the disagreement is to be resolved
    Then Business Support's consensus facilitation is tried first
    And if the team and facilitation have both failed, the Management Team decides and its decision binds the team
    And the team never sends the case or the disagreement to the board of directors itself
