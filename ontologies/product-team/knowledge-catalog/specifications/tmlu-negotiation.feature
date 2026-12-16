# id: pt:catalog/specification/tmlu-negotiation
# status: accepted
# version: 1.0.0
# steward: pt:role/tmlu-steward
# capability: pt:capability/tmlu-negotiation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# rules: pt:catalog/policy/team-keeps-its-own-tmlu-records, pt:catalog/policy/bonus-structure-within-corporate-rules
# sources: ontologies/product-team/knowledge-graph/graph.yaml (pt:capability/tmlu-negotiation);
#          ontologies/product-team/domain-models/context-map.md (link "new members"; Business Support row
#          "TMLU negotiation & reviews"; link "bonus structure");
#          ontologies/management/domain-models/journey-map.md ("Rebuilding a Product Team", stage 5);
#          ontologies/product-team/domain-models/journey-map.md ("Forming or rebuilding a team's membership", stage 3);
#          pt:catalog/contract/team-rebuild-cooperation (guarantee 3); pt:catalog/contract/new-member-onboarding (guarantee 2)
# Decided 7 December 2026 (ontologies/product-team/domain-models/decisions-steward-survey.md, Management 8): a TMLU
#          is negotiated by the member and the team, agreed by team consensus with the member as a decider, and
#          recorded only after; revisions follow the same route; a member's disagreement follows the consensus-failure
#          route.
# Not specified because undecided: who "the team" is when most or all members of a rebuilt team are new; what the
#          TMLU procedures require; whether Responsibility allocation must come first; what AI may
#          draft. See Open questions in capabilities/tmlu-negotiation.md.
Feature: TMLU negotiation
  Negotiating each member's TMLU with the team, including new members' first commitments.

  Scenario: A new member negotiates their first commitments with the team
    Given a new member has joined the team
    And the new member has been passed on to negotiate their first commitments
    When the TMLU steward opens the new member's TMLU negotiation
    Then the new member's first commitments are negotiated between the new member and the team
    And no commitment of the new member is set by anyone outside that negotiation

  Scenario: The members of a rebuilt team negotiate their commitments in the team
    Given Product portfolio management has rebuilt the team's membership
    And a formed member has joined the team
    When the formed member's TMLU negotiation is opened
    Then the formed member's commitments are negotiated in Responsibilities & TMLUs
    And Team rebuild cooperation sets no commitment of the formed member

  Scenario: The team asks Business Support to facilitate a negotiation
    Given a member's TMLU negotiation is open
    When the team asks the TMLU facilitator to facilitate the negotiation
    Then the TMLU facilitator supports the negotiation between the member and the team
    And the member's commitments are still negotiated by the member and the team
    And the TMLU facilitator holds no TMLU record

  Scenario: The content of a negotiated TMLU stays in the team
    Given a member and the team have negotiated the member's commitments
    When the negotiated commitments are passed on to be kept
    Then they are kept only in the team's own TMLU records
    And no other team and no other capability's records hold their content

  Scenario: The negotiation draws on the team's bonus structure without changing it
    Given the team has a bonus structure agreed by consensus
    When a member's TMLU is negotiated
    Then the negotiation may draw on the agreed bonus structure
    And the bonus structure is not changed by the negotiation

  # Steward survey, Management 8 (7 December 2026).
  Scenario: A negotiated TMLU is agreed by the team's consensus and by the member as a party
    Given a member and the team have negotiated the member's commitments, as a first TMLU or as a revision
    When the negotiated TMLU is put to the team
    Then it becomes the member's TMLU only when the team reaches consensus on it and the member agrees to it as a party
    And the member does not count when the team consents on its side
    And it is recorded only after that agreement

  # Steward survey, Management 8 (7 December 2026).
  Scenario: A member who disagrees with a TMLU follows the consensus-failure route
    Given a member's negotiated TMLU, first or revised, has been put to the team
    When the member does not agree to it
    Then no TMLU is agreed or recorded
    And the matter follows the consensus-failure route, first to Business Support's consensus facilitation, then by escalation
