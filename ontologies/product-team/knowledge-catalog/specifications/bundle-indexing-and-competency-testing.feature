# id: pt:catalog/specification/bundle-indexing-and-competency-testing
# status: accepted
# version: 1.0.0
# steward: pt:role/catalog-steward
# capability: pt:capability/bundle-indexing-and-competency-testing
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode, secondary mode and mode reason;
#          roles; relations; pt:journey/pre-release-ontology-check stages 1, 2, 5 and 6;
#          pt:journey/existing-product-ontology-build stage 22); guidelines/product-ontology/06-quality.md;
#          guidelines/product-ontology/08-how-to-build.md (steps 20 and 21); guidelines/product-ontology/README.md
#          (rule 22, Proposed); tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies;
#          Product Team glossary ("Validation tooling");
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 10 and 11);
#          ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 9)
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
# The mode (deterministic, secondary AI-led and human-approved) is a candidate.
# Decided 7 December 2026: a first build must pass its competency tests before the bundle becomes the working source;
#          other failures are findings for the team's release decision, blocking only under an approved standard or a
#          check the team adopted (Product Ontology 10); the findings go into Catalog change control's pre-release
#          report (Product Ontology 11); quality results and method experience reach the Technical Team's practice
#          assessment only when the team chooses to share them (Knowledge Engineering 9).
# Not specified because undecided: the schedule of the scheduled checks; whether an unanswered support question may
#          carry a customer's details.
# See Open questions in capabilities/bundle-indexing-and-competency-testing.md.
Feature: Bundle indexing and competency testing
  Generating the bundle's indexes, running its format and ontology checks on every change and on a schedule, and
  writing and testing each domain's competency questions before a release.

  # Basis: graph description and mode reason; guide 8, step 20 point 1; guidelines rule 22 (Proposed)
  Scenario: The bundle's indexes are generated from its entries on every change
    Given an entry of the product's bundle has changed
    When the bundle is indexed
    Then every index is generated from the entries
    And no index is edited by hand

  # Basis: graph description; guide 6, Checks to run; pt:journey/pre-release-ontology-check stages 2 and 6;
  #        Product Team glossary, "Validation tooling"; tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  Scenario: Checks that find faults report them and correct nothing
    Given the bundle has changed, or a scheduled check is due
    When its format and ontology checks run and find faults
    Then the findings are recorded and available to the Catalog steward and to the team
    And the bundle is not reported as passing
    And nothing in the bundle is approved or corrected by the checks

  # Basis: graph mode reason ("competency questions are AI-drafted and approved by a role holder")
  @proposed
  Scenario: A drafted competency question counts only once it is approved
    Given a competency question for a domain has been drafted
    When the Catalog steward approves it
    Then it is one of that domain's competency questions
    And a drafted question that is declined, or not yet approved, is not tested as one

  # Basis: graph description ("test each domain's competency questions before a release"); guide 6, Competency
  #        questions; guide 8, step 21 point 6; pt:journey/pre-release-ontology-check stage 5
  Scenario: Competency questions are tested before a release and an unanswered one becomes a gap
    Given a release of the product is being prepared
    When each approved competency question is tested against the bundle
    Then each has a recorded result
    And a question the bundle cannot answer is added to its domain's open questions as a gap

  # Basis: steward survey, Product Ontology 10
  Scenario: A first build becomes the working source only once its competency tests pass
    Given the product's ontology bundle has been built for the first time
    When an approved competency question cannot be answered from it
    Then the bundle does not become the product's working source
    And it does once every approved competency question passes

  # Basis: steward survey, Product Ontology 10 and 11
  Scenario: A failed check after the first build is a finding for the release decision
    Given the bundle is already the product's working source
    When a check fails or an approved competency question goes unanswered before a release
    Then the failure is passed to Catalog change control as a finding for the pre-release report
    And it stops the release only if an approved standard, or a check the team adopted into its own pipeline, makes it blocking

  # Basis: steward survey, Knowledge Engineering 9 (Technical Team)
  Scenario: Quality results reach the Technical Team only when the team chooses to share them
    Given the bundle's checks and competency tests have results
    When the team has not chosen to share them
    Then no result and no account of the team's experience with the methods goes to the Technical Team's practice assessment
    And when the team chooses to share them, they go on the "ontology validation tooling" row
