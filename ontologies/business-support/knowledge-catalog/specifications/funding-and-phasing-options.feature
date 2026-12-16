# id: bss:catalog/specification/funding-and-phasing-options
# status: accepted
# version: 1.0.0
# steward: bss:role/pricing-and-budget-advisor
# capability: bss:capability/funding-and-phasing-options
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/domain-models/domain-map.md (Financial Advisory; scope decision "Funding"),
#          ontologies/business-support/domain-models/context-map.md (Financial Advisory -> Product Teams),
#          ontologies/business-support/knowledge-graph/graph.yaml (candidate capability and roles),
#          mgmt:rag/organizational-operating-model (section 09; evidence, a working draft),
#          mgmt:catalog/contract/capital-allocation (guarantee 5), mgmt:catalog/contract/funding-envelope-accounting (guarantee 5),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-053),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-023),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-01),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-046, C-08, P-36, P-37)
# rules: bss:catalog/policy/alternatives-when-a-plan-does-not-fit, bss:catalog/policy/financial-advice-is-advisory,
#        pt:catalog/invariant/consensus-not-voting
# Roles named here are accepted roles (approval round 4a). Scenarios cover only what recorded sources settle.
# Before a first operating budget, "its budget" means the product's funding envelope (fourth open register,
# bss4-046; P-01). How the envelope reaches this subdomain is still open (capability entry, open question 4).
Feature: Funding and phasing options
  Works out funding, phasing or lower-cost alternatives when a team's plan does not fit its budget,
  or, before its first operating budget, its funding envelope, so the team has a viable path forward.
  The team chooses; the alternatives never become approval.

  Background:
    Given a Product Team with a plan that does not fit its budget, or, before its first operating budget, its funding envelope
    And the Team finance steward has stated the plan and the shortfall

  Scenario: A plan that does not fit leads to alternatives, not a refusal
    When the team asks the Business Support Team for a way forward
    Then the Pricing and budget advisor sets out funding, phasing or lower-cost alternatives
    And the alternatives are handed to the team as advice
    And the choice among them stays with the team

  Scenario: The team decides, whatever alternatives are set out
    Given the team has received the alternatives
    When the team decides by consensus to take one of them, to take none, or to do something else
    Then the team's decision stands
    And no approval from the Business Support Team is needed for the decision

  Scenario: An alternative never sets or changes a funding envelope
    Given the team's product has a funding envelope set in the Management Team's capital allocation
    When the Pricing and budget advisor sets out the alternatives
    Then the funding envelope stays as it was set
    And no alternative is presented as a funding decision of the Management Team

  # Open register bss-053 (9 December 2026).
  Scenario: Without product results or a forecast, partial advice still goes out
    Given the team has shared no product results and no forecast with its request
    When the Pricing and budget advisor sets out the alternatives
    Then the team receives partial advice on the effect on its budget alone
    And the advice names the missing inputs
    And the choice among the alternatives stays with the team

  # Open register 2, bss2-023 (10 December 2026); Product Team decisions, Finance 9.
  Scenario: When no alternative fits, the advice says so and names what is missing
    Given no funding, phasing or lower-cost alternative makes the plan fit
    When the Pricing and budget advisor completes the advice
    Then the team receives advice stating that no option fits
    And the advice names what is missing: the remaining shortfall, or the inputs, funding or scope it lacked
    And the advice names a separate funding request to Product portfolio management as the route for more funding
    And nothing is refused
    And the team decides by its own consensus what to do next

  # Fourth open register, bss4-046 (11 December 2026); P-01; open register 2, bss2-023.
  Scenario: A new product's needs do not fit its funding envelope
    Given the product is newly authorized and the team has no operating budget yet
    And what the product needs does not fit its funding envelope
    When the team asks for alternatives
    Then the Pricing and budget advisor sets out funding, phasing or lower-cost alternatives against the funding envelope
    And the funding envelope stays as it was set
    And extra funding is named only as the team's own request to Product portfolio management
    And the choice among the alternatives stays with the team

  Scenario: The team is not charged for the alternatives
    When the team receives the alternatives
    Then no charge for them is made to the team
