# id: tech:catalog/specification/tmlu-negotiation
# status: draft
# steward: TBD
# capability: tech:capability/tmlu-negotiation
# rules: pt:catalog/policy/team-keeps-its-own-tmlu-records
# sources: ontologies/technical/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs),
#          ontologies/technical/knowledge-graph/graph.yaml (mode, mode reason and relations of the capability),
#          ontologies/technical/domain-models/journey-map.md (new-hire-onboarding-and-assessment stage 7;
#          first-tmlu-agreement stages 1 to 4), ontologies/business-support/domain-models/domain-map.md
#          (TMLU facilitation)
# Not specified because undecided: whether a placed new hire is a member on placement alone; how the
# development plan and the first TMLU relate; with whom the member negotiates beyond "the team"; what
# happens when the member and the team do not reach negotiated commitments.
# See Open questions in capabilities/tmlu-negotiation.md.
Feature: TMLU negotiation
  Negotiating each member's Team Member Letter of Understanding with the team.

  Scenario: A new member's first TMLU is negotiated between the member and the team
    Given a person has joined the Technical Team as a member
    And the member's first responsibilities have been allocated
    When the member and the team negotiate the member's commitments
    Then the negotiated commitments are ready for the team's agreement
    And nothing stands as the member's TMLU until the team has agreed it and it is recorded

  Scenario: Facilitation is given on request and the record stays with the team
    Given the Technical Team has asked the TMLU facilitator to facilitate a negotiation
    When the member and the team negotiate the member's commitments
    Then the TMLU facilitator supports the conversation
    And the negotiated commitments are held in the Technical Team's own TMLU records
    And Business Support holds no TMLU record

  Scenario: No AI agent takes part in a negotiation
    Given a member's TMLU is being negotiated
    When a commitment is proposed, negotiated or accepted
    Then it is proposed, negotiated or accepted by the member and the team's members themselves
    And no AI agent proposes, negotiates or accepts a commitment
