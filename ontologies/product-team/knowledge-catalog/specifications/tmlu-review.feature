# id: pt:catalog/specification/tmlu-review
# status: accepted
# version: 1.0.0
# steward: pt:role/tmlu-steward
# capability: pt:capability/tmlu-review
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# rules: pt:catalog/policy/team-keeps-its-own-tmlu-records, mgmt:catalog/invariant/only-management-ends-employment
# sources: ontologies/product-team/knowledge-graph/graph.yaml (pt:capability/tmlu-review);
#          ontologies/product-team/domain-models/journey-map.md ("Reviewing members' TMLUs"; "Removing a member from
#          the team", stage 1);
#          ontologies/product-team/domain-models/context-map.md (Business Support row "TMLU negotiation & reviews");
#          pt:catalog/contract/tmlu-record-keeping (guarantees 1 and 2); pt:catalog/contract/member-removal-from-team
#          (guarantees 1 and 2)
# Decided 7 December 2026 (ontologies/product-team/domain-models/decisions-steward-survey.md, Management 8, 10, 12 and
#          other 18): a review or direct renegotiation comes before a removal or an escalated unfulfilled commitment;
#          on a removal the review follows the recorded raising, an open review closes as overtaken and no AI agent
#          prepares the comparison; a revision is agreed by team consensus with the member as a decider; a personal
#          stake is declared and the member stands aside.
# Not specified because undecided: the interval of a scheduled review and who takes part; what follows when
#          commitments are not met beyond the escalation route; what AI may read on other occasions. See Open questions in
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

  @proposed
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

  # Steward survey, Management 12 (7 December 2026).
  Scenario: A review on a raised removal
    Given a removal of the member has been raised and recorded
    And a review of the member's TMLU was already open
    When the review on the raised removal is held
    Then the review that was already open closes as overtaken
    And no AI agent prepares the comparison of the member's commitments
    And the people in the review compare the commitments themselves

  # Steward survey, Management 10 (7 December 2026).
  Scenario: A review is held before a removal is decided or a commitment escalated
    Given the team considers a removal of the member, or escalating a commitment the member has not fulfilled
    When no TMLU review or direct renegotiation has been held
    Then the team neither decides the removal nor escalates the commitment
    And Business Support's coaching is offered but is not a condition

  # Steward survey, Management 8 (7 December 2026).
  Scenario: A revision the review finds needed is agreed by the team's consensus and by the member as a party
    Given the result of the review is that a revision is needed
    When the revised commitments have been negotiated between the member and the team
    Then they become the member's TMLU only when the team reaches consensus on them and the member agrees to them as a party
    And the member does not count when the team consents on its side
    And if the member disagrees, the matter follows the consensus-failure route

  # Open register, bss-118 (9 December 2026).
  Scenario: A renegotiation after a held review needs the consensus of the member and the team
    Given a TMLU review has been held
    When the member and the team renegotiate the commitments
    Then the renegotiation counts only when the member and the team agree by consensus
    And it is recorded in Responsibilities & TMLUs
    And if they cannot agree, a Coaching & Advice member who steps outside the debate facilitates, and if consensus still fails the Management Team may decide the team's position, which never stands in for the member's own agreement to the TMLU (K-05), and the matter returns to the team
