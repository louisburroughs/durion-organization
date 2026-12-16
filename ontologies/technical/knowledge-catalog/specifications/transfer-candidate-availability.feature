# id: tech:catalog/specification/transfer-candidate-availability
# status: accepted
# version: 1.0.0
# steward: tech:role/talent-pathway-steward
# capability: tech:capability/transfer-candidate-availability
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Talent Development; Decisions from review,
#          "Who decides a transfer?"),
#          ontologies/technical/domain-models/journey-map.md (Transferring a member to a Product Team;
#          Answering a team's request for Technical Team candidates),
#          ontologies/management/domain-models/journey-map.md (Authorizing and establishing a new venture, stage 5),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 3),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 10),
#          open-register-2/confirm-apply/BOARD-ANSWERS.md (C-29) and ROUND-3-OUTCOME.md (Q-126),
#          open-register-3/FINAL-SET.md (R-54, P-80, tech3-038)
# rules: tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
# Not covered, because undecided: whether a member may decline to be put forward;
# what a profile holds and who may see it; when a listing ends other than on a lapsed finding; the
# Business Support side of the link; a retired product's team. Cover and redeployment stop on an undecided code.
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

  @proposed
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
    When 12 months have passed since the finding
    Then the member is no longer available for selection
    And the member is listed again only after a new readiness review finds the member ready

  Scenario: A team that asks learns that no ready member matches its need
    Given a Product Team has asked which Technical Team members are available for a need it has
    When no member available for selection matches the need
    Then the Product Team knows that none is ready
    And no member who has not been found ready is put forward in place of one

  Scenario: The members available are shown when a new team is formed in Product portfolio management
    Given a new Product Team's first members are being formed in Product portfolio management, or a team that has lost most of its people is being rebuilt there
    When the Chief technology officer asks which Technical Team members are available
    Then the Chief technology officer, with the Portfolio steward, is shown the same view a selecting team is given, only ready members whose profile the member confirmed
    And a member moves only if the member is selected in Product portfolio management and the member agrees

  Scenario: The view to Product portfolio management does not replace a running team's selection
    Given a Product Team is running and selects its own members
    When members available are shown to Product portfolio management
    Then the running Product Team's own selection of members from the Technical Team is not replaced
    And that selection stays in Membership & hiring

  Scenario: The view is not given for cover or redeployment while that use is undecided
    Given the members available are asked for in Product portfolio management to cover a product or to redeploy people in a collective separation
    When the request is received
    Then no member is shown for that purpose
    And the open question is raised as tech.undecided.availability-for-cover-or-redeployment-not-defined
