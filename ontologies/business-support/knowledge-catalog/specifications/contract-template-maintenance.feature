# id: bss:catalog/specification/contract-template-maintenance
# status: accepted
# version: 1.0.0
# steward: bss:role/contract-counsel
# capability: bss:capability/contract-template-maintenance
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Contract support; Decisions from review,
#          legal advice by a third-party expert service),
#          ontologies/business-support/domain-models/context-map.md (sections 1 and 3),
#          ontologies/business-support/domain-models/journey-map.md (Contract from request to signature, stage 2;
#          Upkeep of contract templates and clauses),
#          ontologies/business-support/knowledge-graph/graph.yaml,
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 4),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 14)
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service,
#        bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
# Not covered, because undecided: whether a new template follows when none fits; the outside service cannot deliver; the
# Contract counsel does not accept a change; a team uses a template with no contract drafting; where templates
# are published; what a change means for signed contracts. See Open questions in
# capabilities/contract-template-maintenance.md.
Feature: Contract template maintenance
  Standard contract templates and clauses are kept for teams to start from.

  Scenario: A contract request starts from the current standard template
    Given a standard template for a kind of contract has been approved by the Contract counsel
    When a team asks for a contract of that kind
    Then the current standard template is available as the starting point
    And the template is a starting point only and binds nobody

  Scenario: A change to a template or clause takes effect only after the Contract counsel has approved it
    Given the third-party expert service has drafted a change to a standard template or clause
    And the Contract counsel has not approved it
    When a team starts from the standard template
    Then the team starts from the template as it was last approved

  Scenario: Template wording is the outside service's drafting in Durion's own terms
    Given the third-party expert service has drafted the wording of a standard clause in its own terms
    When the Contract counsel has approved the change
    Then the standard clause is kept in Durion's own terms
    And its legal wording is what the third-party expert service drafted

  Scenario: Standard regulatory clauses and IP ownership clauses follow their own subdomains
    Given Regulatory & compliance advisory has supplied the regulatory terms a kind of contract must carry
    When the Contract counsel has approved a change to the standard template for that kind of contract
    Then the standard template carries those regulatory terms
    And the standard clauses that decide who owns intellectual property are made known to Intellectual property support

  Scenario: Drafting goes ahead where no template fits
    Given no approved standard template exists for the kind of contract a team asks for
    When the team asks for the contract
    Then nothing is put forward as a template
    And the contract is drafted without one

  Scenario: A template carrying regulatory terms is held until the law change is assessed
    Given a law change touches the regulatory terms a standard template carries
    And Regulatory & compliance advisory has not yet assessed the change
    When a change to that template is put forward
    Then the template keeps its wording as last approved
    And the change waits for the assessment

  Scenario: A template without regulatory terms does not wait on a law change
    Given a standard template carries no regulatory terms
    When the Contract counsel approves a change to it
    Then the change takes effect without waiting on any assessment of the law
