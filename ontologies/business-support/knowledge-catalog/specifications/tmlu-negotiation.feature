# id: bss:catalog/specification/tmlu-negotiation
# status: accepted
# version: 1.0.0
# steward: bss:role/bss-tmlu-record-keeper
# capability: bss:capability/tmlu-negotiation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# rules: pt:catalog/policy/team-keeps-its-own-tmlu-records, bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Responsibilities & TMLUs";
#          Decisions from review, "Who keeps TMLU records?");
#          ontologies/business-support/knowledge-graph/graph.yaml (description, mode, mode reason and relations of the capability);
#          ontologies/business-support/domain-models/journey-map.md ("Onboarding a new Business Support Team member", stages 2 to 5, stages 2 to 4 before open register 2, bss2-001);
#          ontologies/technical/domain-models/journey-map.md ("Transferring a member to the Business Support Team", stage 6);
#          bss:catalog/contract/new-member-onboarding (guarantees 1 and 2);
#          bss:catalog/contract/tmlu-commitment-negotiation-support (guarantee 5);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 5, 6, 7 and 16);
#          ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-05)
# Decided 7 December 2026 (steward survey): a first TMLU, of a new or transferred member, is negotiated after the first
#          responsibilities are allocated by consensus, and is agreed by the team's consensus before it is recorded
#          (Team Management 5); a transferred member's first TMLU that cannot be agreed leaves the transfer standing, goes
#          to facilitation by a Coaching & Advice member who steps outside the debate, then to Governance, and returns to the
#          team, the transfer being reported with the TMLU marked pending (Team Management 6); a missed commitment is
#          renegotiated only after a held TMLU review (Team Management 7); Business Support may facilitate its own
#          team's negotiation by a member not party to the matter (Team Management 16).
# Decided 9 December 2026 (open register, FINAL-SET.md, bss-118): a renegotiation after a held TMLU review needs the
#          consensus of the member and the team, as the first TMLU does, and is recorded in Responsibilities & TMLUs;
#          if they cannot agree, the route is the Team Management 6 route.
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-118)
# Settled, no scenario yet (open register 2, CONFIRMATIONS point 16; contract guarantee 12): a new hire's first TMLU
#          that cannot be agreed is not recorded and follows the same route (facilitation, then the Management Team for a
#          decision; E-0 to E-3).
# Decided 10 December 2026 (The Board, E-0 to E-3; open-register-3/REVISIT.md): after facilitation, a matter the team
#          cannot agree goes to the Management Team for a decision, which binds the team (input only on a hiring
#          decision; K-03); it no longer returns from Governance for the team to agree itself. This replaces the step
#          "then to Governance, which returns the matter to the team" above. The Management Team's decision cannot stand
#          in for the member's own agreement: the TMLU is not agreed until the member agrees (The Board, K-05).
# Not specified because undecided: what becomes of a transferred member's earlier TMLU.
#          See Open questions in capabilities/tmlu-negotiation.md.
Feature: TMLU negotiation
  Negotiating each member's Team Member Letter of Understanding with the rest of the team.

  Scenario: A new member's first TMLU is negotiated between the member and the rest of the team
    Given a person has been handed to the Business Support Team as its new member
    And the new member has been passed on from onboarding for the first TMLU
    And the team has allocated the new member's first responsibilities by consensus
    When the new member and the rest of the team negotiate the member's commitments
    And the team agrees the negotiated commitments by consensus
    Then the agreed commitments are passed on to be recorded in the team's own TMLU records
    And onboarding holds no content of the TMLU

  Scenario: A member who has moved from the Technical Team negotiates a first TMLU with the Business Support Team
    Given the Business Support Team has selected a member of the Technical Team
    And the member has moved to the Business Support Team with a handover
    And the team has allocated the member's first responsibilities by consensus
    When the member and the rest of the team negotiate the member's commitments
    And the team agrees the negotiated commitments by consensus
    Then the agreed commitments are passed on to be recorded in the Business Support Team's own TMLU records

  # Steward survey, Team Management 5 (7 December 2026).
  Scenario: A first TMLU is not recorded without the team's consensus
    Given a new or transferred member and the rest of the team have negotiated the member's first commitments
    When the Business Support Team has not agreed them by consensus
    Then nothing is passed on to be recorded as the member's first TMLU

  # Steward survey, Team Management 6 (7 December 2026).
  Scenario: A transferred member's first TMLU that cannot be agreed leaves the transfer standing
    Given a member has moved to the Business Support Team from the Technical Team
    When the member and the team cannot agree the member's first TMLU
    Then the transfer stands
    And the transfer is reported with the member's first TMLU marked pending
    And the first TMLU goes to facilitation by a Coaching & Advice member who steps outside the debate
    And if it is still not agreed, the Business Support consensus steward sends it to the Management Team for a decision
    And the Management Team's decision does not stand in for the member's own agreement
    And the first TMLU is recorded only once the member and the team agree it by consensus

  # Steward survey, Team Management 7 (7 December 2026).
  Scenario: A missed commitment is renegotiated only after a held review
    Given a commitment in a member's TMLU was missed by its agreed date
    When the commitment is to be renegotiated
    Then the renegotiation starts only once a TMLU review of the commitment has been held
    And no renegotiation is opened on a raised commitment alone

  # Open register, bss-118 (9 December 2026).
  Scenario: A renegotiation needs the consensus of the member and the team
    Given a commitment was reviewed in a held TMLU review and is to be renegotiated
    When the member and the rest of the team have negotiated the renegotiated commitments
    And the member and the team agree them by consensus
    Then the renegotiated commitments are passed on to be recorded in Responsibilities & TMLUs

  # Open register, bss-118 (9 December 2026), as changed by The Board, E-0 to E-3 (10 December 2026).
  Scenario: A renegotiation that cannot be agreed follows the escalation path
    Given a renegotiation after a held TMLU review has been negotiated
    When the member and the team cannot agree it by consensus
    Then nothing is passed on to be recorded as the renegotiated TMLU
    And the member's current TMLU stands
    And the matter goes to facilitation by a Coaching & Advice member who steps outside the debate
    And if it is still not agreed, the Business Support consensus steward sends it to the Management Team for a decision
    And the Management Team's decision does not stand in for the member's own agreement
    And the renegotiated TMLU is recorded only once the member and the team agree it by consensus

  Scenario: The negotiated commitments stay in the team's own TMLU records
    Given a member and the rest of the team have negotiated the member's commitments
    When the negotiation has concluded
    Then the negotiated commitments are held in the Business Support Team's own TMLU records
    And onboarding and the planning of the team's work learn only that the negotiation has concluded

  Scenario: The member and the team negotiate without facilitation
    Given no facilitation of the negotiation has been asked for
    When the member and the rest of the team negotiate the member's commitments
    Then the negotiation needs nobody's approval and no facilitator

  # Steward survey, Team Management 16 (7 December 2026).
  Scenario: The team's own negotiation may be facilitated by a member not party to it
    Given the Business Support Team asks for facilitation of a negotiation inside the team
    When TMLU facilitation is given
    Then it is given by a Coaching & Advice member who is not party to the negotiation
    And the facilitator holds no TMLU record and decides no commitment

  @proposed
  Scenario: No AI agent takes part in a negotiation
    Given a member's TMLU is being negotiated
    When a commitment is proposed, negotiated or accepted
    Then it is proposed, negotiated or accepted by the member and the team's members themselves
    And no AI agent proposes, negotiates or accepts a commitment
