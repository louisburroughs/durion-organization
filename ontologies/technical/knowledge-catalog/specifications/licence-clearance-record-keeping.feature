# id: tech:catalog/specification/licence-clearance-record-keeping
# status: accepted
# version: 1.0.0
# steward: tech:role/sourcing-analyst
# capability: tech:capability/licence-clearance-record-keeping
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Decisions from review, "Who records the
#          third-party and open-source components products ship?" and "How far do legal holds and the
#          retention schedule reach?"),
#          ontologies/technical/domain-models/journey-map.md (Deciding to build or buy a technical
#          component, stage 5),
#          ontologies/technical/knowledge-graph/graph.yaml (candidate description, mode and reason;
#          relates_to Intellectual property support, "the open-source licence advice the record cites"),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 7 and 8),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-045)
# rules: tech:catalog/policy/one-register-of-recommendations-and-adoptions,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Not covered, because undecided: whether a record is kept for a component not (yet) recommended; what happens
# to an earlier record when the assessment is redone; how long a record is kept. See Open questions in
# capabilities/licence-clearance-record-keeping.md.
Feature: Licence clearance record keeping

  Scenario: An approved assessment is kept against its component
    Given the Sourcing analyst has approved a vendor and licence assessment for a component
    When the assessment is approved
    Then the licence record holds the approved assessment and the sourcing decision against the component
    And where licence advice was given on the component, the record points to Business Support's licence clearance record

  Scenario: Business Support's licence clearance record is authoritative on the licence
    Given a component has a licence record here and a licence clearance record in Business Support
    When what the licence allows is asked
    Then Business Support's licence clearance record is the authority on the licence
    And this record answers only for the sourcing decision

  @proposed
  Scenario: A drafted assessment is not kept as a licence record
    Given a vendor and licence assessment has been drafted
    And the Sourcing analyst has not approved it
    When a licence record is to be kept for the component
    Then no licence record is kept from the draft

  Scenario: The basis for a recommendation can be shown later
    Given the Technical Team recommends a component
    And the licence record holds the approved assessment behind it
    When the basis for the recommendation is asked for
    Then the licence record shows the approved assessment, the sourcing decision and where Business Support's licence clearance record is
    And it gives no legal opinion of its own on the licence

  Scenario: A packaged innovation entering the maintained set needs a licence record
    Given a packaged innovation is to enter the maintained reusable set
    When its licence record is looked for
    Then the record holds the licences of the third-party material in it and the licence it is released under
    And the obligation to hold the record does not depend on whether Business Support gave advice

  Scenario: The licence record does not stand in for a product's own record of what it ships
    Given a Product Team records the third-party and open-source components its product ships
    When the licence record is asked to hold that record for the product
    Then the licence record does not hold it
    And the Product Team's own record stays the record of what the product ships

  Scenario: A licence record under a legal hold is not disposed of
    Given a legal hold covers a licence record
    When disposal of the record falls due
    Then the record is kept
