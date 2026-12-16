# id: bss:catalog/specification/vendor-performance-review-guidance
# status: accepted
# version: 1.0.0
# steward: bss:role/vendor-relationship-advisor
# capability: bss:capability/vendor-performance-review-guidance
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability's description, mode reason and role edges),
#          ontologies/business-support/domain-models/domain-map.md (Procurement Advisory; scope decisions "Procurement" and
#          "Funding"; Decisions from review, "Who buys, and who advises?"),
#          ontologies/business-support/domain-models/journey-map.md (bss:journey/external-training-programme-adoption, stage 6;
#          bss:journey/vendor-performance-review, stages 1, 2 and 4),
#          bss:catalog/contract/contract-obligation-advice, pt:catalog/contract/team-vendor-management (guarantee 4),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 8 and 9),
#          ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 2)
# rules: bss:catalog/policy/procurement-advice-is-advisory, bss:catalog/policy/legal-advice-from-third-party-expert-service
# Scenarios cover only what recorded sources settle.
# No scenario covers a team that is not a Product Team (other than Business Support's own training provider, settled by
# People Enablement 8 and 9 and not yet given a scenario), the content of the review method, measures or
# cadence, tracking done anywhere but in the team, the review after the guidance is handed over, or how the result
# of a review reaches renewal and exit advice: each is an open question in the capability entry.
Feature: Vendor performance review guidance
  Guidance on how a team tracks and reviews how well its vendors are performing.
  The team reviews its vendors; the guidance never becomes a review, a rating or an approval.

  Background:
    Given a Product Team that manages its own vendor
    And the team has stated which vendor it is reviewing

  Scenario: A team receives guidance on how to track and review its vendor's performance
    When the team asks the Business Support Team for guidance on reviewing the vendor's performance
    Then the team receives guidance on how to track and review the vendor's performance, tailored to its case
    And how the team tracks and reviews the vendor stays the team's decision

  Scenario: The team reviews its vendor; the guidance reviews nothing and approves nothing
    Given the team has received vendor performance review guidance
    When the team reviews the vendor's performance and agrees actions with the vendor
    Then the review and the actions are the team's own
    And no approval from the Business Support Team is needed for the review or for the actions
    And no vendor is reviewed, rated or judged by the Business Support Team
    And no charge for the guidance is made to the team

  Scenario: The team sets the guidance aside and its own review stands
    Given the team has received vendor performance review guidance
    When the team reviews the vendor in a way of its own
    Then the review stands as the team carried it out

  Scenario: The guidance gives no reading of what the signed contract obliges
    Given the team's review depends on what the signed vendor contract obliges the vendor to do
    When vendor performance review guidance is prepared for the team
    Then the guidance gives no reading of the contract of its own
    And what the contract obliges is advised in Contract support, as contract obligation advice
