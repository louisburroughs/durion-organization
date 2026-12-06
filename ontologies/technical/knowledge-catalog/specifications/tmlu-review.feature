# id: tech:catalog/specification/tmlu-review
# status: draft
# steward: TBD
# capability: tech:capability/tmlu-review
# rules: pt:catalog/policy/team-keeps-its-own-tmlu-records; bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs),
#          ontologies/technical/knowledge-graph/graph.yaml (description, mode reason and role edges of the capability),
#          ontologies/technical/domain-models/journey-map.md (member-advancement stage 5; tmlu-review-cycle
#          trigger, outcome and stages 1 to 4), tech:catalog/contract/tmlu-record-keeping (guarantee 2)
# Not specified because undecided: where a revised TMLU is negotiated, agreed and recorded after an advancement;
# who decides an advancement; whether the review may itself revise a TMLU; whether the review waits for the pay
# and reward decision; who takes part in the review conversation; what follows when the member disagrees or
# commitments are not met; the review interval; what an AI agent may read.
# See Open questions in capabilities/tmlu-review.md.
Feature: TMLU review
  Reviewing each member's TMLU against what was agreed and revising it when responsibilities change.

  Background:
    Given a Technical Team member has a current TMLU in the team's own TMLU records

  Scenario: A review after a change of responsibilities finds that the TMLU is to be revised
    Given the member's responsibilities have changed
    When the member's TMLU is reviewed against what was agreed and the responsibilities the member now holds
    And the people in the review conversation find that the TMLU no longer matches them
    Then the result of the review is that a revision is needed
    And the member's current TMLU stands until an agreed TMLU replaces it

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
