# id: tech:catalog/specification/build-or-buy-evaluation
# status: accepted
# version: 1.0.0
# steward: tech:role/sourcing-analyst
# capability: tech:capability/build-or-buy-evaluation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Component sourcing (build or buy); purpose,
#          "Demonstrate, don't police"),
#          ontologies/technical/domain-models/context-map.md (Component sourcing to Reusable frameworks &
#          components, "sourced or built components"),
#          ontologies/technical/domain-models/journey-map.md (Deciding to build or buy a technical component),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate roles and mode),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 7, 8 and 13),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 15;
#          Procurement Advisory 4),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L4),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-044, mgmt-055),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-073),
#          ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-032)
# rules: mgmt:catalog/policy/corporate-buying-sits-in-procurement,
#        tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement,
#        tech:catalog/policy/one-standard-billing-service-for-every-product
# Not covered, because undecided: whether the outcome is a decision or a recommendation that needs agreement
# elsewhere when money is spent; what the options are weighed against.
# See Open questions in capabilities/build-or-buy-evaluation.md.
Feature: Build-or-buy evaluation

  Scenario: The Sourcing analyst decides whether a technical component is sourced or built
    Given a need for a technical component is stated
    And the options to source and to build have been compared, with the Component maintainer's estimate of build and upkeep effort and the Reference architect's view of fit with the reference architectures
    When the Sourcing analyst decides whether the component is to be sourced or built
    Then the build-or-buy outcome is recorded in Component sourcing with the options compared
    And the outcome is known in Reusable frameworks & components, where the sourced or built component is to go

  @proposed
  Scenario: A comparison of options is not an outcome until the Sourcing analyst has decided
    Given a comparison of the options has been prepared with AI
    When the Sourcing analyst has not decided
    Then no build-or-buy outcome stands
    And nothing is sourced or built on the comparison

  Scenario: Evaluating buys nothing and holds no contract
    Given a build-or-buy outcome says the component is to be sourced
    When the component is bought or a contract for it is made
    Then nothing is bought and no contract is drafted, signed or held in Component sourcing

  Scenario: Licence advice is an input to the decision
    Given Business Support has given licence advice on an option to source
    And the advice is recorded in Business Support's licence clearance record
    When the Sourcing analyst decides whether the component is to be sourced or built
    Then the decision takes the recorded licence advice into account

  Scenario: A withdrawn outcome stops pending intake and starts a review without removal
    Given a build-or-buy outcome stands for a component
    And the component is awaiting intake, or is already in the maintained reusable set
    When the Sourcing analyst withdraws the outcome
    Then pending intake of the component stops
    And a review of the component already in the set starts
    And Build-or-buy evaluation holds that review and re-evaluates the components in the maintained set that rest on the withdrawn outcome
    And nothing is removed from the set automatically

  Scenario: A watch finding triggers a review and a changed recommendation is approved here
    Given Recommended component watch reports a finding on a recommended component, including a vendor failure or an unmet requirement
    When the Sourcing analyst reviews the recommendation
    Then a changed recommendation stands only once the Sourcing analyst approves it here
    And the watch itself changes no recommendation

  Scenario: A returned recommendation is confirmed again or replaced here
    Given the recommended vendor for a component every product depends on has been returned from Procurement because it failed the supplier risk assessment, the exit plan or the vendor security and privacy check
    And the recommendation stands as "returned: checks failed"
    When the Sourcing analyst confirms the same vendor once the failure is remedied, or approves a changed recommendation
    Then the outcome goes back to Procurement on the existing selection row
    And the vendor checks start again
    And another vendor suggested in Procurement is only a candidate for evaluation, which the Sourcing analyst decides whether to take up

  Scenario: A vendor returned because terms were not agreed is handled the same way
    Given the recommended vendor passed the vendor checks but will not sign on acceptable terms
    And "returned: terms not agreed" has been recorded in Procurement and the recommendation stands as "returned"
    When the Sourcing analyst confirms the same vendor or approves a changed recommendation
    Then the outcome goes back to Procurement on the existing selection row

  Scenario: A build-or-buy outcome obliges no Product Team to adopt the component
    Given a build-or-buy outcome is recorded for a component
    And the component is not required by a standard the Management Team's Standards subdomain has approved
    When a Product Team chooses a different component for its own product
    Then the Product Team's choice stands
    And the build-or-buy outcome is unchanged

  Scenario: A component for shared use is bought in Procurement
    Given a build-or-buy outcome says a component used across teams is to be sourced
    When the component is to be bought
    Then it is bought, and its contract held, in the Management Team's Procurement
    And nothing is bought in Component sourcing

  Scenario: A team reaches build-or-buy evaluation by service request
    Given a Product Team or Business Support needs a technical component weighed
    When it sends a service request for an evaluation
    Then the evaluation is made in Component sourcing
    And the outcome obliges the team to nothing

  Scenario: Building the billing service is not weighed
    Given the component need is the standard billing service
    When the options are compared
    Then only bought products are compared
    And no option to build the billing service is weighed
