# id: mgmt:catalog/specification/dispute-settlement-and-resolution
# status: draft
# steward: TBD
# capability: mgmt:capability/dispute-settlement-and-resolution
# sources: ontologies/management/domain-models/domain-map.md (Risk & Compliance, Disputes & claims; Decisions from
#          review, who owns disputes and litigation; legal advice from a third-party expert service),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/lawsuit-defence, stages 6 to 8),
#          ontologies/management/knowledge-graph/graph.yaml (candidate; mode reason)
# rules: mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
# Not covered, because undecided: who decides to settle and the board's part; whether a settlement is signed in
# Governance against a delegated limit; who pays a settlement or judgment; whether the insurer must agree; appeal
# of a judgment; release of the legal hold. See Open questions in capabilities/dispute-settlement-and-resolution.md.
Feature: Dispute settlement and resolution

  Scenario: A judgment or the other party's withdrawal is recorded as the end of the dispute
    Given a claim is recorded in Disputes & claims
    And the case has been passed on from Defence direction because a judgment or the other party's withdrawal ends it
    When the Disputes and claims coordinator records the end of the dispute
    Then the end of the dispute is recorded with the claim
    And what the corporation owes or is owed under it is recorded with it

  Scenario: A settlement or the corporation's withdrawal does not bind the corporation without a person's decision
    Given a settlement or a withdrawal by the corporation has been weighed with AI help
    And no person has decided it
    When it is asked for as agreed
    Then nothing is agreed with the other party
    And the corporation is not bound

  Scenario: The legal judgement in a settlement comes from outside counsel
    Given a settlement of a claim is being weighed in Disputes & claims
    When its terms are judged in law
    Then the judgement is outside counsel's advice, recorded with the claim
    And the Disputes and claims coordinator works with that advice

  Scenario: What the insurance may cover and the change in risk are passed to Enterprise risk
    Given the end of a dispute is recorded with the claim
    When what the corporation owes or is owed is passed on
    Then Enterprise risk is told of it, for recovery of what the insurance covers
    And for the update of the risk register
