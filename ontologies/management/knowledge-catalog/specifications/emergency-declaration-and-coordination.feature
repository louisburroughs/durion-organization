# id: mgmt:catalog/specification/emergency-declaration-and-coordination
# status: draft
# steward: TBD
# capability: mgmt:capability/emergency-declaration-and-coordination
# sources: ontologies/management/domain-models/domain-map.md (Risk & Compliance, Enterprise risk; Decisions from
#          review on declaring emergencies, emergency communications and break-glass access),
#          ontologies/management/domain-models/context-map.md (section 1, Enterprise risk to Brand & corporate
#          communications; section 3, the teams' emergency referral rows),
#          ontologies/management/domain-models/journey-map.md (mgmt:journey/insurance-claim, stage 1;
#          mgmt:journey/cross-team-emergency),
#          ontologies/management/knowledge-graph/graph.yaml (candidate),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 1),
#          ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 2)
# rules: mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk,
#        mgmt:catalog/policy/outside-communications-in-the-corporations-name
# Not covered, because undecided: the criteria for declaring; who takes a binding decision when an emergency
# touches both the CEO's and the CTO's domain; what the binding decisions may cover beyond their duration;
# where the review afterwards sits; what a notice of a loss must hold.
# See Open questions in capabilities/emergency-declaration-and-coordination.md.
Feature: Emergency declaration and coordination

  Scenario: A referred incident is declared an emergency and coordinated in Enterprise risk
    Given a team has referred an incident that crosses teams or cannot wait for consensus
    When a person in the Management Team declares the emergency
    Then the declared emergency is recorded in Enterprise risk
    And the team that referred the incident is told that the emergency is declared and coordinated from Enterprise risk
    And Brand & corporate communications is told that an emergency is declared

  Scenario: A referred incident that is not declared an emergency stays with its team
    Given a team has referred an incident to the Management Team
    When the incident is not declared an emergency
    Then no declared emergency is recorded
    And the incident stays with the team that handles it below the level of a declared emergency

  Scenario: A loss from a declared emergency that may be insured is made known for the insurance programme
    Given an emergency is declared and recorded in Enterprise risk
    When the emergency brings a loss or incident that may be covered by insurance
    Then notice of the loss or incident is given to the Enterprise risk officer
    And whether the insurer is notified is decided in Insurance programme management, not here

  Scenario: What Durion says outside during a declared emergency is approved in Brand & corporate communications
    Given an emergency is declared and recorded in Enterprise risk
    When something is to be said outside about the emergency
    Then it is coordinated and approved in Brand & corporate communications
    And no outside message is approved in Enterprise risk

  Scenario: Binding decisions taken during a declared emergency are recorded with it
    Given an emergency is declared and recorded in Enterprise risk
    When a person makes a binding decision in coordinating the response
    Then the binding decision is recorded with the declared emergency
    And the teams it binds are told of it
