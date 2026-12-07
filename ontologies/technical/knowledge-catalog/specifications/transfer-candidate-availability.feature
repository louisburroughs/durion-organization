# id: tech:catalog/specification/transfer-candidate-availability
# status: draft
# steward: TBD
# capability: tech:capability/transfer-candidate-availability
# sources: ontologies/technical/domain-models/domain-map.md (Talent Development; Decisions from review,
#          "Who decides a transfer?"),
#          ontologies/technical/domain-models/journey-map.md (Transferring a member to a Product Team;
#          Answering a team's request for Technical Team candidates),
#          ontologies/management/domain-models/journey-map.md (Authorizing and establishing a new venture, stage 5),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 3)
# rules: tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
# Not covered, because undecided: who selects for a new Product Team that does not exist yet, and what
# the roles forming its first members may be shown; whether a member may decline to be put forward;
# what a profile holds and who may see it; when a listing ends other than on a lapsed finding; the
# Business Support side of the link; use for cover, redeployment or a retired product's team.
# See Open questions in capabilities/transfer-candidate-availability.md.
Feature: Transfer candidate availability

  Scenario: A ready member is made available for selection
    Given a readiness review has found a member ready to transfer
    And a profile of the member has been prepared from the readiness evidence
    And the member has confirmed the profile
    When the Talent pathway steward approves the listing
    Then the member is available for selection by a Product Team or the Business Support Team
    And the Membership coordinator of a Product Team can see the member among the members available for selection

  Scenario: No member is listed whom no readiness review has found ready
    Given no readiness review has found a member ready to transfer
    When the member is put forward for listing
    Then the member is not made available for selection
    And the member's readiness is left to the readiness review

  Scenario: No profile is listed before the member and the Talent pathway steward have confirmed it
    Given a readiness review has found a member ready to transfer
    And a profile of the member has been prepared from the readiness evidence
    When the member or the Talent pathway steward has not confirmed the profile
    Then the member is not available for selection
    And no receiving team can see the profile

  Scenario: Being available moves nobody
    Given a member is available for selection
    When no Product Team and not the Business Support Team has selected the member
    Then the member remains a member of the Technical Team
    And no transfer is decided by the member being available

  Scenario: A listing ends when its readiness finding lapses
    Given a member is available for selection on a readiness finding
    When the set period for the finding has passed
    Then the member is no longer available for selection
    And the member is listed again only after a new readiness review finds the member ready

  Scenario: A team that asks learns that no ready member matches its need
    Given a Product Team has asked which Technical Team members are available for a need it has
    When no member available for selection matches the need
    Then the Product Team knows that none is ready
    And no member who has not been found ready is put forward in place of one
