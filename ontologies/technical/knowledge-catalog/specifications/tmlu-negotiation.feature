# id: tech:catalog/specification/tmlu-negotiation
# status: accepted
# version: 1.0.0
# steward: tech:role/tmlu-steward
# capability: tech:capability/tmlu-negotiation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# rules: pt:catalog/policy/team-keeps-its-own-tmlu-records
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs),
#          ontologies/technical/knowledge-graph/graph.yaml (mode, mode reason and relations of the capability),
#          ontologies/technical/domain-models/journey-map.md (new-hire-onboarding-and-assessment stage 7;
#          first-tmlu-agreement stages 1 to 4), ontologies/business-support/domain-models/domain-map.md
#          (TMLU facilitation), ontologies/technical/domain-models/decisions-steward-survey.md
#          (Team Management 1, 3, 9 and 10; Talent Development 7, 9 and other 12),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 20),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-017),
#          ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3), CONFIRMATIONS-3.md (K-03, K-05)
# See Open questions in capabilities/tmlu-negotiation.md.
Feature: TMLU negotiation
  Negotiating each member's Team Member Letter of Understanding with the team.

  Scenario: A new member's first TMLU is negotiated between the member and the team
    Given a person has joined the Technical Team as a member
    And the member's first responsibilities have been allocated
    When the member and the team negotiate the member's commitments
    Then the negotiated commitments are ready for the agreement of the member and the affected colleagues
    And nothing stands as the member's TMLU until they have agreed it and it is recorded

  Scenario: A TMLU needs the agreement of those affected, not the whole team's consensus
    Given a member's commitments have been negotiated
    When the member and the affected colleagues agree them
    Then the TMLU is agreed without a consensus decision of the whole team
    And a dispute over it goes to the team's consensus in Consensus decisions & escalation

  Scenario: A first TMLU is negotiated before the TMLU procedures are in force
    Given no TMLU procedures are in force
    When a new member's first TMLU is negotiated and agreed, with Business Support's TMLU facilitation if the team asks
    Then the TMLU stands once recorded
    And Governance takes no part in it
    And it is reviewed against the procedures at its next review

  Scenario: Facilitation is given on request and the record stays with the team
    Given the Technical Team has asked the TMLU facilitator to facilitate a negotiation
    When the member and the team negotiate the member's commitments
    Then the TMLU facilitator supports the conversation
    And the negotiated commitments are held in the Technical Team's own TMLU records
    And Business Support holds no TMLU record

  @proposed
  Scenario: No AI agent takes part in a negotiation
    Given a member's TMLU is being negotiated
    When a commitment is proposed, negotiated or accepted
    Then it is proposed, negotiated or accepted by the member and the team's members themselves
    And no AI agent proposes, negotiates or accepts a commitment

  Scenario: The development plan is an input to the first TMLU
    Given a new member's first responsibilities have been allocated
    And a mentor has been matched and the member's development plan is agreed
    When the member and the affected colleagues negotiate the first commitments
    Then they weigh the plan's goals, which limit the first commitments
    And the mentor may advise
    And the mentor agrees nothing on the team's behalf

  Scenario: No first TMLU is negotiated before the plan and the mentor match
    Given a new member has no agreed development plan or no matched mentor
    When the first TMLU is to be negotiated
    Then no negotiation is opened

  Scenario: A renegotiation after a held review needs the agreement of those affected
    Given a TMLU review of a member has been held and has found that a revision is needed
    When the member and the affected colleagues renegotiate the member's commitments and agree them
    Then the revised TMLU is recorded in TMLU record keeping without a consensus decision of the whole team
    And whole-team consensus is needed only for a dispute

  Scenario: A dispute the team cannot settle follows the Technical route
    Given the member and the team do not reach negotiated commitments
    And the team's consensus does not settle the dispute
    When the dispute is taken further
    Then it goes to Business Support's consensus facilitation, then to the Management Team for a decision
    And the Management Team's decision binds the team only on a decision that belongs to it, and cannot stand in for the member's own agreement: the TMLU is not agreed until the member agrees (The Board, K-05)
    And the team sends nothing to the board of directors itself
    And no negotiated commitments stand as the member's TMLU meanwhile; a current TMLU stands

  Scenario: A placed person is not negotiated with before the team admits the person
    Given the role holder has decided a person's placement in the Technical Team
    And the Technical Team has not admitted the person by consensus
    When a first TMLU is to be negotiated with the person
    Then no negotiation is opened
