# id: pt:catalog/specification/catalog-change-control
# status: draft
# steward: TBD
# capability: pt:capability/catalog-change-control
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason);
#          ontologies/product-team/domain-models/journey-map.md (Delivering a product feature, stage 2;
#          Changing product behavior through the catalog first, stages 3 and 4); guidelines/product-ontology/03-knowledge-authority.md;
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1, 10, 11 and 14)
# rules: pt:catalog/policy/catalog-updated-before-behavior-changes
# Decided 7 December 2026: a change of meaning is approved under the team's agreed decision rights (Product Ontology 1);
# a fault the checks find is a finding weighed under those rights, blocking only under an approved standard or a check
# the team adopted (Product Ontology 10); all findings are gathered into one pre-release report for Release planning,
# a recurring unanswered support question is a gap, and "no support input" is a separate gap (Product Ontology 11); on a
# rollback the catalog reverts only if the meaning is withdrawn (Product Ontology 14).
# Not covered, because undecided: where the line falls between a change of meaning and an ordinary fix. See Open
# questions in capabilities/catalog-change-control.md.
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

  Scenario: A rollback of behaviour leaves the catalog unless the meaning is withdrawn
    Given the catalog has been changed ahead of a change of behaviour
    When the change of behaviour is rolled back
    Then the catalog keeps the changed meaning
    And the catalog is reverted only if the meaning is withdrawn
