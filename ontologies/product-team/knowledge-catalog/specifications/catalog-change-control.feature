# id: pt:catalog/specification/catalog-change-control
# status: accepted
# version: 1.0.0
# steward: pt:role/catalog-steward
# capability: pt:capability/catalog-change-control
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason);
#          ontologies/product-team/domain-models/journey-map.md (Delivering a product feature, stage 2;
#          Changing product behavior through the catalog first, stages 3 and 4); guidelines/product-ontology/03-knowledge-authority.md;
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1, 10, 11 and 14)
# rules: pt:catalog/policy/catalog-updated-before-behavior-changes, pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog, pt:catalog/invariant/consensus-not-voting
# Decided 7 December 2026: a change of meaning is approved under the team's agreed decision rights (Product Ontology 1);
# a fault the checks find is a finding weighed under those rights, blocking only under an approved standard or a check
# the team adopted (Product Ontology 10); all findings are gathered into one pre-release report for Release planning,
# a recurring unanswered support question is a gap, and "no support input" is a separate gap (Product Ontology 11); on a
# rollback the catalog reverts only if the meaning is withdrawn (Product Ontology 14).
# Decided 10 December 2026 (third open register, pt3-043.5): the written test for a change of meaning, and that a
# disputed case is settled by the team's consensus and treated as a change of meaning until then.
# Decided 11 December 2026 (fourth open register, tech4-062, option A): a stale permission entry flagged by the tool
# catalog refresh is a finding in the pre-release report and blocks only under an approved standard or an adopted check.
Feature: Catalog change control

  Scenario: The catalog is updated before the product's behaviour changes
    Given a change of meaning has been approved
    When the catalog is updated
    Then the catalog records the change
    And contracts, tests, code and tool metadata are updated only after it

  Scenario: A catalog update stands only once the Catalog steward has approved it
    Given an update to the catalog has been prepared
    When the Catalog steward has not approved it
    Then the update does not stand
    And the catalog is unchanged

  Scenario: The updated ontology is checked with the validation tooling
    Given an update to the catalog has been prepared
    When the ontology is checked with the validation tooling
    Then the result of the checks is before the Catalog steward when the update is put for approval

  Scenario: Planned work is not built on behaviour the catalog does not describe
    Given planned work has reached the team
    And it needs behaviour the approved catalog and contracts do not describe
    When the team confirms whether the catalog and contracts are ready
    Then they are not confirmed ready
    And the behaviour is not built until the catalog has been updated

  Scenario: An ordinary implementation fix needs no catalog change
    Given a fix to the product changes no business meaning
    When the team considers whether the catalog must change first
    Then no change to the catalog is needed for it

  Scenario: A fault found by the checks is a finding weighed under the team's decision rights
    Given the validation tooling has found a fault in a prepared update
    When the update is put for approval
    Then the fault is before the approver as a finding
    And the approver weighs it under the team's agreed decision rights
    And the fault stops the update only if an approved standard, or a check the team adopted into its own pipeline, makes it blocking

  Scenario: The findings before a release are gathered into one report
    Given a release of the product is being prepared
    And the ontology checks, the documentation and permission checks and the competency tests have reported their findings
    When the findings are gathered
    Then they go to Release planning as one pre-release report
    And the report goes to the team's release decision, taken under its decision rights

  Scenario: Support's unanswered questions are gaps in the pre-release report
    Given Customer support has a recurring question the approved catalog does not answer
    When the pre-release report is prepared
    Then the question is reported as a gap now, not held for a later release

  Scenario: Missing support input is a gap of its own
    Given no input from Customer support has reached the pre-release check
    When the pre-release report is prepared
    Then the missing support input is reported as a separate gap

  # Basis: fourth open register, tech4-062, option A (11 December 2026)
  Scenario: A stale permission entry is a finding in the pre-release report
    Given the tool catalog refresh has flagged a permission entry for an operation the current OpenAPI document no longer has
    And no approved standard or check the team adopted makes that finding blocking
    When the pre-release report is prepared
    Then the stale entry is named in the report as a finding
    And no tool is made from it
    And the entry is neither edited nor deleted by the refresh
    And delivery is not stopped by it

  Scenario: A rollback of behaviour leaves the catalog unless the meaning is withdrawn
    Given the catalog has been changed ahead of a change of behaviour
    When the change of behaviour is rolled back
    Then the catalog keeps the changed meaning
    And the catalog is reverted only if the meaning is withdrawn

  # Basis: third open register, pt3-043.5 (FINAL-SET.md, 10 December 2026)
  Scenario Outline: A change that alters approved wording, a scenario's outcome or a guarantee is a change of meaning
    Given a change to the product <alters>
    When the team considers whether the catalog must change first
    Then the change is a change of meaning
    And the catalog is updated before the behaviour changes

    Examples:
      | alters                                                   |
      | alters the wording of an accepted catalog entry          |
      | alters the outcome of an accepted specification scenario |
      | alters a contract guarantee                              |

  # Basis: third open register, pt3-043.5 (FINAL-SET.md, 10 December 2026); steward survey, Product Ontology 1
  Scenario: A disputed change is treated as a change of meaning until the team settles it
    Given the team disputes whether a change is a change of meaning or an ordinary fix
    When the team has not yet settled it by consensus
    Then the change is treated as a change of meaning
    And the behaviour does not change ahead of the catalog
