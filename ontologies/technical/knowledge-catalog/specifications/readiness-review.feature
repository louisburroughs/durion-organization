# id: tech:catalog/specification/readiness-review
# status: accepted
# version: 1.0.0
# steward: tech:role/capability-assessor
# capability: tech:capability/readiness-review
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Talent Development; Decisions from review,
#          "Who decides a transfer?"),
#          ontologies/technical/domain-models/context-map.md (Mentoring & skill growth to Advancement &
#          transfer pathways, "readiness"),
#          ontologies/technical/domain-models/journey-map.md (Transferring a member to a Product Team;
#          Growing a member's skills through mentoring and experiments),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 1, 3 and 5),
#          open-register-3/FINAL-SET.md (P-80: a finding lapses after 12 months; tech3-045),
#          open-register-4/FINAL-SET.md (tech4-072: who may ask for a review and when)
# rules: tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
# Not covered, because undecided: what the published criteria are and whether transfer has criteria of its
# own; the member's part in the review itself; a finding the member disputes; how a finding for an
# advancement reaches the team's consensus.
# See Open questions in capabilities/readiness-review.md.
Feature: Readiness review

  Background:
    Given advancement and transfer criteria have been published

  Scenario: A member is found ready to transfer
    Given the Mentor has given evidence of the member's growth through mentoring
    And the evidence has been set against the published criteria
    When the Capability assessor judges that the member meets the criteria
    Then the member is a ready member
    And the readiness finding can be used to make the member available for selection

  Scenario: A member who does not meet the criteria is not found ready
    Given the Mentor has given evidence of the member's growth through mentoring
    When the Capability assessor judges that the member does not meet the criteria
    Then the member is not a ready member
    And the member is not made available for selection on this finding

  @proposed
  Scenario: Assembled evidence is not a finding until the Capability assessor has judged it
    Given evidence of a member's growth has been assembled against the published criteria
    When the Capability assessor has made no judgement
    Then there is no readiness finding for the member
    And the member is not a ready member

  Scenario: Being found ready decides no transfer
    Given the Capability assessor has found a member ready to transfer
    When no Product Team and not the Business Support Team has selected the member
    Then the member remains a member of the Technical Team
    And no transfer is decided by the finding

  Scenario: A finding of ready lapses after the set period
    Given the Capability assessor found a member ready
    And 12 months have passed since the finding
    When the member's readiness is asked for
    Then the member is not a ready member on that finding
    And a new readiness review is needed before the member is made available for selection again

  Scenario: Being found ready to advance decides no advancement
    Given the Capability assessor has found a member ready to advance
    When the member's advancement is to be decided
    Then the Technical Team decides it by consensus
    And the finding alone advances nobody

  Scenario: A readiness finding stays in the Technical Team
    Given the Capability assessor has made a readiness finding for a member
    When the Technical Team reports to the Management Team
    Then the finding is kept in the Technical Team's own record
    And the finding is not sent to the Management Team

  Scenario Outline: A review asked by someone not entitled to ask is declined
    Given a member has a development plan and the Mentor has given evidence of the member's growth
    When <asker> asks for a readiness review of the member
    Then no review is started and no finding is given
    And the request is declined as one from an asker who is not entitled

    Examples:
      | asker                                                        |
      | a person outside the Technical Team                          |
      | the Mentor, without the member's agreement                   |
      | the Talent pathway steward, without the member's agreement   |

  Scenario Outline: An entitled asker may ask for a review
    Given a member has a development plan and the Mentor has given evidence of the member's growth
    When <asker> asks for a readiness review of the member
    Then the review may go ahead

    Examples:
      | asker                                                                                       |
      | the member                                                                                  |
      | the Mentor, with the member's agreement                                                     |
      | the Talent pathway steward, with the member's agreement, to renew a ready finding before it lapses |

  Scenario: A member may ask again after a finding of not ready without waiting
    Given the Capability assessor found a member not ready
    When the member asks for a new review and states what has changed
    Then the new review may go ahead with no waiting period
