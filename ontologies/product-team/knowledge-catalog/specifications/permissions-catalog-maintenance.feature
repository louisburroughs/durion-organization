# id: pt:catalog/specification/permissions-catalog-maintenance
# status: accepted
# version: 1.0.0
# steward: pt:role/contract-and-tool-curator
# capability: pt:capability/permissions-catalog-maintenance
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode reason);
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 19);
#          guidelines/product-ontology/05-contracts-and-tools.md (Established); guidelines rules 8 and 9 (Established);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 7 and 10)
# rules: pt:catalog/policy/catalog-updated-before-behavior-changes, bss:catalog/policy/access-follows-access-policy; tech:catalog/policy/engineering-principles-security (EP-SEC-05, EP-SEC-06); tech:catalog/policy/engineering-principles-delivery (EP-OPS-06); tech:catalog/policy/engineering-principles-ai (EP-AI-03, EP-AI-12)
# Decided 7 December 2026: permissions come first and access capabilities sit here; the lexicon sits in MCP catalog
# generation (Product Ontology 7); a missing or stale entry is a finding for the team's release decision, blocking only
# under an approved standard or a check the team adopted (Product Ontology 10).
# Decided 10 December 2026 (third open register, pt3-043.7): the record travels to Product engineering on the row
# "contracts, MCP catalog".
# Not covered, because undecided: how the record meets Business Support's access policy and agent identities. See Open questions in capabilities/permissions-catalog-maintenance.md.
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

  Scenario: Permissions are recorded before any exposure to the product's AI agent
    Given an operation has no approved entry in permissions.yaml
    When its exposure to the product's AI agent is considered
    Then the operation is not available for exposure until its entry is approved

  Scenario: Access capabilities bundle recorded permissions
    Given permissions are recorded in permissions.yaml
    When a job-shaped bundle of permissions is defined as an access capability
    Then the access capability is kept with the permissions record
    And it names only permissions the record holds
    And it stands only once the Contract and tool curator approves it

  Scenario: A missing entry is a finding for the team's release decision
    Given an operation has no entry in permissions.yaml
    When the pipeline checks the record
    Then the missing entry is reported to the team's release decision
    And the release is stopped by it only if an approved standard, or a check the team adopted into its own pipeline, makes it blocking
