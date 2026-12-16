# id: mgmt:catalog/specification/defence-direction
# status: accepted
# version: 1.0.0
# steward: mgmt:role/disputes-and-claims-coordinator
# capability: mgmt:capability/defence-direction
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Risk & Compliance, Disputes & claims; Decisions from
#          review, who owns disputes and litigation; legal advice from a third-party expert service),
#          ontologies/management/domain-models/context-map.md (section 3, External legal counsel and Disputes &
#          claims; Business Support Team and Disputes & claims),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/lawsuit-defence, stage 6),
#          ontologies/management/knowledge-graph/graph.yaml (candidate),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 13, 14, 15),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-24, R-18),
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-01, mgmt4-061)
# rules: mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
# Not covered, because undecided: the dollar values of the delegated limits; the policy's consent terms for an insured claim; how records for the case are asked for and handed over; how costs and provisions reach the
# books; counsel that does not deliver. See Open questions in capabilities/defence-direction.md.
Feature: Defence direction

  Scenario: Outside counsel conducts the defence on the direction given in Disputes & claims
    Given a claim against the corporation is recorded in Disputes & claims
    And outside counsel has been instructed for the claim
    When the Disputes and claims lead decides how the case is run
    Then the direction is handed over to outside counsel
    And the direction is recorded with the claim

  Scenario: What outside counsel advises and does comes back and is recorded
    Given outside counsel is conducting the defence of a claim
    When counsel reports its advice or what has happened in the case
    Then the report is recorded with the claim
    And the Disputes and claims lead works with it in directing the case

  Scenario: Business Support's Legal domain supports the case and does not direct it
    Given the defence of a claim is being directed in Disputes & claims
    When legal analysis, contract history or earlier advice is asked of Business Support's Legal domain
    Then what Business Support supplies is used in the case
    And how the case is run is still decided in Disputes & claims

  Scenario: Bringing the dispute to its end is passed to dispute settlement and resolution
    Given the defence of a claim is being directed
    When the case reaches a settlement, a judgment or a withdrawal that would end it
    Then the matter is passed to dispute settlement and resolution
    And nothing is agreed with the other party as part of directing the defence

  Scenario: Once counsel is instructed the case rests on counsel's analysis
    Given outside counsel has been instructed for a claim
    When the case needs legal analysis
    Then the analysis is counsel's
    And Business Support's Legal domain supplies the history and earlier advice
