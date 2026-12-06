# id: bss:catalog/specification/quarterly-tmlu-review-facilitation
# status: draft
# steward: TBD
# capability: bss:capability/quarterly-tmlu-review-facilitation
# Roles named here are candidate roles from the graph; none is agreed.
# Written for bss:journey/quarterly-tmlu-review, stages 1 and 2, and settled for a Product Team.
# No scenario covers the review interval, reminders on a date TMLU facilitation works out
# itself, what AI may be given, requests from the Technical, Management or Business Support
# Teams, or what a facilitator may note: all are open questions in the capability entry.
Feature: Quarterly TMLU review facilitation
  A team that asks is supported through the review of a member's TMLU.
  The review, its result and its record stay with the member and the team.

  Background:
    Given the TMLU procedures have reached TMLU facilitation from Governance

  Scenario: A team that asks is supported through a member's TMLU review
    Given a Product Team's TMLU steward has asked for support with the review of a member's TMLU
    When the TMLU facilitator supports the review conversation between the member and the team
    Then the member and the team reach their own result: the TMLU confirmed, or a revision needed
    And neither the TMLU facilitator nor AI decides the result or whether a commitment still fits

  Scenario: The review and its record stay in the team
    Given the TMLU facilitator has supported a member's TMLU review
    When the review has been held
    Then the TMLU and the result of the review are kept in the team's own TMLU records
    And Business Support holds no TMLU record and no record of the review

  Scenario: What is said in a supported review stays behind the confidentiality wall
    Given the TMLU facilitator has supported a member's TMLU review
    When another team, the Management Team or a coach asks what was said in the review
    Then nothing that was said is passed on
    And on escalation only the list of steps already taken crosses the confidentiality wall

  Scenario: A team reviews a TMLU without asking for support
    Given a member's TMLU review is due
    And the team has not asked for support
    When the team holds the review
    Then nothing waits for TMLU facilitation
    And no approval from Business Support is needed

  Scenario: A self-management need found in a review is not handed to a coach
    Given a supported review shows that the member or the team has a self-management need
    When coaching might help
    Then coaching starts only if the member or the team asks Team & individual coaching for it
    And TMLU facilitation passes nothing of the review to the coach
