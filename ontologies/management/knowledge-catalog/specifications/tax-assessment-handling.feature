# id: mgmt:catalog/specification/tax-assessment-handling
# status: accepted
# version: 1.0.0
# steward: mgmt:role/financial-controller
# capability: mgmt:capability/tax-assessment-handling
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Tax & statutory filings; Compliance; Decisions
#          from review, "Who leads when a government agency opens an inquiry or audit?", "Who may request a
#          legal hold?"),
#          ontologies/management/domain-models/context-map.md (Tax & statutory filings to Compliance, both rows),
#          ontologies/management/domain-models/journey-map.md (Responding to a government inquiry or audit;
#          Responding to a tax assessment, enquiry or audit),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode and roles),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 10)
# Not covered, because undecided: what passes directly between a tax authority and Tax & statutory filings;
# exchanges that are neither a question on a filed return nor an assessment; a contested assessment; an
# outside tax adviser; the release of the hold. See Open questions in capabilities/tax-assessment-handling.md.
Feature: Tax assessment handling

  Scenario: A routine question on a filed return stays in Tax & statutory filings
    Given a tax authority asks a question about a return Durion has filed
    And it has raised no assessment, enquiry or audit
    When the question reaches Tax & statutory filings
    Then it is handled in Tax & statutory filings
    And the inquiry journey is not started

  Scenario: Facts and records for a tax assessment are supplied to Compliance once the Financial controller has approved them
    Given a tax authority has raised an assessment, enquiry or audit
    And the matter is with Compliance as the single point of contact
    And the facts and records asked for have been assembled
    When the Financial controller approves the facts and records assembled
    Then the facts and records are supplied to Compliance

  @proposed
  Scenario: Nothing is supplied to Compliance until a role holder has approved it
    Given the facts and records asked for have been assembled
    And the Financial controller has not approved them
    When the supply to Compliance is asked for
    Then nothing is supplied to Compliance

  Scenario: The tax authority is answered from Compliance and not from Tax & statutory filings
    Given a tax authority has raised an assessment, enquiry or audit
    When an answer to the tax authority is asked for from tax assessment handling
    Then nothing is answered to the tax authority from Tax & statutory filings
    And the one who asked is told that the response is led from Compliance

  Scenario: A notice of an assessment that reaches Tax & statutory filings is passed to Compliance
    Given a notice of an assessment, enquiry or audit from a tax authority has reached Tax & statutory filings
    When the notice is taken up
    Then the notice is passed to Compliance as the single point of contact
    And the notice is not answered from Tax & statutory filings

  Scenario: A legal hold on the records concerned is asked for through Compliance
    Given a tax authority has raised an assessment, enquiry or audit
    And records concerned need to be preserved
    When the Financial controller approves the need for a legal hold
    Then the need for a legal hold is made known to Compliance
    And no legal hold is requested from Records management & retention directly
