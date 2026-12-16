# id: pt:catalog/specification/team-rebuild-cooperation
# status: accepted
# version: 1.0.0
# steward: pt:role/membership-coordinator
# capability: pt:capability/team-rebuild-cooperation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/policy/team-selects-its-own-members, pt:catalog/policy/team-keeps-its-own-tmlu-records
# sources: ontologies/product-team/domain-models/domain-map.md (Decisions from review: "Who forms the first members of a
#          new Product Team, or rebuilds a team that has lost most of its people?" Product portfolio management);
#          ontologies/product-team/domain-models/journey-map.md ("Forming or rebuilding a team's membership");
#          ontologies/management/domain-models/journey-map.md ("Rebuilding a Product Team")
# Decided 7 December 2026 (ontologies/product-team/domain-models/decisions-steward-survey.md, Management 5): in a
#          rebuild the remaining members are consulted and may object with reasons; Product portfolio management answers
#          each objection on record and decides.
# Not specified because undecided: the point at which membership decisions pass back to the team; who holds the team's side when a new team has no members or most have
#          left; who makes hiring decisions before a new team has enough members to reach consensus; whether the team
#          hires for itself while a formation or a rebuild is under way; what "lost most of its people" means.
Feature: Team rebuild cooperation
  Cooperating with the Management Team when the team's first members are formed, or a team that has lost most of its
  people is rebuilt, from its Product portfolio management, and taking membership back into the team's own hands afterwards.

  Scenario: The members of a team being rebuilt are chosen in Product portfolio management
    Given a Product Team that has lost most of its people
    And Product portfolio management is rebuilding the team
    When the Portfolio steward chooses new members for the team
    Then the choice of those members is made in Product portfolio management
    And the Membership coordinator has given the Portfolio steward what the team knows of its remaining membership
    And the Continuity steward has given the product's continuity needs during the rebuild

  # Steward survey, Management 5 (7 December 2026).
  Scenario: The remaining members are consulted and may object with reasons
    Given a Product Team that has lost most of its people
    And Product portfolio management is rebuilding the team
    When the Portfolio steward consults the remaining members on a person to join
    And a remaining member objects with reasons
    Then the objection and its reasons are passed to Product portfolio management
    And the Portfolio steward answers the objection on record
    And who joins is decided in Product portfolio management

  Scenario: The first members of a new team are formed in Product portfolio management
    Given a new Product Team whose first members are being formed
    When the Portfolio steward forms the first members
    Then the first members are chosen in Product portfolio management
    And Team rebuild cooperation chooses no member

  Scenario: Formed members negotiate their commitments with the team
    Given Product portfolio management has formed or rebuilt the team's membership
    And a formed member has joined the team
    When the Membership coordinator passes the new member on
    Then the new member is brought into the team through New member onboarding
    And the new member's TMLU is negotiated in Responsibilities & TMLUs
    And the TMLU is kept in the team's own TMLU records

  Scenario: After membership has returned to the team, the team chooses its own members
    Given Product portfolio management has returned membership decisions to the team
    When the team next needs a member
    Then the team selects the member itself, by consensus
    And the member is not chosen in Product portfolio management
