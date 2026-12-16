# id: tech:catalog/specification/tmlu-review
# status: accepted
# version: 1.0.0
# steward: tech:role/tmlu-steward
# capability: tech:capability/tmlu-review
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# rules: pt:catalog/policy/team-keeps-its-own-tmlu-records; bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode reason and role edges of the capability),
#          ontologies/technical/domain-models/journey-map.md (member-advancement stage 5; tmlu-review-cycle
#          trigger, outcome and stages 1 to 4), tech:catalog/contract/tmlu-record-keeping (guarantee 2),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 1, 3, 9 and 12),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 20),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-017),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 1 and other 12),
#          ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16),
#          ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3), CONFIRMATIONS-3.md (K-03, K-05)
# Not specified because undecided: where a revised TMLU is negotiated, agreed and recorded after an advancement;
# whether the review may itself revise a TMLU; whether the review waits for the pay
# and reward decision; who takes part in the review conversation; whether a member's disagreement with the result
# is a dispute (parked, open register 2, confirmation 19);
# the review interval.
# See Open questions in capabilities/tmlu-review.md.
Feature: TMLU review
  Reviewing each member's TMLU against what was agreed and revising it when responsibilities change.

  Background:
    Given a Technical Team member has a current TMLU in the team's own TMLU records

  @proposed
  Scenario: A review after a change of responsibilities finds that the TMLU is to be revised
    Given the member's responsibilities have changed
    When the member's TMLU is reviewed against what was agreed and the responsibilities the member now holds
    And the people in the review conversation find that the TMLU no longer matches them
    Then the result of the review is that a revision is needed
    And the member's current TMLU stands until an agreed TMLU replaces it

  @proposed
  Scenario: A review confirms a TMLU that still matches
    When the member's TMLU is reviewed against what was agreed and the responsibilities the member now holds
    And the people in the review conversation find that it still matches them
    Then the result of the review is that the TMLU is confirmed
    And the member's current TMLU stands unchanged

  Scenario: Evidence that has been gathered is not a review
    Given an AI agent has gathered evidence of what was agreed
    And the Work coordinator has given evidence of delivered work against the member's commitments
    When no review conversation has been held between people
    Then the member's TMLU has not been reviewed
    And there is no result of a review

  Scenario: What is said in a review stays in the team's own records
    Given the member's TMLU has been reviewed
    When another capability needs to know about the review
    Then it learns only that the review was held and which result it had
    And it receives neither the content of the TMLU nor what was said in the review

  Scenario: A review after a raised shortfall takes evidence of delivered work from Project management
    Given a member or the team has raised a shortfall in the member's TMLU commitments
    When the member's TMLU is reviewed
    Then the review takes evidence of the member's delivered work from Project management
    And the evidence is not the result of the review

  Scenario: Evidence later found wrong reopens the review
    Given a review has used evidence of the member's delivered work
    When the recorded status behind that evidence proves wrong
    Then the review is reopened
    And the member is told

  Scenario: A TMLU agreed before the TMLU procedures were in force is reviewed against them at its next review
    Given the member's TMLU was agreed before the TMLU procedures were in force
    And the procedures are now in force
    When the member's TMLU next falls due for review
    Then it is reviewed against the TMLU procedures
    And the TMLU stood until then as agreed

  Scenario: A renegotiation after a held review needs the agreement of those affected
    Given the member's TMLU has been reviewed and the result is that a revision is needed
    When the member and the affected colleagues agree the renegotiated commitments
    Then the revised TMLU is recorded in TMLU record keeping without a consensus decision of the whole team
    And a dispute over it goes to the team's consensus
    And a dispute the team cannot settle goes to Business Support's consensus facilitation, then to the Management Team, whose decision binds the team only on a decision that belongs to it, once facilitation has also failed (The Board, K-03)
    And the Management Team's decision cannot stand in for the member's own agreement: the TMLU is not agreed until the member agrees (The Board, K-05)
