# id: bss:catalog/specification/dispute-case-support
# status: accepted
# version: 1.0.0
# steward: bss:role/regulatory-advisor
# capability: bss:capability/dispute-case-support
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability, its edges and
#          bss:journey/dispute-case-support), ontologies/management/knowledge-graph/graph.yaml
#          (mgmt:journey/lawsuit-defence), ontologies/business-support/domain-models/domain-map.md (Decisions from
#          review: the Legal domain does not run disputes and litigation; Disputes & claims; legal advice by a
#          third-party expert service; who may request a legal hold),
#          ontologies/management/domain-models/domain-map.md (Decisions from review: who owns disputes and litigation),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 7),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15)
# rules: bss:catalog/policy/legal-supports-disputes-run-by-the-management-team,
#        bss:catalog/policy/legal-advice-from-third-party-expert-service,
#        bss:catalog/policy/who-may-request-a-legal-hold
# Not covered, because undecided: earlier advice that cannot be found (no record of advice is kept); the outside service cannot
# deliver; a case that identifies a person; protection of what is supplied from disclosure; a hand-over straight
# to outside counsel. See Open questions in capabilities/dispute-case-support.md.
Feature: Dispute case support
  A dispute or claim run in the Management Team's Disputes & claims is supported with the legal analysis,
  contract history and earlier advice the case needs.

  Scenario: Disputes & claims has the legal analysis, contract history and earlier advice for the case
    Given Disputes & claims runs a dispute or claim
    And the Contract counsel has supplied the contract and its negotiation history for the case
    And the third-party expert service, working with the Regulatory advisor, has given its legal analysis
    When the Regulatory advisor hands the case support over
    Then Disputes & claims has the legal analysis, the contract history and the earlier advice that was found

  Scenario: Supporting a case runs no dispute
    Given Disputes & claims runs a dispute or claim
    And the Legal domain has supplied case support for it
    When the dispute is defended, pursued or resolved
    Then the direction of the case and its resolution are the Management Team's, in Disputes & claims
    And outside counsel for the dispute has been instructed from Disputes & claims, not from the Legal domain
    And the Legal domain has decided nothing in the dispute

  Scenario: The legal analysis for a case is the third-party expert service's
    Given Disputes & claims runs a dispute or claim
    And the third-party expert service has given no legal analysis for it
    When Disputes & claims looks for the legal analysis
    Then no legal analysis has been supplied to it
    And the Regulatory advisor has written none in the service's place

  Scenario: The records a case needs are preserved by a legal hold, not by case support
    Given Disputes & claims runs a dispute or claim
    And the case needs records to be preserved
    When the Legal hold requester asks Records management & retention directly for a legal hold
    Then the hold is handled in Records management & retention
    And case support has placed no hold and preserved no record itself

  Scenario: A contract-obligation question that became a dispute continues here as case support
    Given a team's question about what a contract obliges has become a dispute
    And the matter has passed whole to Disputes & claims
    When Disputes & claims needs Contract support's work on it
    Then that work is given as dispute case support for Disputes & claims
    And contract obligation advice on that question has ended

  Scenario: Once counsel is instructed, Legal supplies history and earlier advice, not the case analysis
    Given Disputes & claims runs a dispute or claim
    And it has instructed outside counsel for the case
    When it asks the Legal domain for support
    Then the Legal domain supplies the contract history and the earlier advice found
    And no case analysis is supplied by the Legal domain
    And the case rests on outside counsel's analysis

  Scenario: Legal's first reading runs beside intake
    Given Disputes & claims is taking a dispute or claim in
    When the Legal domain gives its first reading of the matter
    Then the first reading runs beside intake
    And it does not wait for intake to finish
