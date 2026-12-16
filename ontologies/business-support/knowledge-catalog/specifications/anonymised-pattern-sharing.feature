# id: bss:catalog/specification/anonymised-pattern-sharing
# status: accepted
# version: 1.0.0
# steward: bss:role/self-management-coach
# capability: bss:capability/anonymised-pattern-sharing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# Roles named here are roles from the graph, accepted in approval round 4a.
# Written for mgmt:journey/engagement-and-retention-review, stage 3. No scenario hands a pattern
# to the Management Team's Talent retention (no context-map row carries it) or states the test
# for adequate anonymisation: both are open questions in the capability entry. What crosses the
# wall follows the steward survey, Coaching & Advice 2, and what a pattern may hold Coaching &
# Advice 11. No separate privacy check inside Business Support: The Board, P-16 (bss3-063),
# 10 December 2026. The Canada federal test for personal information is sourced
# (bss:rag/research-note-de-identification-standards); marked "needs evidence" on US state law,
# Canadian provincial law and whether that test reaches these patterns.
Feature: Anonymised pattern sharing
  Recurring themes from coaching are distilled into anonymised patterns
  that can cross the confidentiality wall without naming people.

  Scenario: A recurring theme becomes an anonymised pattern shared between the two kinds of coaching
    Given a theme recurs across coaching and conflict coaching engagements
    When the Self-management coach distils it into an anonymised pattern
    Then the pattern names no person and holds nothing that was said
    And the pattern may be shared with the Conflict coach, and patterns from conflict coaching may come back the same way
    And engagement and case notes stay in the subdomain that holds them

  Scenario: A pattern that could point to a person is not shared
    Given the Self-management coach has distilled a pattern
    When the coach judges that the pattern could identify a person or an engagement
    Then the pattern is not shared

  @proposed
  Scenario: AI helps word only what the coach has already stripped
    Given the Self-management coach has stripped a recurring theme of what was said and of anything naming people
    When AI helps word the pattern
    Then AI works only from what the coach has already stripped
    And the judgement of re-identification risk stays with the coach

  Scenario: A review of engagement and retention learns nothing that was said in coaching
    Given the Management Team is reviewing engagement and retention
    When somebody outside coaching asks what was said in coaching, or about a person or an engagement
    Then nothing that was said is passed on
    And no outcome is passed on
    And only anonymised patterns and, on escalation to the Management Team, the list of steps already taken cross the confidentiality wall

  Scenario: A pattern reaches Organizational well-being only after a privacy check
    Given the Self-management coach has an anonymised pattern judged not to identify anyone
    When the pattern is to go to the Management Team's Organizational well-being
    Then it is handed over only once a privacy check has passed
    And a pattern without a passed privacy check is not handed over

  Scenario: A pattern is shared inside Business Support without a separate privacy check
    Given the Self-management coach has judged that an anonymised pattern identifies nobody
    And the pattern follows the rule on what a pattern may hold
    When the pattern is to be shared with Conflict coaching & advice
    Then it is shared without a separate privacy check
    And the privacy check stays only before a pattern reaches Organizational well-being

  Scenario: What a pattern may hold follows one rule for every team
    Given the coach has stripped a recurring theme into a pattern
    When the pattern is to be shared
    Then customer, personal and confidential material is withheld or redacted under Business Support's security and privacy rule
    And the pattern is also bound by the Management Team's aggregate-only policy
