# id: mgmt:catalog/specification/member-tmlu-agreement
# status: draft
# steward: TBD
# capability: mgmt:capability/member-tmlu-agreement
# sources: ontologies/management/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs;
#          Decisions from review, "Who owns the TMLU procedures?"; Responsibilities confirmed in review;
#          open question 2), ontologies/management/knowledge-graph/graph.yaml (mode and mode reason, candidates)
# rules: mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance, pt:catalog/policy/team-keeps-its-own-tmlu-records
# Conditional: every scenario but the first holds only if the proposal that Management Team members have
# TMLUs is ratified. It is not ratified.
# Not covered, because undecided: how the team keeps its TMLU records; facilitation by Business Support;
# what the TMLU procedures require; whether the team agrees a TMLU by consensus; what happens when no
# agreement is reached; how often a TMLU is reviewed. See Open questions in capabilities/member-tmlu-agreement.md.
Feature: Member TMLU agreement

  Scenario: No TMLU is agreed as established practice while the proposal is not ratified
    Given the proposal that Management Team members have TMLUs has not been ratified
    When a TMLU is asked for a Management Team member
    Then no TMLU is agreed for the member as established practice
    And the open question of ratification is raised

  Scenario: A member's TMLU is agreed between the member and the team
    Given the proposal that Management Team members have TMLUs has been ratified
    And the person is a member of the Management Team
    When the member and the rest of the team negotiate the member's commitments
    Then the member has an agreed TMLU
    And the TMLU follows the same TMLU framework as every other team's

  Scenario: The agreed TMLU stays with the team
    Given the proposal that Management Team members have TMLUs has been ratified
    And a Management Team member has an agreed TMLU
    When somebody outside the team's own TMLU records asks what the TMLU says
    Then the content of the TMLU is not given
    And the original is held in Governance only for a case that leads to termination

  Scenario: An AI agent drafts and flags, and commits nobody
    Given the proposal that Management Team members have TMLUs has been ratified
    And a draft of a member's commitments has been prepared with the help of AI
    When the draft is put to the member and the rest of the team
    Then the draft binds nobody
    And only what the member and the team themselves agree becomes the member's TMLU
