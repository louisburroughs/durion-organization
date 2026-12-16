# id: tech:catalog/specification/monitoring-tooling-provision
# status: accepted
# version: 1.0.0
# steward: tech:role/observability-tooling-engineer
# capability: tech:capability/monitoring-tooling-provision
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Reliability & observability practices; purpose
#          "Demonstrate, don't police"; scope decisions "DevOps, CI/CD & reliability" and "Production operations";
#          Decisions from review "Who approves technical standards?", "How far do legal holds and the retention
#          schedule reach?"),
#          ontologies/technical/domain-models/context-map.md (Product Teams, "observability practices & tooling";
#          open host service),
#          ontologies/technical/domain-models/journey-map.md (Providing agent action trail tooling, stage 3;
#          Providing monitoring and observability tooling, stages 2 and 3),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Not covered, because undecided: what is fitted for an agent's trail beyond offering an approved version; a team's monitoring need; what the approval checks;
# personal data in what the tooling captures; retiring tooling. See Open questions in
# capabilities/monitoring-tooling-provision.md.
# Guarantee 10 (a security-relevant finding goes once to Security operations & incident response) has a scenario
# from the third open register (tech3-012); what counts as security-relevant is P-14 (bss3-061), Business Support's
# policy content, accepted by The Board on 10 December 2026 and still draft.
Feature: Monitoring tooling provision

  @proposed
  Scenario: A version of the monitoring tooling is offered only once the Observability tooling engineer has approved it
    Given a version of the monitoring tooling has been built with AI
    When the Observability tooling engineer approves the version
    Then the version is offered to every Product Team's SRE

  @proposed
  Scenario: A built version that is not approved, or is declined, is offered to no team
    Given a version of the monitoring tooling has been built
    When the Observability tooling engineer has not approved it, or declines it
    Then the version is offered to no Product Team
    And the versions of the monitoring tooling already offered are unchanged

  Scenario: The Product Team installs and operates the tooling; the Technical Team runs nothing
    Given a version of the monitoring tooling is offered
    When a Product Team takes it up for its product
    Then the team's Site reliability engineer installs and operates it
    And the Technical Team installs nothing in the product, monitors no product and handles no incident

  Scenario: The team holding an agent's logs carries out the retention schedule and legal holds
    Given a Product Team keeps its agent's action trail with tooling fitted to the monitoring tooling
    When the retention schedule or a legal hold reaches the agent's logs
    Then the Product Team holding the logs carries out the rules that Records management & retention sets
    And the Technical Team sets no retention period and disposes of no agent log

  Scenario: Offered monitoring tooling binds no team
    Given a version of the monitoring tooling is offered
    When a Product Team chooses not to use it
    Then the team is not required to use it
    And only a standard approved in the Management Team's Standards subdomain would bind the team

  Scenario: A security-relevant finding about offered tooling goes once to Security operations
    Given a version of the monitoring tooling is offered
    And a fault is found in it that exposes or could expose data or secrets, lets a person or agent act beyond its permissions, bypasses a login, permission or logging control, or matches a published vulnerability
    When the finding is recorded
    Then it is sent once, from Reliability & observability practices, to Security operations & incident response for vulnerability tracking
    And it carries no personal data and no run-time security events
    And the warning to the tooling's adopters does not repeat the security notice

  Scenario: A doubtful finding is sent
    Given a fault is found in an offered version of the monitoring tooling
    And it is not clear whether the fault is security-relevant
    When the finding is recorded
    Then it is sent once to Security operations & incident response for vulnerability tracking
