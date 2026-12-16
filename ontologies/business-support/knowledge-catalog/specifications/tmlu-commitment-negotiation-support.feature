# id: bss:catalog/specification/tmlu-commitment-negotiation-support
# status: accepted
# version: 1.0.0
# steward: bss:role/tmlu-facilitator
# capability: bss:capability/tmlu-commitment-negotiation-support
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# Roles named here are roles from the graph, accepted in approval round 4a.
# Written for mgmt:journey/product-team-rebuild, stage 5. A negotiation without agreement
# follows the steward survey, Coaching & Advice 1 and 12, and the Business Support Team's own
# case Coaching & Advice 6. Who must agree follows ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 20),
# except a Business Support Team member's renegotiation after a held review, which follows the first
# open register's FINAL-SET bss-118 (both rules stand: Board answer 8, open register 2, tech2-017).
# A request from the Technical or Management Teams is served as a Product Team's, on the row drawn
# under decisions row bss-065 (open register 2, bss2-008).
# What follows facilitation or mediation is The Board's escalation path of 10 December 2026
# (E-0 to E-3, open-register-3/REVISIT.md): the Management Team decides, superseding "Governance".
Feature: TMLU commitment negotiation support
  The negotiation of TMLU commitments between a member and the team is facilitated
  at the team's request. The team keeps the record.

  Scenario: A rebuilt team's member and the team agree commitments with a facilitator
    Given a Product Team that has been rebuilt has asked for facilitation of a TMLU negotiation
    And the negotiation is between one of its members and the team
    When the TMLU facilitator facilitates the negotiation
    And the member and the team agree the member's commitments
    Then the commitments are those the member and the team agreed
    And the team keeps the record in its own TMLU records

  Scenario: TMLU facilitation learns only that a facilitated first TMLU was recorded
    Given a member's first TMLU was negotiated with facilitation
    When the team records the agreed TMLU in its own TMLU records
    Then TMLU facilitation receives a fact-only event that it was recorded
    And nothing of the TMLU's content reaches TMLU facilitation

  Scenario: Business Support holds no TMLU record
    Given a facilitated TMLU negotiation has ended
    When the team records what was agreed
    Then the record is in the team's own TMLU records
    And Business Support holds no TMLU record
    And what was said in the negotiation stays behind the confidentiality wall

  Scenario: The facilitator supports the process and decides no commitment
    Given the TMLU facilitator is facilitating a TMLU negotiation
    When the facilitator, with the help of AI, offers wording options for a commitment
    Then the member and the team choose the wording, or none of it
    And neither the facilitator nor AI sets, agrees or decides a commitment

  Scenario: A negotiation without agreement of those affected records nothing and goes to consensus facilitation
    Given a facilitated TMLU negotiation is under way
    And it is not a Business Support Team member's renegotiation after a held TMLU review
    When the member and the colleagues the TMLU affects do not reach agreement
    Then nothing is recorded, since a TMLU is recorded only after agreement of those affected
    And whole-team consensus applies only to a dispute
    And the matter goes to consensus facilitation, then to the Management Team for a decision, which does not set the member's TMLU
    And neither the facilitator nor AI decides the commitments

  Scenario: A Business Support Team member's renegotiation after a held review needs the consensus of the member and the team
    Given a TMLU review of a Business Support Team member has been held
    And a renegotiation of the member's commitments is facilitated
    When the member and the team do not reach consensus
    Then nothing is recorded in Responsibilities & TMLUs
    And the matter goes to facilitation by a Coaching & Advice member who steps outside the debate, then to the Management Team for a decision, which does not set the member's TMLU
    And neither the facilitator nor AI decides the commitments

  Scenario: The Business Support Team's own negotiation is facilitated
    Given the Business Support Team has asked for facilitation of one of its members' TMLU negotiations
    When the negotiation is facilitated
    Then it is facilitated by a Coaching & Advice member who is not party to the matter, or by an outside coach the team buys within its limits
    And the team keeps the record in its own TMLU records

  Scenario: A team negotiates a TMLU without asking for facilitation
    Given a Product Team has not asked for facilitation
    When a member and the team negotiate the member's TMLU
    Then the negotiation takes place in the team
    And no approval from Business Support is needed for the TMLU
