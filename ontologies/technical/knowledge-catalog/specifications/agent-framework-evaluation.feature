# id: tech:catalog/specification/agent-framework-evaluation
# status: accepted
# version: 1.0.0
# steward: tech:role/agent-tooling-engineer
# capability: tech:capability/agent-framework-evaluation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Automation & agent tooling; purpose rules
#          "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Security,
#          identity & compliance"),
#          ontologies/technical/domain-models/journey-map.md (Recommending an agent framework or automation tool),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate mode and reason),
#          ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 9 and 12),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-52; P-78),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-046; tech4-047)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions,
#        tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
# Not covered, because undecided: what a candidate is evaluated against; where the reasons for not recommending are
# published. See Open questions in capabilities/agent-framework-evaluation.md.
Feature: Agent framework evaluation

  Scenario: The trial owner judges whether the licence allows evaluation use
    Given a candidate agent framework is to be trialled before the vendor, licence and security checks are done
    When the Agent tooling engineer, as the trial owner, reads the framework's licence
    Then the Agent tooling engineer judges whether it allows evaluation use without anyone signing for Durion
    And where the terms are unclear they go to Contract counsel in Contract support and no trial starts until the answer is back

  Scenario: Only allowed data (synthetic data, the team's own test accounts, public data that relates to no person, Durion's non-personal artifacts) go into a trial
    Given a candidate agent framework is being trialled in a tools-development sandbox
    When customer or personal data is offered for the trial
    Then the data does not go into the sandbox
    And the trial uses only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts

  Scenario: A candidate is trialled in a tools-development sandbox and judged by the Agent tooling engineer
    Given a candidate agent framework has been brought forward for evaluation
    And a tools-development sandbox is available for the trial
    When the candidate is trialled and compared
    Then the trial runs in the Technical Team's tools-development sandbox and not in production
    And the framework evaluation records the Agent tooling engineer's judgement of the candidate's fit for teams

  @proposed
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
    And no judgement on the licence for any use other than evaluation, or on the vendor's security, is made in the evaluation

  Scenario: A trial starts before the checks only where the licence allows evaluation use without signing
    Given a candidate agent framework has been brought forward and the stage 2 checks are not done
    And the framework's own licence allows evaluation use without anyone signing for Durion
    When a sandbox trial is asked for
    Then the trial may start in a tools-development sandbox
    And no customer data is used in it

  Scenario: A trial waits for licence clearance where the licence needs someone to sign for Durion
    Given a candidate agent framework's licence does not allow evaluation use without someone signing for Durion
    And licence clearance has not been given
    When a sandbox trial is asked for
    Then no trial starts

  Scenario: The recommendation is decided here and requires the checks
    Given the Agent tooling engineer has judged that a candidate agent framework fits teams
    And the vendor, licence and security checks of stage 2 are not all done
    When a recommendation is to be decided
    Then no recommendation is decided
    And once the checks are done, the recommendation is decided in Agent framework evaluation

  Scenario: Demonstration and adoption help are left to Adoption support
    Given a candidate agent framework has been recommended
    When teams are to be shown the framework and helped to adopt it
    Then Adoption support demonstrates it and helps them
    And Agent framework evaluation does not
