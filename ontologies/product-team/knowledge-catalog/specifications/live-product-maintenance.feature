# id: pt:catalog/specification/live-product-maintenance
# status: draft
# steward: TBD
# capability: pt:capability/live-product-maintenance
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/context-map.md; ontologies/business-support/domain-models/journey-map.md; bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything; bss:catalog/contract/records-disposal; ontologies/product-team/domain-models/decisions-steward-survey.md (Finance other 18)
# Roles are candidates from the Product Team graph. No periods, times or thresholds are stated because none is recorded.
# The Product engineer's approval rests on the graph's candidate mode (AI-led and human-approved) and its reason.
# Not specified because undecided: which Product Team capability disposes of records a product holds; how the
#          schedule, a hold or the disposal method reaches the team; what evidence of disposal is returned;
#          how a defect is triaged against planned work.
Feature: Live product maintenance
  Keeping the released product healthy by fixing defects, applying patches and
  upgrading its dependencies.

  Scenario: A change to the live product stands only once the Product engineer has approved it
    Given a fix, patch or dependency upgrade for the released product has been drafted
    And the Product engineer has not approved it
    Then the released product is unchanged by the draft
    When the Product engineer approves the change
    Then the change is passed to DevOps as a release

  # Graph edge to DevOps ("deployment of the fixes and upgrades"); context map, "Product engineering | DevOps | releases".
  Scenario: Fixes and upgrades are deployed in DevOps, not here
    Given the Product engineer has approved a change to the live product
    When the change is to reach production
    Then it is deployed through Release deployment in DevOps
    And Live product maintenance deploys nothing itself

  # Product Team decisions-steward-survey.md, Finance other 18: a model change notice goes to Product engineering,
  # which passes it to Purchasing & outside services and SRE inside the team.
  Scenario: A model change notice is passed on to Purchasing & outside services and SRE
    Given Automation & agent tooling has sent a notice that an AI model the product depends on changes or is ending
    When the notice reaches Product engineering
    Then Product engineering passes it on to Purchasing & outside services
    And Product engineering passes it on to SRE

  # Journey bss:journey/retention-and-disposal-cycle, stage 5. Rule: bss policies/retention-schedule-and-legal-holds-reach-everything.
  Scenario: Records the product holds are disposed of only once their published period has passed and no hold covers them
    Given the retention schedule publishes a period for a kind of record the product holds
    And that period has passed for the records
    And no legal hold covers them
    When the Product engineer approves their disposal
    Then the records are disposed of in the product

  Scenario: A legal hold keeps records the product holds
    Given a legal hold covers records the product holds
    When their disposal is considered
    Then the records are kept while the hold applies

  # bss:catalog/contract/records-disposal, scenario "Nothing is disposed of on an assumed period".
  Scenario: Nothing the product holds is disposed of on an assumed period
    Given the retention schedule publishes no period for a kind of record the product holds
    When disposal of those records is considered
    Then nothing is disposed of
    And the need for a period is raised with Records management & retention
