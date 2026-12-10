# id: mgmt:catalog/specification/member-tmlu-agreement
# status: draft
# steward: TBD
# capability: mgmt:capability/member-tmlu-agreement
# sources: ontologies/management/domain-models/domain-map.md (Team Management, Responsibilities & TMLUs;
#          Decisions from review, "Who owns the TMLU procedures?"; Responsibilities confirmed in review;
#          open question 2), ontologies/management/knowledge-graph/graph.yaml (mode and mode reason, candidates),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 13),
#          ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-001)
# rules: mgmt:catalog/policy/tmlu-procedures-and-originals-sit-in-governance, pt:catalog/policy/team-keeps-its-own-tmlu-records
# Management Team members have TMLUs, agreed by consensus (Coaching & Advice 13). The scenario on a proposal
# not yet ratified was removed with mgmt.undecided.management-tmlu-not-ratified (second confirmation cycle,
# Q-001, 10 December 2026).
# Not covered, because undecided: facilitation by Business Support; what the TMLU procedures require;
# how often a TMLU is reviewed. See Open questions in capabilities/member-tmlu-agreement.md.
Feature: Member TMLU agreement

  Scenario: A member's TMLU is agreed between the member and the team
    Given the person is a member of the Management Team
    When the member and the rest of the team negotiate the member's commitments
    Then the member has an agreed TMLU
    And the TMLU follows the same TMLU framework as every other team's

  Scenario: The agreed TMLU stays with the team
    Given a Management Team member has an agreed TMLU
    When somebody outside the team's own TMLU records asks what the TMLU says
    Then the content of the TMLU is not given
    And the original is held in Governance only for a case that leads to termination

  Scenario: An AI agent drafts and flags, and commits nobody
    Given a draft of a member's commitments has been prepared with the help of AI
    When the draft is put to the member and the rest of the team
    Then the draft binds nobody
    And only what the member and the team themselves agree becomes the member's TMLU
