# id: tech:catalog/specification/pipeline-tooling-provision
# status: accepted
# version: 1.0.0
# steward: tech:role/pipeline-tooling-engineer
# capability: tech:capability/pipeline-tooling-provision
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (purpose, "Practices and tooling, not execution" and
#          "Demonstrate, don't police"; CI/CD practices & pipeline tooling; Scope decisions, "DevOps, CI/CD &
#          reliability" and "Production operations"),
#          ontologies/technical/domain-models/context-map.md (open host service to Product Teams; "CI/CD practices &
#          pipeline tooling | pipeline tooling, CI checks | Out to the team"),
#          ontologies/technical/domain-models/journey-map.md (Developing and releasing pipeline tooling, stage 3),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and its reason),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 4)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions
# Not covered, because undecided: how needs, experiment results and sandboxes travel between this subdomain and the
# Experimentation & Innovation and Architecture & Standards domains; whether a check for an approved standard may be
# made mandatory in team pipelines.
# See Open questions in capabilities/pipeline-tooling-provision.md.
Feature: Pipeline tooling provision

  Scenario: An approved release of pipeline tooling is available to every Product Team
    Given a release of pipeline tooling and its practice has been built and tested in a tools-development sandbox
    And a Pipeline tooling engineer other than its builder has approved the release
    When the release is made available
    Then every Product Team can take the release into the pipeline it runs itself
    And the release says which practice it carries out

  Scenario: A release is approved by a Pipeline tooling engineer other than its builder
    Given a release of pipeline tooling has been built by a Pipeline tooling engineer
    When that same engineer is asked to approve it
    Then the approval is declined and the release is available to no Product Team
    And the release waits for approval by another Pipeline tooling engineer

  Scenario: A release reaches the teams directly, versioned, without waiting for validation or packaging
    Given a release of pipeline tooling has been approved by a Pipeline tooling engineer other than its builder
    And it carries a Semantic Versioning version number
    When the release is made available
    Then CI/CD practices & pipeline tooling offers it directly to the Product Teams' DevOps on the row "pipeline tooling, CI checks"
    And it does not wait for validation beyond the originating team or for packaging in Packaging & dissemination

  Scenario: A release without a version number is not made available
    Given a release of pipeline tooling has been approved
    And it carries no Semantic Versioning version number
    When it is to be made available
    Then it is available to no Product Team until it is versioned

  @proposed
  Scenario: Tooling drafted with AI help reaches no team until a person approves it
    Given a release of pipeline tooling has been drafted with AI help
    When the Pipeline tooling engineer has not approved it, or has declined it
    Then the release is available to no Product Team
    And no team is told to take it up

  Scenario: Pipeline tooling is built and tested only in a tools-development sandbox
    Given a tooling need or a better pipeline practice has been named
    When the tooling for it is built and tested
    Then it is built and tested in one of the Technical Team's tools-development sandboxes, kept separate from production
    And nothing is built, tested or run in production or in a Product Team's product

  Scenario: The Technical Team provides the tooling and each team runs it
    Given a release of pipeline tooling is available
    When a Product Team takes it up
    Then the team's DevOps runs it in the pipeline the team operates
    And the Technical Team runs no team's pipeline and deploys nothing for a team
    And taking up the release is the team's own choice; no team is bound by it

  Scenario: Making a release available records no recommendation
    Given a release of pipeline tooling has been made available
    When it is asked whether the Technical Team has recommended it or which teams adopted it
    Then the answer comes only from the one recommendation and adoption register
    And making the release available recorded nothing in that register
