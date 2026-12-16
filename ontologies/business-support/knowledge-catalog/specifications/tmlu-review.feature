# id: bss:catalog/specification/tmlu-review
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-tmlu-record-keeper
# capability: bss:capability/tmlu-review
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 4 scenarios tagged @proposed stay proposals (approval round 5c)
# rules: bss:catalog/policy/business-support-team-keeps-its-own-tmlu-records, mgmt:catalog/invariant/only-management-ends-employment
# sources: ontologies/business-support/knowledge-graph/graph.yaml (bss:capability/tmlu-review, description and mode reason);
#          ontologies/business-support/domain-models/journey-map.md ("Resolving an unfulfilled TMLU commitment", stages 1, 2
#          and 4; "Reviewing members' TMLUs");
#          bss:catalog/contract/tmlu-record-keeping (guarantees 1 and 2); bss:catalog/contract/tmlu-negotiation (guarantee 1);
#          Business Support domain map, Decisions from review, "Who keeps TMLU records?" and "What is shared on escalation?";
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 7)
# Decided 7 December 2026 (steward survey, Team Management 7): any member, the member concerned included, may raise a
#          commitment missed by its agreed date; the direct discussion is part of TMLU review; a held review comes before
#          renegotiation; progress tracking only shows deviations.
# Not specified because undecided: the interval of a scheduled review and who takes part; what follows when the
#          member disagrees; how a personal stake is handled; what AI
#          may read. See Open questions in capabilities/tmlu-review.md.
Feature: TMLU review
  Reviewing each Business Support Team member's TMLU commitments and finding which no longer fit,
  including, in a direct discussion, a commitment that is not being met.

  Background:
    Given a member of the Business Support Team has a current TMLU in the team's own TMLU records

  # Steward survey, Team Management 7 (7 December 2026).
  Scenario: Any member may raise a commitment missed by its agreed date
    Given one of a member's commitments was missed by its agreed date
    When any member of the Business Support Team, the member concerned included, raises it
    Then a TMLU review of the commitment is opened
    And the direct discussion of the commitment is held as part of that review

  Scenario: Progress tracking only shows a deviation and opens no review
    Given progress tracking shows that planned work deviates from a member's commitment
    When no member has raised the commitment
    Then no TMLU review is opened by progress tracking
    And the deviation is only shown to the team

  @proposed
  Scenario: A direct discussion finds that an unmet commitment is being met again
    Given a member has raised that one of the member's commitments is not being met
    When the member and the rest of the team review the commitment in a direct discussion
    And they find that it is being met
    Then the result of the review is that the commitment stands
    And the member's current TMLU stands

  @proposed
  Scenario: A commitment the direct discussion does not settle goes to renegotiation
    Given a member has raised that one of the member's commitments is not being met
    When the member and the rest of the team review the commitment in a direct discussion
    And they find that it no longer fits
    Then the result of the review is that the commitment is to be renegotiated
    And the member's current TMLU stands until a renegotiated TMLU replaces it in the team's own TMLU records

  # Steward survey, Team Management 7 (7 December 2026).
  Scenario: No renegotiation before a held review
    Given a member has raised a commitment missed by its agreed date
    And no TMLU review of it has been held between the member and the rest of the team
    When the commitment is to be renegotiated
    Then no renegotiation is started
    And the review is to be held first

  @proposed
  Scenario: A flag raised with the help of AI is not a review
    Given an AI agent has flagged a commitment that no longer fits the work
    And no review has been held between the member and the rest of the team
    When the result of the review is asked for
    Then there is no result
    And the member's current TMLU stands

  @proposed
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
