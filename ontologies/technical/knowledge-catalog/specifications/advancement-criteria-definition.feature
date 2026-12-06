# id: tech:catalog/specification/advancement-criteria-definition
# status: draft
# steward: TBD
# capability: tech:capability/advancement-criteria-definition
# sources: ontologies/technical/knowledge-graph/graph.yaml (the capability's description, mode and roles;
#          tech:journey/advancement-criteria-setting, a candidate journey),
#          ontologies/technical/domain-models/domain-map.md (Advancement & transfer pathways; Decisions from review, "Who decides a transfer?")
# rules: tech:catalog/policy/transfer-needs-selection-by-the-receiving-team, mgmt:catalog/policy/published-roles-and-base-pay,
#        pt:catalog/invariant/consensus-not-voting
# The order "team agreement, then publication" rests on the candidate journey (stages 4 and 5).
# Not covered, because undecided: whether the Management Team must approve the criteria; where they are
# published and who may read them; what the check against pay and reward frameworks is; how selecting teams
# are consulted; whether transfer has criteria of its own; what happens to findings resting on earlier criteria.
# See Open questions in capabilities/advancement-criteria-definition.md.
Feature: Advancement criteria definition

  Scenario: Criteria agreed by the team are published
    Given the Talent pathway steward has drafted criteria and paths from the approved technical skills framework
    And the Technical Team has agreed them by consensus
    When the Talent pathway steward publishes them
    Then they are the published criteria
    And a readiness review is judged against them

  Scenario: A draft the team has not agreed is not published
    Given criteria and paths have been drafted
    And the Technical Team has not reached consensus on them
    When publication is asked for
    Then the draft is not published
    And the criteria stand as they were last published, or no criteria are published

  Scenario: A draft prepared with AI is not the criteria
    Given an AI agent has helped draft criteria or checked them for consistency with the skills framework
    When nobody answerable for them has agreed the draft
    Then the draft is not given as the published criteria

  Scenario: Criteria decide no transfer
    Given criteria and paths have been published
    And a member meets them
    When a Product Team or the Business Support Team has not selected the member
    Then the member does not move to another team
    And the criteria require no team to select the member

  Scenario: Criteria set no role and no base pay
    Given criteria and paths have been published
    When the roles and their base pay are determined
    Then the Management Team determines them
    And the criteria determine no role and no base pay rate
