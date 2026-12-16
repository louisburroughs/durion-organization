# id: tech:catalog/specification/product-team-innovation-intake
# status: accepted
# version: 1.0.0
# steward: tech:role/technology-researcher
# capability: tech:capability/product-team-innovation-intake
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation; "Practices and
#          tooling, not execution"; "Demonstrate, don't police"; scope decision "Production operations"),
#          ontologies/technical/domain-models/context-map.md (design principles 1 to 3; Product Teams,
#          "innovations discovered locally"; section 2, ACL in Experimentation & Innovation; subdomain
#          link "promising results"),
#          ontologies/technical/domain-models/journey-map.md (Investigating an innovation a Product Team
#          discovered; Setting the research agenda),
#          ontologies/product-team/domain-models/journey-map.md (Retiring a product, stage 6),
#          ontologies/technical/knowledge-graph/graph.yaml (mode and mode reason; candidate),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 14),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 3),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-079, pt-075),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-044, pt2-054)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production (point 1)
# The first scenario covers a Product Team retiring its product (pt:journey/product-retirement, stage 6)
# as it covers any other Product Team: nothing recorded makes the harvest a different outcome.
# Not covered, because undecided: reusable knowledge in a harvest that is not an innovation; how long
# experiment records are kept (policy content); with whom the
# conversation is held once a retired product's team no longer exists; withdrawal by the origin
# team; innovations from a team that is not a Product Team and post-incident findings; where intake
# ends and Practical experimentation begins. See Open questions in
# capabilities/product-team-innovation-intake.md.
# The second scenario rests on the graph's candidate mode (AI-assisted), not on a recorded decision.
Feature: Product Team innovation intake

  Scenario: An innovation a Product Team shares is received
    Given the Innovation liaison of a Product Team has shared an innovation the team discovered locally
    When the Technology researcher receives the innovation
    Then the innovation is recorded as received, with its origin team and in that team's own terms
    And the received innovation is available as a candidate topic for the research agenda

  @proposed
  Scenario: An innovation counts as received only when a person has confirmed it
    Given a record of a shared innovation has been prepared with the help of an AI agent
    When a person holding the Technology researcher role has not confirmed the record
    Then the innovation is not recorded as received

  Scenario: Receiving an innovation is not an approval of the Product Team's work
    Given a Product Team uses an innovation in its own product
    When the Technology researcher receives the innovation
    Then the Product Team has been asked for no approval
    And the Product Team's use of the innovation in its own product is unchanged

  Scenario: Investigating a received innovation runs nothing in production
    Given an innovation is recorded as received
    When the innovation is investigated through an experiment
    Then nothing of the experiment runs in production

  Scenario: A received innovation is not offered to other teams as received
    Given an innovation is recorded as received in its origin team's own terms
    When the innovation has not been generalized
    Then product team innovation intake has offered nothing of it to another team for reuse
    And promising results are available for generalization and validation

  Scenario: An untrialled innovation is received; a trial's result is kept with it
    Given a Product Team has shared an innovation it discovered locally
    When the team has run a local trial in its own sandbox, or has run none
    Then the innovation is received either way
    And when a trial was run, its result is recorded with the received innovation as the shared write-up carries it

  Scenario: The origin team is told the outcome and given credit
    Given an innovation a Product Team shared has been generalized and validated, or has not
    And Innovation generalization has reported the outcome
    When the outcome is reported to the origin team
    Then the origin team is sent the outcome and the credit back to Local innovation by Product Team innovation intake
    And no other capability sends it

  Scenario: No outcome is reported before generalization and validation has reported one
    Given Innovation generalization has reported no outcome for an innovation
    When the outcome is to be reported to the origin team
    Then nothing is sent to the origin team

  Scenario: The origin team is sent an experiment's findings
    Given an experiment on a received innovation has run in Practical experimentation
    And the Technology researcher has confirmed its findings
    When the findings are reported
    Then the origin team is sent the findings on the row to Local innovation by Product Team innovation intake

  Scenario: The origin team's answer on meaning is advice
    Given the Innovation generalizer has asked the origin team, through Product Team innovation intake, what its innovation means
    When the origin team answers, or has not yet answered
    Then any answer is recorded as advice for Innovation generalization
    And the approval of the draft generalization does not wait for it
    And the origin team's advice does not bind it to adopt the generalized result

  Scenario: A post-incident finding is not received through intake
    Given a lesson has come out of an incident
    When the lesson is put forward to product team innovation intake
    Then it is not recorded as a received innovation
    And it goes directly into incident practice guidance as an input
