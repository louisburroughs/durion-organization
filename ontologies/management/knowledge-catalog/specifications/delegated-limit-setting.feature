# id: mgmt:catalog/specification/delegated-limit-setting
# status: draft
# steward: TBD
# capability: mgmt:capability/delegated-limit-setting
# sources: ontologies/management/domain-models/domain-map.md (Governance; Responsibilities confirmed in
#          review; Decisions from review, "Is there a separate delegated limit for service credits and
#          refunds?"), ontologies/management/domain-models/context-map.md (Business Support Team and
#          Governance, delegated limits), mgmt:rag/organizational-operating-model (decision rights)
# rules: bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog,
#        mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
# Not covered, because undecided: the values of the limits; who decides a limit and whether the board
# must approve it; a "spending" limit; when a changed limit takes effect; whether a limit differs by team.
# See Open questions in capabilities/delegated-limit-setting.md.
Feature: Delegated limit setting

  Scenario: A decided limit is in force and is passed on for publication as it was set
    Given a limit for outside buying, delegated contract signature or team pricing has been drafted
    And the Management Team has decided the limit
    When the Governance rules steward records the decided limit
    Then the decided limit is the delegated limit in force
    And it is passed to Business Support's Service catalog & service levels as it was set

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
