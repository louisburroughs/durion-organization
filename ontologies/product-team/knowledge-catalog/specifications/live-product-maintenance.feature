# id: pt:catalog/specification/live-product-maintenance
# status: accepted
# version: 1.0.0
# steward: pt:role/product-engineer
# capability: pt:capability/live-product-maintenance
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/business-support/domain-models/journey-map.md; bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything; bss:catalog/contract/records-disposal; ontologies/product-team/domain-models/decisions-steward-survey.md (Finance other 18); ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 7); ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-039, pt-054); R-08 and L4-26 (cited on scenario 4)
# Roles are from the Product Team graph (accepted, approval round 4a). No periods, times or thresholds are stated because none is recorded.
# The Product engineer's approval before DevOps rests on Product Development 7.
# Decided 9 December 2026 (open register, bss-039): disposal of product records sits in Backup and restore operation, not here.
# Decided 9 December 2026 (open register, pt-054): this capability passes the model change notice.
# Not specified because undecided: how a defect is triaged against planned work.
Feature: Live product maintenance
  Keeping the released product healthy by fixing defects, applying patches and
  upgrading its dependencies.

  Scenario: A change to the live product stands only once the Product engineer has approved it
    Given a fix, patch or dependency upgrade for the released product has been drafted
    And the Product engineer has not approved it
    Then the released product is unchanged by the draft
    When the Product engineer approves the change
    And its automated tests pass
    Then the change is passed to DevOps as a release

  # Graph edge to DevOps ("deployment of the fixes and upgrades"); context map, "Product engineering | DevOps | releases".
  Scenario: Fixes and upgrades are deployed in DevOps, not here
    Given the Product engineer has approved a change to the live product
    When the change is to reach production
    Then it is deployed through Release deployment in DevOps
    And Live product maintenance deploys nothing itself

  # Product Team decisions-steward-survey.md, Finance other 18: a model change notice goes to Product engineering,
  # which passes it to Purchasing & outside services and SRE inside the team. Confirmed (open register, pt-054).
  Scenario: A model change notice is passed on to Purchasing & outside services and SRE
    Given Automation & agent tooling has sent a notice that an AI model the product depends on changes or is ending
    When the notice reaches Product engineering
    Then Product engineering passes it on to Purchasing & outside services
    And Product engineering passes it on to SRE

  # R-08 (The Board, 11 December 2026): provider notices are received by task. L4-26: the notice is addressed to Product engineering; the team's purchasing coordinator acts on the vendor account.
  Scenario: A model provider's notice is received by task
    Given Automation & agent tooling has sent a notice about an AI model provider the product depends on
    When the notice is a model change or end of support that affects the product's model integration
    Then the Product engineer receives it
    When the notice is a provider exit that touches the team's vendor account
    Then it is for the Team purchasing coordinator, with the Site reliability engineer contributing

  # FINAL-SET.md (bss-039): Backup and restore operation disposes of product records held in production, including backups.
  Scenario: Records the product holds are not disposed of here
    Given records the product holds in production have reached the end of their retention period
    When their disposal is carried out
    Then it is carried out in Backup and restore operation in DevOps
    And Live product maintenance disposes of no record
