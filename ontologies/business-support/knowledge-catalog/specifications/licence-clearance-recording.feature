# id: bss:catalog/specification/licence-clearance-recording
# status: accepted
# version: 1.0.0
# steward: bss:role/ip-recorder
# capability: bss:capability/licence-clearance-recording
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/knowledge-graph/graph.yaml (description and mode_reason),
#          ontologies/technical/domain-models/journey-map.md (build-or-buy decision, stage 5),
#          ontologies/product-team/domain-models/domain-map.md and ontologies/technical/domain-models/domain-map.md
#          (Decisions from review, who records the components a product ships; the Technical Team's register),
#          ontologies/business-support/domain-models/context-map.md (design principles),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 6),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 7 and 8)
# rules: bss:catalog/policy/legal-advice-from-third-party-expert-service,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Not covered, because undecided: whether the team's decision is recorded; who other than the team that asked may read a
# record; how long a record is kept; changed licence terms after recording; material that is not software.
# See Open questions in capabilities/licence-clearance-recording.md.
Feature: Licence clearance recording
  The licence advice given on a third-party or open-source component is kept, so a team can show later how the component was cleared.

  Scenario: Licence advice is recorded as a clearance when it is received
    Given the third-party expert service has given licence advice on a component for the use a team stated
    And the licence advice has been passed to the team that asked
    When the advice is received in Intellectual property support
    Then a licence clearance record holds the component, its licence terms, the intended use, the team that asked and the licence advice
    And no judgement has been added to the advice

  Scenario: A team shows later how a component was cleared
    Given a licence clearance record is held for a component and the use a team stated
    When the team that asked looks for how the component was cleared
    Then the team is shown the licence advice recorded for that component and that use

  Scenario: No clearance is recorded where the service gave no advice
    Given a team has asked for advice on the licence terms of a component
    And the third-party expert service has not given its advice
    When a licence clearance is to be recorded for the component
    Then no licence clearance record is made
    And nothing is recorded in place of the service's advice

  Scenario: A clearance record approves nothing and changes no other record
    Given a licence clearance record is held for a component a Product Team intends to ship
    When the record is made
    Then the use of the component has been neither approved nor refused
    And the Product Team's own record of the components its product ships is unchanged
    And the Technical Team's register of what it has recommended and who adopted it is unchanged

  Scenario: The two licence records are linked by component, and this one is authoritative on the licence
    Given the third-party expert service has given licence advice on a component
    And the Technical Team keeps a component licence record holding its sourcing decision for that component
    When the advice is received in Intellectual property support
    Then the licence clearance record is made on receipt
    And it is authoritative on the licence
    And the Technical Team's record points to it and holds only the sourcing decision
    And neither record changes the other

  Scenario: A legal hold keeps a clearance record
    Given a legal hold set by Records management & retention covers a licence clearance record
    When the record would otherwise be due for disposal
    Then the record is kept while the hold applies
