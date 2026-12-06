# id: bss:catalog/specification/tmlu-review
# status: draft
# steward: TBD
# capability: bss:capability/tmlu-review
# rules: bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records, mgmt:catalog/invariant/only-management-ends-employment
# sources: ontologies/business-support/knowledge-graph/graph.yaml (bss:capability/tmlu-review, description and mode reason);
#          ontologies/business-support/domain-models/journey-map.md ("Resolving an unfulfilled TMLU commitment", stages 1, 2
#          and 4; "Reviewing members' TMLUs");
#          bss:catalog/contract/tmlu-record-keeping (guarantees 1 and 2); bss:catalog/contract/tmlu-negotiation (guarantee 1);
#          Business Support domain map, Decisions from review, "Who keeps TMLU records?" and "What is shared on escalation?"
# Not specified because undecided: whether the direct discussion is this capability; what counts as an unfulfilled
#          commitment and who may raise it; the interval of a scheduled review and who takes part; what follows when the
#          member disagrees; how a personal stake is handled; the hand-over to conflict coaching inside the team; what AI
#          may read. See Open questions in capabilities/tmlu-review.md.
Feature: TMLU review
  Reviewing each Business Support Team member's TMLU commitments and finding which no longer fit,
  including, in a direct discussion, a commitment that is not being met.

  Background:
    Given a member of the Business Support Team has a current TMLU in the team's own TMLU records

  Scenario: A direct discussion finds that an unmet commitment is being met again
    Given a member has raised that one of the member's commitments is not being met
    When the member and the rest of the team review the commitment in a direct discussion
    And they find that it is being met
    Then the result of the review is that the commitment stands
    And the member's current TMLU stands

  Scenario: A commitment the direct discussion does not settle goes to renegotiation
    Given a member has raised that one of the member's commitments is not being met
    When the member and the rest of the team review the commitment in a direct discussion
    And they find that it no longer fits
    Then the result of the review is that the commitment is to be renegotiated
    And the member's current TMLU stands until a renegotiated TMLU replaces it in the team's own TMLU records

  Scenario: A flag raised with the help of AI is not a review
    Given an AI agent has flagged a commitment that no longer fits the work
    And no review has been held between the member and the rest of the team
    When the result of the review is asked for
    Then there is no result
    And the member's current TMLU stands

  Scenario: What is said in a review stays in the team's own records
    Given the member and the rest of the team have reviewed the member's commitments
    When another capability, another domain or the Management Team asks about the review
    Then it learns only that the review was held and which result it had
    And it learns nothing of the content of the TMLU or of what was said

  Scenario: A review escalates nothing and ends no employment
    Given the member and the rest of the team have reviewed a commitment that is not being met
    When the review has a result
    Then the result is about the commitment only
    And no issue is escalated to the Management Team by the review
    And the person's employment is not ended by the review
