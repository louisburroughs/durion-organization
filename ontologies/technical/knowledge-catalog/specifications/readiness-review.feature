# id: tech:catalog/specification/readiness-review
# status: draft
# steward: TBD
# capability: tech:capability/readiness-review
# sources: ontologies/technical/domain-models/domain-map.md (Talent Development; Decisions from review,
#          "Who decides a transfer?"),
#          ontologies/technical/domain-models/context-map.md (Mentoring & skill growth to Advancement &
#          transfer pathways, "readiness"),
#          ontologies/technical/domain-models/journey-map.md (Transferring a member to a Product Team;
#          Growing a member's skills through mentoring and experiments)
# rules: tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
# Not covered, because undecided: what the published criteria are and whether transfer has criteria of its
# own; who besides the Capability assessor takes part in the judgement; who may ask for a review and when;
# a finding the member disputes; how long a finding stands; readiness to advance (who decides an
# advancement is not recorded).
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
