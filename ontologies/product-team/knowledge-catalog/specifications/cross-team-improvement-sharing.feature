# id: pt:catalog/specification/cross-team-improvement-sharing
# status: draft
# steward: TBD
# capability: pt:capability/cross-team-improvement-sharing
# sources: ontologies/product-team/domain-models/domain-map.md (Decisions from review 'Who measures and improves the
#          company's own processes' and 'Who organizes the kaizen and gemba walks'),
#          ontologies/product-team/domain-models/context-map.md (Business Support row on Project management),
#          ontologies/product-team/knowledge-graph/graph.yaml (description, mode reason, owner, relation to Local
#          innovation), ontologies/business-support/knowledge-graph/graph.yaml (kaizen-gemba-walk trigger, stages,
#          gaps and outcome)
# rules: pt:catalog/invariant/consensus-not-voting
# Not specified because undecided: whether the team decides by consensus which agreed changes it shows; what may be
# shown when real work touches customer or personal data; whether taking part is expected of every team. See Open
# questions in capabilities/cross-team-improvement-sharing.md.
Feature: Cross-team improvement sharing
  Taking part in the kaizen and gemba walks Business Support organizes with other teams: showing the Product
  Team's own process improvements and bringing back what other teams have learned.

  Scenario: The team shows only process changes it has agreed
    Given a kaizen and gemba walk organized in Team and individual coaching is due
    And the team has agreed process changes through Team process improvement
    When the Work coordinator prepares what the team offers to show
    Then only process changes the team has agreed by consensus are offered to the Improvement walk host
    And a change the team has not agreed is not offered as the team's improvement

  Scenario: The team takes part in walks and organizes none
    Given the team wants to share its process improvements with other teams
    When no walk has been organized in Team and individual coaching
    Then the team does not organize a walk itself
    And it may offer its improvement to show, and any walk is organized in Team and individual coaching

  Scenario: A lesson brought back changes nothing until the team decides to adopt it
    Given the team has seen another team's improvement at a walk
    When the lesson is captured and brought back
    Then it is put to the team's own decision on what to adopt, by consensus
    And how the team works is unchanged until the team has agreed to adopt it

  Scenario: Each team decides for itself what to adopt
    Given several teams have seen the same improvement at a walk
    When the Product Team decides whether to adopt it
    Then its decision binds no other team
    And no other team and no central quality function decides what the Product Team adopts

  Scenario: Product and technical innovations go to Innovation sharing, not to a walk
    Given the team has discovered a product or technical innovation rather than a process improvement
    When it is offered for a kaizen and gemba walk
    Then it is not shared as a process improvement
    And it is pointed to Innovation sharing, which hands innovations to the Technical Team
