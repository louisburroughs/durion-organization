# id: bss:catalog/specification/tmlu-negotiation
# status: draft
# steward: TBD
# capability: bss:capability/tmlu-negotiation
# rules: pt:catalog/policy/team-keeps-its-own-tmlu-records
# sources: ontologies/business-support/domain-models/domain-map.md (Team Management: "Responsibilities & TMLUs";
#          Decisions from review, "Who keeps TMLU records?");
#          ontologies/business-support/knowledge-graph/graph.yaml (description, mode, mode reason and relations of the capability);
#          ontologies/business-support/domain-models/journey-map.md ("Onboarding a new Business Support Team member", stages 2 to 4);
#          ontologies/technical/domain-models/journey-map.md ("Transferring a member to the Business Support Team", stage 6);
#          bss:catalog/contract/new-member-onboarding (guarantees 1 and 2);
#          bss:catalog/contract/tmlu-commitment-negotiation-support (guarantee 5)
# Not specified because undecided: facilitation of the team's own negotiation by its own TMLU facilitation; what
#          becomes of a transferred member's earlier TMLU; whether first responsibilities are allocated before the
#          negotiation for a member who arrives by transfer; how the team agrees a TMLU; what happens when no
#          negotiated commitments are reached. See Open questions in capabilities/tmlu-negotiation.md.
Feature: TMLU negotiation
  Negotiating each member's Team Member Letter of Understanding with the rest of the team.

  Scenario: A new member's first TMLU is negotiated between the member and the rest of the team
    Given a person has been handed to the Business Support Team as its new member
    And the new member has been passed on from onboarding for the first TMLU
    When the new member and the rest of the team negotiate the member's commitments
    Then the negotiated commitments are passed on to be recorded in the team's own TMLU records
    And onboarding holds no content of the TMLU

  Scenario: A member who has moved from the Technical Team negotiates a first TMLU with the Business Support Team
    Given the Business Support Team has selected a member of the Technical Team
    And the member has moved to the Business Support Team with a handover
    When the member and the rest of the team negotiate the member's commitments
    Then the negotiated commitments are passed on to be recorded in the Business Support Team's own TMLU records

  Scenario: The negotiated commitments stay in the team's own TMLU records
    Given a member and the rest of the team have negotiated the member's commitments
    When the negotiation has concluded
    Then the negotiated commitments are held in the Business Support Team's own TMLU records
    And onboarding and the planning of the team's work learn only that the negotiation has concluded

  Scenario: The member and the team negotiate without facilitation
    Given no facilitation of the negotiation has been asked for
    When the member and the rest of the team negotiate the member's commitments
    Then the negotiation needs nobody's approval and no facilitator

  Scenario: No AI agent takes part in a negotiation
    Given a member's TMLU is being negotiated
    When a commitment is proposed, negotiated or accepted
    Then it is proposed, negotiated or accepted by the member and the team's members themselves
    And no AI agent proposes, negotiates or accepts a commitment
