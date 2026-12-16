# id: pt:catalog/specification/support-issue-pattern-capture
# status: accepted
# version: 1.0.0
# steward: pt:role/support-specialist
# capability: pt:capability/support-issue-pattern-capture
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason, role edges,
#          relation to Customer feedback & discovery),
#          ontologies/product-team/domain-models/context-map.md (rows "questions & complaints", "grounded answers"),
#          ontologies/product-team/domain-models/journey-map.md (Checking the ontology before a release, stage 5;
#          Resolving a customer support request, stage 6),
#          guidelines/product-ontology/08-how-to-build.md (step 21, point 6),
#          pt:catalog/contract/support-request-handling
# rules: pt:catalog/invariant/consensus-not-voting,
#        pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
# decisions: ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 11);
#            ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-055);
#            ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-61, P-67)
# Not covered, because undecided: how unanswered questions are used in competency testing and the context-map
# row that carries them to Catalog stewardship & change control; whether a pattern may carry a customer's details; which role reviews patterns and when;
# the form of recorded patterns; what counts as recurring; how long patterns are kept.
# See Open questions in capabilities/support-issue-pattern-capture.md.
Feature: Support issue pattern capture

  Scenario: Recurring questions and complaints are recorded as patterns for feedback and discovery
    Given customer support requests and their recorded resolutions are held in Customer support
    And the same question or complaint recurs across them
    When the requests are classified
    Then the question or complaint is recorded as a support issue pattern, with how often it recurs and the requests it was seen in
    And the pattern is available to Customer feedback & discovery as questions and complaints

  @proposed
  Scenario: Patterns are recorded without waiting for a person
    Given a question or complaint recurs across customer support requests
    When it is recorded as a support issue pattern
    Then it is recorded without a person approving it first
    And the recorded patterns are open to review in Customer feedback & discovery

  @proposed
  Scenario: A recurring question support could not answer from the approved catalog is marked as a gap
    Given a release of the product is being prepared
    And a question recurs that the Support specialist could not answer from the approved catalog
    When it is recorded as a support issue pattern
    Then the pattern shows that the question was not answered from the approved catalog
    And it is not given as an answer or as a change to the catalog

  Scenario: A pattern is evidence, not a stated need, a decision or a rule
    Given a support issue pattern has been recorded
    When it is asked for as a stated need, as a decision on the roadmap or as a rule of the product
    Then it is not given as any of these
    And it is taken to Customer need synthesis for a need, to the team's consensus for the roadmap, or to the catalog for meaning

  Scenario: A recurring unanswered question is sent as a gap for the pre-release report
    Given a release of the product is being prepared
    And a question recurs that the Support specialist could not answer from the approved catalog
    When it has been recorded as a support issue pattern
    Then it is sent to Catalog stewardship & change control as a gap
    And it is included, in Catalog stewardship & change control, in the one pre-release report for Release planning

  # Open register 5, pt5-055 (option B); third open register, P-67 and P-61 (draft).
  Scenario: A suspected catalog error is sent de-identified as a signal for review
    Given recurring questions or complaints suggest that an approved catalog entry is wrong
    When the Support specialist sends the suspected catalog error
    Then it cites the entry, the question and the answer given, with names, contacts and account ids removed
    And it reaches Catalog stewardship & change control as a signal that selects the entry for a rule correctness review
    And no catalog entry is changed by sending it
