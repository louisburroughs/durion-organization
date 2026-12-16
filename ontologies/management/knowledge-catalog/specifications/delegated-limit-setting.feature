# id: mgmt:catalog/specification/delegated-limit-setting
# status: accepted
# version: 1.0.0
# steward: mgmt:role/governance-rules-steward
# capability: mgmt:capability/delegated-limit-setting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/management/domain-models/domain-map.md (Governance; Responsibilities confirmed in
#          review; Decisions from review, "Is there a separate delegated limit for service credits and
#          refunds?"), ontologies/management/domain-models/context-map.md (Business Support Team and
#          Governance, delegated limits), mgmt:rag/organizational-operating-model (decision rights),
#          ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1, 5)
# rules: bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog,
#        mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
# Not covered, because undecided: the upper dollar cap's figure (draft relative values set, P-31, P-62 to P-64); when a changed limit takes effect; whether the signature and pricing limits apply to the Business Support and Technical Teams as to Product Teams.
# See Open questions in capabilities/delegated-limit-setting.md.
Feature: Delegated limit setting

  Scenario: A decided limit is in force and is passed on for publication as it was set
    Given a limit for outside buying, delegated contract signature or team pricing has been drafted
    And the Management Team has decided the limit by consensus
    When the Governance rules steward records the decided limit
    Then the decided limit is the delegated limit in force
    And it is passed to Business Support's Service catalog & service levels as it was set

  Scenario: Drafting waits for the board-approved risk appetite
    Given the board has not approved the risk appetite
    When a delegated limit is to be drafted
    Then no limit is drafted
    And the limits in force stand

  Scenario: Only three delegated limits exist
    Given the delegated limits are being drafted
    When a limit other than outside buying, delegated contract signature or team pricing is asked for, such as a spending limit
    Then no such limit is set

  @proposed
  Scenario: Governance's record governs the published limits
    Given a delegated limit is in force
    And the limit published in Business Support's service catalog differs from Governance's record
    When a team asks which limit applies
    Then the limit in Governance's record applies
    And the difference is passed to Business Support's Service catalog & service levels for correction

  Scenario: A drafted limit that is not decided is not a limit
    Given a limit has been drafted
    And the Management Team has not decided it
    When the limit in force is asked for
    Then the drafted limit is not given as the limit
    And nothing is passed on for publication

  Scenario: No separate limit is set for service credits and refunds
    Given the team pricing limit is being drafted
    When a separate limit for service credits and refunds is asked for
    Then no separate limit is set
    And service credits and refunds fall under the team pricing limit

  Scenario: Setting a limit decides nothing a team decides within it
    Given a delegated limit is in force
    When a team sets a price, buys an outside service or signs a contract within the limit
    Then the decision is the team's own
    And setting the limit has approved no price, purchase or contract
