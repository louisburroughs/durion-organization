# id: tech:catalog/specification/product-ontology-guideline-drafting
# status: accepted
# version: 1.0.0
# steward: tech:role/ontology-methodologist
# capability: tech:capability/product-ontology-guideline-drafting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/journey-map.md (Revising the product-ontology guidelines, trigger and stage 2),
#          ontologies/technical/domain-models/domain-map.md (purpose; Decisions from review on standards),
#          guidelines/product-ontology/README.md (Standards approves; Established and Proposed tags; rules 5 and 6),
#          CLAUDE.md (Product ontology guidelines: source of wording; no upgrade to Established without a recorded decision),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 4)
# decisions: ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 15): Product Teams' ontology stewards
#          are heard before a guideline change goes to Standards, through the Technical Team's proposal, which
#          tech:capability/standards-proposal-drafting assembles and submits (Product Ontology 18; Shared Operations 2; tech2-034);
#          drafting hands over before that hearing, so no scenario here covers it.
# rules: tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies (points 1 to 3)
# "Guideline change" is a proposed name.
# decisions (cont.): ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-046): a change Standards
#          returned may be redrafted as a new version through the same route, answering each recorded reason; no limit.
# A guideline's retirement is drafted here as a change whose content is withdrawal (second confirmation cycle, 10 December 2026, Q-126); the existing scenarios cover it, so no scenario is added.
# See Open questions in capabilities/product-ontology-guideline-drafting.md.
Feature: Product-ontology guideline drafting

  Scenario: An approved guideline change goes forward for approval as a standard
    Given a recorded decision, a method change, practice assessment findings or a team's request calls for a new or changed product-ontology rule
    And an AI agent has drafted a guideline change in which every rule cites the operating model or a recorded decision as its source
    When the Ontology methodologist approves the guideline change
    Then it is put forward for approval as a standard
    And every rule in it is tagged Proposed

  Scenario: A drafted guideline change that is not approved goes nowhere
    Given an AI agent has drafted a guideline change
    When the Ontology methodologist declines it, or has not yet approved it
    Then it is not put forward for approval as a standard
    And the guidelines in force are unchanged

  Scenario: A rule with no source is not put forward
    Given a drafted guideline change holds a rule whose wording comes from neither the operating model nor a recorded decision
    When the guideline change is put to the Ontology methodologist
    Then that rule is not put forward
    And it is raised as an open question

  Scenario: Drafting makes no rule Established or binding
    Given a guideline change has been put forward for approval as a standard
    When Standards has not approved it and no decision is recorded
    Then no rule in it is tagged Established
    And no Product Team is bound by it

  Scenario: Drafting changes nothing in a team's ontology
    Given an approved guideline change would require a Product Team to change its ontology
    When the change is drafted and put forward
    Then nothing in that team's ontology is changed by the Technical Team
    And the team stays accountable for bringing its own ontology into line or asking Standards for an exception

  Scenario: An approved guideline change goes to Technical standards for submission
    Given the Ontology methodologist has approved a guideline change
    When the guideline change is put forward
    Then it is handed to Technical standards
    And Technical standards submits it to Standards
    And drafting submits nothing to Standards itself

  Scenario: A returned guideline change goes forward again only with an answer to each reason
    Given Standards has left a guideline change Proposed with its recorded reasons
    When the change is redrafted as a new version and put forward again
    Then it goes through the same route as a first change
    And it is put forward only if it says how it answers each of Standards' recorded reasons
    And the returned version stays on record as returned
