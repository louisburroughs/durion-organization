# id: mgmt:catalog/specification/supplier-claim-pursuit
# status: accepted
# version: 1.0.0
# steward: mgmt:role/disputes-and-claims-coordinator
# capability: mgmt:capability/supplier-claim-pursuit
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Risk & Compliance, Disputes & claims; Decisions from
#          review, who owns disputes and litigation; every claim whoever the other party is; legal advice from a
#          third-party expert service),
#          ontologies/management/domain-models/context-map.md (section 3, External legal counsel and Disputes &
#          claims; Business Support Team and Disputes & claims),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/supplier-or-third-party-claim, stages 3 to 5),
#          ontologies/management/knowledge-graph/graph.yaml (candidate),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 13, 15),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-24, R-18),
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-01)
# rules: mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
# Not covered, because undecided: the dollar values of the delegated limits; when outside counsel is
# needed; how a report from a Product Team reaches Disputes & claims; whether a team's own supplier claim is
# pursued here. (The contract facts for a vendor claim come from Procurement on their own row: The Board,
# second confirmation cycle, C-19; covered by lawsuit-and-claim-intake.) See Open questions in
# capabilities/supplier-claim-pursuit.md.
Feature: Claim pursuit

  Scenario: A claim is pursued only on a person's decision
    Given a claim by the corporation against a supplier is recorded in Disputes & claims
    And an assessment of what the claim rests on has been prepared with AI help
    When a person decides whether to pursue the claim, and how hard
    Then the decision is recorded with the claim
    And nothing is pursued on the assessment alone

  Scenario: A claim against a party other than a supplier is pursued in the same way
    Given another party that is not a supplier has failed to meet what it owes the corporation
    And the claim is recorded in Disputes & claims
    When the claim is to be pursued
    Then it is pursued in Disputes & claims, as a claim against a supplier would be

  Scenario: The legal judgement in pursuing the claim comes from outside counsel
    Given a claim by the corporation is being pursued
    And outside counsel has been instructed for the claim
    When the claim calls for a legal assessment or for representation
    Then the direction given in Disputes & claims is handed over to outside counsel
    And what counsel advises and reports is recorded with the claim
    And no legal judgement of its own is given in Disputes & claims

  Scenario: Business Support's Legal domain supports the pursuit and does not direct it
    Given a claim by the corporation is being pursued in Disputes & claims
    When the supplier contract, its history or earlier advice is supplied by Business Support's Legal domain
    Then what Business Support supplies is used in the pursuit
    And whether and how the claim is pursued is still decided in Disputes & claims

  Scenario: Bringing the claim to its end is passed to dispute settlement and resolution
    Given a claim by the corporation is being pursued
    When the claim reaches recovery, a settlement or a decision to abandon it
    Then the matter is passed to dispute settlement and resolution
    And nothing is agreed with the other party as part of pursuing the claim

  Scenario: A pursuit above a delegated limit is decided by the CEO
    Given a claim by the corporation is recorded in Disputes & claims
    And pursuing it is above the delegated limit set for Disputes & claims
    And Governance has added such a decision to its list of CEO decisions
    When the claim is to be pursued
    Then the CEO decides whether it is pursued
    And it is not pursued on a decision taken in Disputes & claims alone
