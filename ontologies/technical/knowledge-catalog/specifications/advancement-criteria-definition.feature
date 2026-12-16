# id: tech:catalog/specification/advancement-criteria-definition
# status: accepted
# version: 1.0.0
# steward: tech:role/talent-pathway-steward
# capability: tech:capability/advancement-criteria-definition
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (the capability's description, mode and roles;
#          tech:journey/advancement-criteria-setting, accepted in approval round 4b),
#          ontologies/technical/domain-models/domain-map.md (Advancement & transfer pathways; Decisions from review, "Who decides a transfer?"),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 1 and 2)
# rules: tech:catalog/policy/transfer-needs-selection-by-the-receiving-team, mgmt:catalog/policy/published-roles-and-base-pay,
#        pt:catalog/invariant/consensus-not-voting
# The order "team agreement, then publication" rests on the journey (stages 4 and 5) and the entry's Exceptions. Who agrees the
# criteria, the invitation of views and the read of the role and pay framework rest on the steward survey decisions.
# Open register (ontologies/management/domain-models/reviews/open-register/FINAL-SET.md, tech-059 and tech-063):
# a draft that does not match the published role and pay framework is not published; the agreed criteria are
# reported by Advancement and transfer reporting (no member names) and also sent to Talent acquisition's frameworks.
# Not covered, because undecided: where the criteria are published and who may read them; whether
# transfer has criteria of its own; what happens to findings resting on earlier criteria.
# See Open questions in capabilities/advancement-criteria-definition.md.
Feature: Advancement criteria definition

  Scenario: Criteria agreed by the team are published
    Given the Talent pathway steward has drafted criteria and paths from the approved technical skills framework
    And the views of Product Teams and the Business Support Team have been invited
    And the published role and pay framework has been read
    And the Technical Team has agreed them by consensus
    When the Talent pathway steward publishes them
    Then they are the published criteria
    And a readiness review is judged against them
    And the Management Team has not been asked to approve them

  Scenario: Views of selecting teams are invited before the team agrees
    Given criteria and paths have been drafted
    When the Technical Team is to agree them
    Then the views of Product Teams and the Business Support Team have been invited first
    And the views given are an input to the team's agreement and decide nothing

  Scenario: Criteria are not published before the role and pay framework is published
    Given criteria and paths have been drafted and agreed by the Technical Team
    And the Management Team has not published its role and pay framework
    When publication is asked for
    Then the criteria are not published
    And drafting the criteria did not wait for the role and pay framework

  Scenario: Criteria that do not match the published role and pay framework are not published
    Given criteria and paths have been drafted and agreed by the Technical Team
    And the published role and pay framework has been read
    And the criteria do not match it
    When publication is asked for
    Then the criteria are not published
    And no advancement is decided on them
    And the Technical Team revises the criteria, or sends a request to the Management Team in the next advancement and transfer report
    And the role and pay framework stays as the Management Team published it

  Scenario: A request for a role that is missing goes to the Management Team
    Given the criteria need a role that the published role and pay framework does not have
    When the Technical Team asks for the role
    Then the request goes to Talent acquisition and the Management Team decides
    And the request does not travel only in the Technical Team's advancement and transfer report

  Scenario: Agreed criteria are reported without member names
    Given the Technical Team has agreed and published criteria and paths
    When the next advancement and transfer report is made
    Then the Management Team is told of the agreed criteria
    And the report is also sent to Talent acquisition's role and pay frameworks
    And the report names no member

  Scenario: A draft the team has not agreed is not published
    Given criteria and paths have been drafted
    And the Technical Team has not reached consensus on them
    When publication is asked for
    Then the draft is not published
    And the criteria stand as they were last published, or no criteria are published

  @proposed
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
