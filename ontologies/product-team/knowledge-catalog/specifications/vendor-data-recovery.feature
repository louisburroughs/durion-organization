# id: pt:catalog/specification/vendor-data-recovery
# status: accepted
# version: 1.0.0
# steward: pt:role/delivery-engineer
# capability: pt:capability/vendor-data-recovery
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; pt:catalog/contract/team-vendor-management; ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 11); ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-046, bss-037)
# Roles are from the graphs (accepted, approval round 4a). The approving role is a Proposal (the Delivery engineer); who holds it is a role question.
# That the export and transfer are scripted and a role approves the result rests on the mode decided in the open register (pt-046): AI-led and human-approved, deterministic secondary.
# Not specified because undecided: how long the vendor has to return data; what law applies to personal data in it.
Feature: Vendor data recovery
  Recovering the product's data from a vendor the team is leaving.

  # Legal 11; bss-037: the row from Contract ending and transfer support to DevOps.
  Scenario: Recovery rests on what the vendor's contract obliges on the return of data
    Given the team is leaving a vendor
    And Contract ending and transfer support has passed what the vendor's contract obliges on the return of data
    When the data is to be recovered
    Then the recovery is drafted against that obligation

  Scenario: Recovery without the contract's terms on data return is not drafted
    Given the team is leaving a vendor
    And what the vendor's contract obliges on the return of data has not been passed to DevOps
    When the data is to be recovered
    Then no recovery is drafted on an assumed obligation

  # pt-046: scripted export and transfer; AI maps the data.
  Scenario: The export and transfer run as scripted and the data is mapped
    Given a recovery has been drafted
    When it is run
    Then the data is exported from the vendor and transferred to where the team keeps it
    And the result is drafted for approval

  # pt-046: a role approves the result before the team leaves the vendor.
  Scenario: The team leaves the vendor only on an approved result
    Given a recovery result has been drafted
    And the role has not approved it
    Then the team does not leave the vendor on that result
    When the role approves the result
    Then the data is taken as recovered

  Scenario: A declined result does not stand
    Given a recovery result has been drafted
    When the role declines the result
    Then the data is not taken as recovered
    And the recovery may be drafted again

  # bss-037; contract team-vendor-management guarantee 8.
  Scenario: Business Support's help ends nothing for the team
    Given Contract support helps with the exit of a single team vendor
    Then the recovery of the data is still done in DevOps
