# id: tech:catalog/specification/contract-compatibility-checking
# status: accepted
# version: 1.0.0
# steward: tech:role/api-contract-steward
# capability: tech:capability/contract-compatibility-checking
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling; purpose; scope decisions),
#          ontologies/technical/domain-models/context-map.md ("capability & cross-domain contracts"; "pipeline tooling,
#          CI checks"; domain coupling), ontologies/technical/domain-models/journey-map.md (Providing and evolving contract
#          compatibility checks), ontologies/product-team/domain-models/journey-map.md (Changing product behavior through
#          the catalog first, stage 5), guidelines/product-ontology/05-contracts-and-tools.md ("Backend contracts",
#          Established), graph mode and mode reason (candidate)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies,
#        tech:catalog/policy/engineering-principles-architecture
# Not covered, because undecided: which kinds of change count as incompatible; how a deliberate breaking change is
# announced (EP-ARC-07 settles its versioning). What follows an incompatible change is settled on the Technical side (a finding the team
# weighs, blocking only where the team or an approved standard makes it so; open register 2, Q-126) and is stated in
# contract guarantee 6; scenario added by the third open register, tech3-012. See Open questions in capabilities/contract-compatibility-checking.md. The route to a Product Team is
# settled: only the row "pipeline tooling, CI checks" to DevOps (open register 2, FINAL-SET.md tech2-032).
Feature: Contract compatibility checking

  Scenario: The compatibility check is released only after it is tested in a tools-development sandbox
    Given the API contract steward has built or revised the contract compatibility check
    And it reads contracts in the approved form of the contract method
    And it has been developed and tested in a tools-development sandbox
    When the contract compatibility check is released
    Then the release says what it compares and which kinds of change it reports as incompatible
    And it is available to CI/CD practices & pipeline tooling to integrate into the pipeline tooling

  Scenario: A Product Team checks a changed contract in its own pipeline
    Given a Product Team has taken a release of the contract compatibility check into its own pipeline
    And the Contract and tool curator has changed a contract while the catalog changes for a roadmap item
    When the team runs the check on the earlier and the changed version of the contract
    Then the team has contract compatibility findings for the two versions
    And each incompatible contract change the release can detect is reported
    And the findings stay with the team

  Scenario: The check changes nothing and decides nothing for the team
    Given a Product Team runs the contract compatibility check
    When an incompatible contract change is reported
    Then nothing in the team's contracts, API documentation or permissions is changed by the check
    And the team remains accountable for its own contracts and decides what it does with the finding
    And the Technical Team runs no pipeline, approves or blocks nothing, and runs nothing in production

  @proposed
  Scenario: The same two versions give the same findings
    Given a release of the contract compatibility check
    And two versions of a contract that have not changed
    When the check is run on them again
    Then the contract compatibility findings are the same

  Scenario: The check is not built on a contract method that is not approved
    Given the contract method is being revised and the revision has not been approved
    When the API contract steward is to revise the contract compatibility check
    Then the check is revised only to the approved method
    And no release reads contracts in the drafted form

  Scenario: An incompatible change is a finding the team weighs, not a stop set by the Technical Team
    Given a Product Team has taken the contract compatibility check into its own pipeline
    When the check reports an incompatible contract change
    Then the team weighs the finding in its own release decision
    And the team sets whether a failed check blocks its own pipeline
    And the finding is a non-conformance only where an approved standard requires the check
    And the Technical Team blocks nothing

  # Added by the fourth open register, tech4-056 (R-45): contract guarantee 7.
  Scenario: Adopters named in the register are warned of a faulty release of the check
    Given a released version of the contract compatibility check is found to be faulty
    And the one register of recommendations and adoptions names the teams that adopted it
    When the API contract steward issues the fault warning
    Then each adopting team's DevOps receives a warning saying what is affected and what the team can do
    And the team's DevOps decides whether to roll back or keep the version
    And the Technical Team repairs nothing in any team's pipeline and requires no team to move

  # Added by the fifth open register, tech5-064 and X20: contract guarantee 8.
  Scenario: A security-relevant fault is referred once to Vulnerability tracking
    Given a fault is confirmed in a released version of the contract compatibility check
    And the fault exposes or could expose data or secrets, or matches a published vulnerability
    When the API contract steward issues the fault warning
    Then the finding is referred once to Business Support's Vulnerability tracking, with no personal data
    And the warning to the adopting teams' DevOps is not held back for the referral
    And Security operations & incident response decides whether it is a security incident and tells the teams concerned
