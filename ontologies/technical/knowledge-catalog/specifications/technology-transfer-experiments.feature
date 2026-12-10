# id: tech:catalog/specification/technology-transfer-experiments
# status: draft
# steward: TBD
# capability: tech:capability/technology-transfer-experiments
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/domain-map.md (Technology portability & migration methods;
#          Tools-development sandboxes; scope decision "Production operations"; Decisions from review),
#          ontologies/technical/domain-models/journey-map.md (Supplying the method for a mandatory
#          cross-team change, stage 3; Developing a technology migration method, stage 3),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 8 and 9)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production (points 1 and 2);
#        mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management (points 1 to 3)
# The second scenario rests on the graph's candidate mode (AI-led and human-approved) and its reason, not
# on a recorded decision.
#          ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-053),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-041)
# Not covered, because undecided: which role runs the ontology check (a role question);
# what is transferred in a trial and with what data. See Open questions in
# capabilities/technology-transfer-experiments.md.
Feature: Technology transfer experiments

  Scenario: A method for a declared mandatory change is tried in a tools-development sandbox
    Given Shared services management has declared a change every team must make by a fixed date
    And a method for the change is being developed in Cross-team migration method
    And the Sandbox steward has a tools-development sandbox ready for the trial
    When a trial transfer of the method is carried out
    Then the trial runs in that sandbox and in no production system, product environment or Product Team sandbox

  Scenario: A trial result is not a judgement until the Portability method steward has judged it
    Given an AI agent has carried out a trial transfer in a tools-development sandbox
    When the Portability method steward has not judged the trial result
    Then the trial is not recorded as judged
    And the method is not shown as tried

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
