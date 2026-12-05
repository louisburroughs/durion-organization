# id: pt:catalog/specification/tmlu-review
# status: draft
# steward: TBD
# capability: pt:capability/tmlu-review
# rules: pt:catalog/policy/team-keeps-its-own-tmlu-records, mgmt:catalog/invariant/only-management-ends-employment
# sources: ontologies/product-team/knowledge-graph/graph.yaml (pt:capability/tmlu-review);
#          ontologies/product-team/domain-models/journey-map.md ("Reviewing members' TMLUs"; "Removing a member from
#          the team", stage 1);
#          ontologies/product-team/domain-models/context-map.md (Business Support row "TMLU negotiation & reviews");
#          pt:catalog/contract/tmlu-record-keeping (guarantees 1 and 2); pt:catalog/contract/member-removal-from-team
#          (guarantees 1 and 2)
# Not specified because undecided: whether resolution must be attempted before a removal; the interval of a scheduled
#          review and who takes part; how a revision becomes the member's TMLU; what follows when the member disagrees
#          or commitments are not met; how a personal stake is handled; what AI may read. See Open questions in
#          capabilities/tmlu-review.md.
Feature: TMLU review
  Reviewing each member's TMLU against what was committed and revising it when responsibilities change.

  Background:
    Given a member of the team has a current TMLU in the team's own TMLU records

  Scenario: A review confirms a TMLU that still matches
    Given a review of the member's TMLU is due
    When the member and the team review the TMLU against what was committed
    And they find that it still matches
    Then the result of the review is that the TMLU is confirmed
    And the member's current TMLU stands

  Scenario: A review after a change of responsibilities finds that the TMLU is to be revised
    Given the member's responsibilities have changed
    When the member and the team review the TMLU against the responsibilities the member now holds
    Then the result of the review is that a revision is needed
    And the member's current TMLU stands until an agreed TMLU replaces it in the team's own TMLU records

  Scenario: Evidence that has been gathered is not a review
    Given commitments have been compared with delivered work with the help of AI
    And no review conversation has been held between the member and the team
    When the result of the review is asked for
    Then there is no result
    And the member's current TMLU stands

  Scenario: What is said in a review stays in the team's own records
    Given the member and the team have reviewed the member's TMLU
    When another team or another capability asks about the review
    Then it learns only that the review was held and which result it had
    And it learns nothing of the content of the TMLU or of what was said

  Scenario: A review held when a member's leaving is raised removes nobody
    Given members have raised that the member should leave the team
    When the member's TMLU is reviewed against what was committed
    Then the review has a result about the TMLU only
    And the person remains a member of the team unless the team reaches consensus on a removal
    And the person's employment is not ended by the review
