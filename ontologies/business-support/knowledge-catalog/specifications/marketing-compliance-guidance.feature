# id: bss:catalog/specification/marketing-compliance-guidance
# status: accepted
# version: 1.0.0
# steward: bss:role/marketing-methods-steward
# capability: bss:capability/marketing-compliance-guidance
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 1),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 2),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 3),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 8)
# Roles named here are roles from the graph, accepted in approval round 4a.
# No scenario states a law: the RAG holds one research note on marketing and consent
# (US federal, Canada federal), evidence and not policy, and no source for any US state or Canadian province.
Feature: Marketing compliance guidance
  The advertising, consent and privacy constraints explained in Regulatory & compliance advisory
  and published in Privacy & data protection are built into the shared
  marketing methods and templates, so teams' own marketing starts from a
  compliant pattern.

  Scenario: Constraints explained by Legal are built into a method or template
    Given a marketing method or template has been drafted
    And the regulatory advisor has explained the advertising and consent constraints that apply to it
    When the marketing methods steward approves the constraints built into it
    Then the method or template carries those constraints
    And it states no legal constraint that has not been explained in Regulatory & compliance advisory

  Scenario: Privacy requirements are carried as published
    Given privacy requirements that bear on marketing have been published in Privacy & data protection
    When the requirements are built into a marketing method or template
    Then the method or template carries the published requirements as they are
    And no version of the requirements of its own is kept in Marketing methods & training

  @proposed
  Scenario: Constraints that are not approved are not carried into a published method or template
    Given constraints have been drafted into a marketing method or template
    And the marketing methods steward has not approved them
    When a team picks up the method or template
    Then the team receives it as last approved
    And the drafted constraints are not among what it carries

  Scenario: New or changed constraints are confirmed before they are approved
    Given privacy constraints and advertising and consent constraints that are new or changed have been drafted into a method or template
    When the privacy constraints have been confirmed in Privacy & data protection
    And the advertising and consent constraints have been confirmed in Regulatory & compliance advisory
    And the marketing methods steward approves the constraints built in
    Then the check of the method or template has passed

  Scenario: Constraints already confirmed are reused without a second confirmation
    Given a method or template reuses constraints that were confirmed for an earlier release
    And no constraint in it is new or changed
    When the marketing methods steward approves the constraints built in
    Then the check has passed without a second confirmation

  Scenario: A method or template whose check has not passed is not published
    Given a new or changed marketing method or template has been drafted
    And its advertising, consent and privacy check has not passed
    When it is to be published
    Then it is not published
    And what was last published stays

  Scenario: A team's own marketing is not approved by Business Support
    Given a Product Team has produced material for its own campaign from a published template
    When Business Support is asked to approve the material before release
    Then Business Support approves none of it
    And the constraints the team starts from are those already in the methods and templates
    And the team checks its own material, using the guidance
    And the marketing stays the team's own work

  Scenario: Affected methods and templates are flagged and updated after a change in marketing rules
    Given a change in advertising, consent or privacy rules affecting marketing has been identified
    And the changed obligations have been explained
    And a published method or template carries the constraints that changed
    When the change is known and the update is not yet approved
    Then the method or template stays available, flagged as carrying a superseded constraint
    And teams using it are told, and each team re-checks its own material
    And once the marketing methods steward approves the update the method or template carries the changed constraints
