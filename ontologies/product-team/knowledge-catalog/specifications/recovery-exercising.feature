# id: pt:catalog/specification/recovery-exercising
# status: accepted
# version: 1.0.0
# steward: pt:role/site-reliability-engineer
# capability: pt:capability/recovery-exercising
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; pt:catalog/capability/backup-and-restore-operation; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 6)
# Roles are from the Product Team graph (accepted, approval round 4a). No frequencies, recovery times or thresholds are stated because none is recorded.
# That an AI agent may run a scripted rehearsal and a role confirms the result rests on the graph's candidate mode (AI-led and human-approved) and its reason.
# Not specified because undecided: whether a rehearsal may touch production; how often recovery is rehearsed; recovery from loss of service.
# Results to Enterprise risk: settled by the fourth open register, mgmt4-056 row 3 (a report, never a gate).
Feature: Recovery exercising
  Rehearsing the product's recovery from backup and from loss of service, and
  recording whether it met the approved requirements.

  # Graph mode reason; pt:journey/backup-and-recovery-assurance, stages 6 and 7.
  @proposed
  Scenario: A rehearsal's result stands only once the Site reliability engineer confirms it
    Given the product's backups are set up
    And a rehearsal of recovery from backup has been run
    And its result against the approved backup and recovery requirements has been drafted
    When the Site reliability engineer confirms the result against the approved requirements
    Then it is recorded whether recovery met the requirements

  @proposed
  Scenario: A drafted result that is not confirmed is not a recorded result
    Given a rehearsal's result has been drafted
    And the Site reliability engineer has not confirmed it
    Then no result is recorded for the rehearsal

  # pt:journey/backup-and-recovery-assurance, stages 7 and 9.
  Scenario: A rehearsal that does not meet the requirements is recorded as a shortfall
    Given a rehearsal did not meet the approved backup and recovery requirements
    When the Site reliability engineer confirms the result
    Then the result is recorded as a shortfall, not as met
    And the shortfall is available to the Delivery engineer for correction

  # Product Team decisions-steward-survey.md, Product Development 6.
  Scenario: Until requirements are approved, a rehearsal is confirmed against the team's own recorded targets
    Given no backup and recovery requirements have been approved
    And the team has recorded its own recovery targets
    When the Site reliability engineer confirms a rehearsal's result
    Then it is recorded whether recovery met the team's recorded targets

  # Product Team decisions-steward-survey.md, Product Development 6.
  Scenario: A product does not serve its first customers without a passed recovery rehearsal
    Given a product is about to serve its first customers
    And no rehearsal of its recovery has been recorded as met
    When the go-live readiness check in SRE is made
    Then the product is not ready to serve its first customers

  # Product Team context map, section 4: "The Technical Team runs nothing for the team."
  Scenario: The Technical Team supplies the practice and the team runs the rehearsal
    Given the Technical Team supplies recovery exercise practice and tooling
    When the product's recovery is rehearsed
    Then the rehearsal is run by the Product Team
    And the Technical Team runs no rehearsal of the product

  # Fourth open register mgmt4-056 row 3: SRE to Enterprise risk, a report and never a gate.
  Scenario: Recovery results are reported to Enterprise risk and are never a gate
    Given a rehearsal's result has been recorded as met or as a shortfall
    When the team's recovery results are passed on for the corporate continuity plan
    Then they go to Enterprise risk in the Management Team as a report
    And nothing the team does waits on Enterprise risk
