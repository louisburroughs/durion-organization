# id: tech:catalog/specification/pipeline-tooling-provision
# status: draft
# steward: TBD
# capability: tech:capability/pipeline-tooling-provision
# sources: ontologies/technical/domain-models/domain-map.md (purpose, "Practices and tooling, not execution" and
#          "Demonstrate, don't police"; CI/CD practices & pipeline tooling; Scope decisions, "DevOps, CI/CD &
#          reliability" and "Production operations"),
#          ontologies/technical/domain-models/context-map.md (open host service to Product Teams; "CI/CD practices &
#          pipeline tooling | pipeline tooling, CI checks | Out to the team"),
#          ontologies/technical/domain-models/journey-map.md (Developing and releasing pipeline tooling, stage 3),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and its reason)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions
# Not covered, because undecided: the release and versioning practice for pipeline tooling, and whether a release
# waits for validation beyond the originating team and for packaging; how needs, experiment results and the built
# release travel between this subdomain and the Experimentation & Innovation and Architecture & Standards domains;
# which role approves a release; whether a check for an approved standard may be made mandatory in team pipelines.
# See Open questions in capabilities/pipeline-tooling-provision.md.
Feature: Pipeline tooling provision

  Scenario: An approved release of pipeline tooling is available to every Product Team
    Given a release of pipeline tooling and its practice has been built and tested in a tools-development sandbox
    And the Pipeline tooling engineer has approved the release
    When the release is made available
    Then every Product Team can take the release into the pipeline it runs itself
    And the release says which practice it carries out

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
