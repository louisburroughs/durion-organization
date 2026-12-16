# id: tech:catalog/specification/model-provider-watch
# status: accepted
# version: 1.0.0
# steward: tech:role/model-provider-watcher
# capability: tech:capability/model-provider-watch
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Automation & agent tooling; Decisions from review,
#          "Who watches the risk from AI agents and from the AI model providers they depend on?"; scope
#          decision "Production operations"),
#          ontologies/technical/domain-models/context-map.md (Product Teams, "Notice when an AI model provider
#          changes a model or ends support"),
#          ontologies/product-team/domain-models/context-map.md (Technical Team, Product engineering),
#          ontologies/technical/domain-models/journey-map.md (Notice of a model change or end of support),
#          ontologies/product-team/domain-models/journey-map.md (Exiting or replacing a team vendor),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 9),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance other 18),
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-08, tech4-086)
# rules: tech:catalog/policy/model-providers-watched-in-automation-agent-tooling
# Not covered, because undecided: the limits within which notice is given unattended; how soon a team is told and whether migration guidance is
# part of the notice; what follows a missed or false alert found at the review; receivers outside Product
# engineering; what happens when a provider's announcements cannot be read.
# See Open questions in capabilities/model-provider-watch.md.
Feature: Model provider watch

  Scenario: A team known to depend on a model is told when the provider announces that the model is ending
    Given an AI model provider has announced the end of support of a model
    And a Product Team is known to depend on that model
    When the provider's announcement is detected
    Then the Product Team is given a model change notice, in Product engineering
    And the notice says which model is affected and what the provider announced

  @proposed
  Scenario: Notice is given without waiting for a person, and the Model provider watcher reviews afterwards
    Given an AI model provider has announced a change to a model
    And a Product Team is known to depend on that model
    When the model change notice is given to the Product Team
    Then no person's approval was waited for
    And the Model provider watcher can review afterwards which announcements were detected and which notices were given

  Scenario: A notice changes nothing in a product and decides nothing for the team
    Given a Product Team has been given a model change notice
    When the Product Team considers the notice
    Then nothing in the product has been changed by the notice
    And whether to adapt the product, replace the model or exit the provider is decided by the Product Team

  Scenario: A notice does not replace the Product Team's own report of its agents' risk
    Given a Product Team has been given a model change notice
    When the risk of the Product Team's AI agents is reported to Enterprise risk
    Then the report is the Product Team's own
    And the model provider watch has reported no Product Team's agent risk in its place

  Scenario: The teams to tell are read from the products' shipped-component records
    Given an AI model provider has announced a change to a model
    And a Product Team records the AI models it depends on with the components it ships
    When the watch finds whom to tell
    Then it reads the products' shipped-component records
    And it does not read model dependencies from the one register of recommendations and adoptions

  Scenario: The notice goes to Product engineering, which passes it on inside the team
    Given a Product Team is known to depend on a model whose provider has announced its end of support
    When the model change notice is given
    Then it goes to Product engineering
    And passing it to Purchasing & outside services and SRE is the Product Team's own, inside the team

  Scenario Outline: The notice reaches the receiving role by task
    Given a Product Team is known to depend on a model from an AI model provider
    And the provider's announcement concerns <task>
    When the Model provider watcher's notice reaches the Product Team
    Then it is received by <receiver>

    Examples:
      | task                                                                 | receiver                                                                     |
      | a model change or end of support affecting the product's model integration | the Product engineer                                                   |
      | a provider exit that touches the team's vendor account               | the Team purchasing coordinator, with the Site reliability engineer contributing |
