# id: pt:catalog/specification/permissions-catalog-maintenance
# status: draft
# steward: TBD
# capability: pt:capability/permissions-catalog-maintenance
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode reason);
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 19);
#          guidelines/product-ontology/05-contracts-and-tools.md (Established); guidelines rules 8 and 9 (Established)
# rules: pt:catalog/policy/catalog-updated-before-behavior-changes, bss:catalog/policy/access-follows-access-policy
# Not covered, because undecided: access capabilities and the lexicon; whether the record travels to Product
# engineering on the contracts row; how it meets Business Support's access policy and agent identities; CI
# controls (rule 14, Proposed). See Open questions in capabilities/permissions-catalog-maintenance.md.
Feature: Permissions catalog maintenance

  Scenario: The permissions each operation requires are recorded once approved
    Given an approved contract and the operations that carry it
    When the permissions each operation requires are derived from the contract
    And the Contract and tool curator approves them
    Then permissions.yaml lists, for each operation, the permissions it requires
    And each permission has a description a person can review

  Scenario: A proposed change to the permissions does not stand until it is approved
    Given a change to the permissions has been derived with AI help
    When the Contract and tool curator has not approved it
    Then permissions.yaml is unchanged

  Scenario: An operation with no permissions entry is reported as a gap
    Given the product exposes an operation that has no entry in permissions.yaml
    When the permissions record is checked
    Then the operation is reported as lacking its permissions entry
    And it is not treated as needing no permission

  Scenario: A changed operation has its permission entry brought into step
    Given an operation's behaviour, contract or permissions have changed in an approved contract
    When the permissions record is maintained
    Then the operation's entry in permissions.yaml reflects the change once the Contract and tool curator approves it

  Scenario: Recording a permission grants nobody access
    Given a permission is recorded in permissions.yaml
    When an operation that requires it is called
    Then the caller's authorization is enforced when the operation runs
    And neither the record nor a filtered list of tools is taken as granting access
