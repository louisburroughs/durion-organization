# id: pt:catalog/specification/key-dependency-tracking
# status: accepted
# version: 1.0.0
# steward: pt:role/continuity-steward
# capability: pt:capability/key-dependency-tracking
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# rules: pt:catalog/policy/team-manages-its-own-key-person-dependency, pt:catalog/policy/team-keeps-its-own-tmlu-records
# sources: ontologies/product-team/domain-models/domain-map.md (Decisions from review: "Who holds the company-wide view of
#          key-person dependency?" Nobody centrally; each team manages its own);
#          ontologies/management/domain-models/domain-map.md (Decisions from review: break-glass access is held by the
#          Management Team, in Workplace technology & support);
#          ontologies/product-team/domain-models/journey-map.md ("Reducing a key-person dependency");
#          ontologies/product-team/knowledge-graph/graph.yaml (candidate capability and its mode);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 11)
# Not specified because undecided: what the Portfolio steward is given in a rebuild and how it reaches Product portfolio
#          management; who agrees findings when nobody holds the Continuity steward role; what makes an account critical and when a
#          dependency threatens support of the product; whether the team agrees findings by consensus; how the critical
#          accounts reach break-glass custody and how the continuity risk reaches Enterprise risk; vendor dependencies.
Feature: Key dependency tracking
  Managing the team's own key-person dependency: identifying where the product's operation, knowledge or critical access
  rests with a single holder, and reducing those dependencies before they threaten support of the product.

  @proposed
  Scenario: A single-holder dependency is identified and agreed
    Given the team's record of who holds which responsibility
    And the product's production accounts and provider access
    When the key dependency findings are prepared
    Then each place where the product's operation, knowledge or critical access rests with a single holder is listed
    And each finding carries a proposed remedy
    And the findings stand once the Continuity steward has agreed them

  @proposed
  Scenario: Findings the Continuity steward has not agreed do not stand
    Given key dependency findings have been prepared
    When the Continuity steward does not agree a finding or its remedy
    Then that finding is not one of the team's key dependencies
    And no remedy is started on it

  Scenario: The team manages its own key-person dependency
    Given a Product Team with agreed key dependency findings
    When the team's key-person dependency is looked for
    Then it is found with the team, in Product succession & continuity
    And no company-wide view of key-person dependency is held anywhere else

  Scenario: Emergency access to a critical account is not held by the team's tracking
    Given an agreed finding that a critical account rests with a single holder
    When emergency access to that account is needed because the holder is unavailable
    Then the emergency access is held by the Management Team, in Workplace technology & support
    And Key dependency tracking holds and uses no emergency access

  Scenario: A dependency is reduced when it is shared or documented and cover is in place
    Given an agreed finding with an agreed remedy
    And the responsibility has been shared in Responsibilities & TMLUs or the knowledge has been documented
    And cover is in place
    When the Continuity steward agrees that the remedy has been carried out
    Then the dependency is recorded as reduced
    And Key dependency tracking has reallocated no responsibility, changed no TMLU and changed no access

  Scenario: A team that has lost most of its people is still spoken for
    Given the team has lost most of its people
    When the team's side is needed in assessing its key dependencies
    Then the remaining members speak for the team
    And if none remain, the role in Product portfolio management that holds the rebuild speaks for it, with the people arranged as cover
