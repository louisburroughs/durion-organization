# id: bss:catalog/specification/contract-template-maintenance
# status: draft
# steward: TBD
# capability: bss:capability/contract-template-maintenance
# sources: ontologies/business-support/domain-models/domain-map.md (Contract support; Decisions from review,
#          legal advice by a third-party expert service),
#          ontologies/business-support/domain-models/context-map.md (sections 1 and 3),
#          ontologies/business-support/domain-models/journey-map.md (Contract from request to signature, stage 2;
#          Upkeep of contract templates and clauses),
#          ontologies/business-support/knowledge-graph/graph.yaml
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service,
#        bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
# Roles named here are candidate roles from the graph; none is agreed.
# Not covered, because undecided: no template fits the kind of contract; the outside service cannot deliver; the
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
