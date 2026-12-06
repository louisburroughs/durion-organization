# id: tech:catalog/specification/agent-framework-evaluation
# status: draft
# steward: TBD
# capability: tech:capability/agent-framework-evaluation
# sources: ontologies/technical/domain-models/domain-map.md (Automation & agent tooling; purpose rules
#          "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Security,
#          identity & compliance"),
#          ontologies/technical/domain-models/journey-map.md (Recommending an agent framework or automation tool),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions,
#        tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
# Not covered, because undecided: what a candidate is evaluated against; whether a trial waits for the
# vendor, licence and security checks of stage 2; which data may be used in a trial; where the reasons for not
# recommending are published; whether demonstrating to teams is done here or in Adoption support.
# See Open questions in capabilities/agent-framework-evaluation.md.
Feature: Agent framework evaluation

  Scenario: A candidate is trialled in a tools-development sandbox and judged by the Agent tooling engineer
    Given a candidate agent framework has been brought forward for evaluation
    And a tools-development sandbox is available for the trial
    When the candidate is trialled and compared
    Then the trial runs in the Technical Team's tools-development sandbox and not in production
    And the framework evaluation records the Agent tooling engineer's judgement of the candidate's fit for teams

  Scenario: A comparison prepared with AI is not an evaluation until a person has judged it
    Given trials and comparisons of a candidate automation tool have been prepared with AI
    And the Agent tooling engineer has not judged the candidate's fit for teams
    When the framework evaluation is asked for
    Then no framework evaluation stands for the candidate

  Scenario: A candidate judged unfit is recorded with the reasons
    Given the Agent tooling engineer has judged that a candidate agent framework does not fit teams
    When the judgement is recorded
    Then the framework evaluation keeps the reasons for the judgement
    And the candidate is not entered as a recommendation

  Scenario: A favourable evaluation binds no team and is not itself a recommendation
    Given the Agent tooling engineer has judged that a candidate agent framework fits teams
    When a Product Team learns of the framework evaluation
    Then the Product Team is not required to adopt the framework
    And the framework becomes a recommendation only when it is entered in the recommendation and adoption register

  Scenario: Evaluating buys nothing and makes no licence or security judgement
    Given a candidate automation tool would need a vendor contract to be used
    When the candidate is evaluated
    Then nothing is bought, no vendor is selected and no contract is held as part of the evaluation
    And no judgement on the licence or on the vendor's security is made in the evaluation
