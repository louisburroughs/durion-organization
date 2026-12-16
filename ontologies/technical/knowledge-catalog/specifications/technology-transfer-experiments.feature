# id: tech:catalog/specification/technology-transfer-experiments
# status: accepted
# version: 1.0.0
# steward: tech:role/portability-method-steward
# capability: tech:capability/technology-transfer-experiments
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/domain-map.md (Technology portability & migration methods;
#          Tools-development sandboxes; scope decision "Production operations"; Decisions from review),
#          ontologies/technical/domain-models/journey-map.md (Supplying the method for a mandatory
#          cross-team change, stage 3; Developing a technology migration method, stage 3),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 8 and 9),
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-053),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-041),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-83, tech3-066),
#          ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-034; P-21, C-05)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production (points 1 and 2);
#        mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management (points 1 to 3)
# The second scenario rests on the graph's candidate mode (AI-led and human-approved) and its reason, not
# on a recorded decision.
# Not covered, because undecided: which role runs the ontology check (a role question);
# which application a trial transfers. See Open questions in
# capabilities/technology-transfer-experiments.md.
Feature: Technology transfer experiments

  Scenario: A method for a declared mandatory change is tried in a tools-development sandbox
    Given Shared services management has declared a change every team must make by a fixed date
    And a method for the change is being developed in Cross-team migration method
    And the Sandbox steward has a tools-development sandbox ready for the trial
    When a trial transfer of the method is carried out
    Then the trial runs in that sandbox and in no production system, product environment or Product Team sandbox

  @proposed
  Scenario: A trial result is not a judgement until the Portability method steward has judged it
    Given an AI agent has carried out a trial transfer in a tools-development sandbox
    When the Portability method steward has not judged the trial result
    Then the trial is not recorded as judged
    And the method is not shown as tried

  @proposed
  Scenario: A judged trial is recorded with the method it tried
    Given the Portability method steward has judged a trial result
    When the judgement is recorded
    Then the judged trial is held with the method it tried
    And the method can be shown as tried

  Scenario: No trial starts without a tools-development sandbox
    Given a method is ready to be tried
    And no tools-development sandbox is ready for the trial
    When a trial transfer is asked for
    Then no trial is carried out anywhere else

  Scenario: A trial does no work of the change in any product
    Given a method for a declared mandatory change has been tried
    When the Product Teams make the change
    Then the Technical Team has done no work of the change in any product
    And the trial has supplied, recommended and required nothing of any team

  Scenario: A trial on a sample application is marked "ontology check missing"
    Given a trial transfer has been carried out on a sample application that has no product catalog
    When the trial result is judged and recorded
    Then the result is marked "ontology check missing"
    And it is not shown as preserving the ontology

  Scenario: The ontology check of a trial is read, not run, here
    Given a trial transfer has been carried out on an application that has a product catalog
    When the trial result is judged
    Then the result of the check run in Ontology consistency checking and Ontology coverage measurement is read
    And Technology transfer experiments runs no ontology check of its own

  Scenario: A method for a mandatory change is tried before it is supplied
    Given a method for a declared mandatory change has been decided in Cross-team migration method
    When the Portability method steward has judged its trial and has not declined it
    Then the judged trial is available to Cross-team migration method, which may then supply the method
    And a method whose trial was declined is revised and not supplied

  Scenario: A loss found in a trial is listed as a gap and blocks nothing
    Given a trial transfer has been carried out on an application that has a product catalog
    And the check read from Ontology consistency checking and Ontology coverage measurement finds something covered before that is uncovered after, a new inconsistency, or a scenario that passed before and now fails
    When the trial result is judged and recorded
    Then each loss is listed as a gap
    And the trial is not shown as preserving the ontology
    And the judged trial is still recorded and nothing is blocked

  Scenario: A copy of a product's own application is tried only on the conditions The Board set
    Given a copy of a Product Team's own application is to be used in a trial transfer
    When the copy holds a database copy, backup or log from a running environment, a secret, key or production address, or customer or personal data, or the owning Product Team has not agreed
    Then the copy is not placed in the sandbox for the trial
