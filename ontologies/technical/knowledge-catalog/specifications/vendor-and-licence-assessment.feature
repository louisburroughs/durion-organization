# id: tech:catalog/specification/vendor-and-licence-assessment
# status: accepted
# version: 1.0.0
# steward: tech:role/sourcing-analyst
# capability: tech:capability/vendor-and-licence-assessment
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 3 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode and reason; basis
#          "proposal"),
#          ontologies/technical/domain-models/domain-map.md (Component sourcing (build or buy); scope decision
#          "Security, identity & compliance"),
#          ontologies/technical/domain-models/context-map.md (External parties, "Technology vendors &
#          open-source communities"),
#          ontologies/management/domain-models/journey-map.md (Contracting a vendor every product depends on),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 4 and 6)
# rules: tech:catalog/policy/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement
# Not covered, because undecided: where a legal doubt about a licence is referred and on which link; what
# technical fit is assessed against; how long an assessment stands; whether the security check comes with
# or after the assessment. No scenario
# states what any licence obliges: the RAG holds no source. See Open questions in
# capabilities/vendor-and-licence-assessment.md.
Feature: Vendor and licence assessment

  Scenario: An assessment of technical fit stands once the Sourcing analyst has approved it
    Given a vendor or an open-source component is named, with the need it is assessed for
    And an assessment of its technical fit has been drafted from the vendor's material and the licence
    When the Sourcing analyst approves the drafted assessment
    Then the vendor and licence assessment stands in Component sourcing
    And it can be relied on when the component is sourced

  @proposed
  Scenario: A drafted assessment the Sourcing analyst has not approved is not an assessment
    Given an assessment has been drafted
    When the Sourcing analyst has not approved it
    Then no vendor and licence assessment stands
    And nothing is sourced on the draft

  @proposed
  Scenario: A declined assessment does not stand
    Given an assessment has been drafted
    When the Sourcing analyst declines it
    Then the draft does not stand as an assessment
    And an earlier approved assessment of the same vendor or component is unchanged

  @proposed
  Scenario: A legal doubt about a licence is referred on, not decided in the assessment
    Given a drafted assessment raises a legal doubt about a licence
    When the Sourcing analyst approves the assessment of technical fit
    Then the assessment states the technical fit and names the doubt as referred on
    And the assessment gives no legal opinion on the licence

  Scenario: The assessment is of technical fit only
    Given a vendor every product may depend on is being assessed
    When the vendor and licence assessment stands
    Then it says nothing on whether the vendor meets the vendor security requirements
    And it says nothing on sanctions and export screening or on supplier risk
    And no vendor is selected by it

  Scenario: A team reaches vendor and licence assessment by service request
    Given a Product Team or Business Support needs a vendor or an open-source component assessed
    When it sends a service request for an assessment
    Then the assessment is drafted and approved in Component sourcing
    And the assessment is neither Business Support's licence clearance record nor the component licence record
