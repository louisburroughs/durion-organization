# id: tech:catalog/specification/practical-experimentation
# status: accepted
# version: 1.0.0
# steward: tech:role/technology-researcher
# capability: tech:capability/practical-experimentation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/domain-map.md (Technology research & experiments; purpose
#          "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision
#          "Production operations"),
#          ontologies/technical/domain-models/context-map.md (links "sandboxes for experiments" and
#          "promising results"; design principle 3),
#          ontologies/technical/domain-models/journey-map.md (Recommending an agent framework or automation
#          tool, stage 3; Scouting a new technology into an experiment, outcome; Investigating an innovation
#          a Product Team discovered, outcome),
#          ontologies/technical/knowledge-graph/graph.yaml (mode and mode reason; candidate),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8: the fifth scenario)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production (point 1);
#        tech:catalog/policy/one-register-of-recommendations-and-adoptions
# The second scenario rests on the graph's candidate mode (AI-assisted) and its reason, not on a
# recorded decision. The sixth and seventh scenarios rest on AI & Agent Engineering 9, extended to every
# technology trial (Q-118; The Board, C-10, 10 December 2026). The eighth rests on The Board's R-52 and the
# ninth on P-78 (open register 3, BOARD-ANSWERS.md and FINAL-SET.md, 10 December 2026).
# Public data and Durion's own non-personal artifacts were confirmed by The Board (K-21); the data scenarios
# for them, for a copy of a product's application (P-21) and for masking (C-05) are in
# sandbox-provisioning.feature (open register 4, tech4-033).
# Not covered, because undecided: what a given licence permits (evidence); a reply to an origin team. See Open
# questions in capabilities/practical-experimentation.md.
Feature: Practical experimentation

  Scenario: An experiment runs in a tools-development sandbox and nothing of it runs in production
    Given a candidate agent framework has been chosen for a trial
    And a tools-development sandbox is ready for the experiment
    When the Technology researcher runs the experiment
    Then the experiment runs in the tools-development sandbox
    And nothing of the experiment runs in production

  @proposed
  Scenario: A person decides what an experiment proves and confirms what it found
    Given an AI agent has built and run much of an experiment
    When the Technology researcher has not stated what the experiment is to prove, or has not confirmed the findings
    Then the experiment has no recorded findings

  Scenario: Findings are recorded and the item is put forward or set aside
    Given the Technology researcher has confirmed what the experiment found
    When the findings are recorded
    Then the experiment findings say what was tried and what was learned
    And the item is either put forward with its promising results for generalization and validation, or set aside with the reason

  Scenario: Findings are not a recommendation
    Given an experiment found that a candidate agent framework works well
    When the findings are recorded
    Then the framework is not recorded as recommended by the Technical Team
    And nothing has been bought and no team is asked to adopt it

  Scenario: A learning member joins an experiment only when its researcher agrees to host
    Given a learning member's plan includes joining an experiment
    When the Technology researcher running the experiment has not agreed to host the member
    Then the member does not join the experiment

  Scenario: A trial starts before the full checks only where the licence allows evaluation use without signing
    Given a technology has been chosen for a trial and its vendor and licence checks are not done
    And the trial owner has judged that the technology's own licence allows evaluation use without anyone signing for Durion
    When a sandbox trial is asked for
    Then the trial may start in a tools-development sandbox
    And no customer data is used in it

  Scenario: A trial waits for licence clearance where the licence needs someone to sign for Durion
    Given a technology's licence does not allow evaluation use without someone signing for Durion
    And licence clearance has not been given
    When a sandbox trial is asked for
    Then no trial starts

  Scenario: The trial owner judges the licence and unclear terms go to Contract counsel
    Given a technology has been chosen for a trial and its vendor and licence checks are not done
    And the trial owner, the Agent tooling engineer for an agent framework or otherwise the Technology researcher, finds the licence terms unclear
    When a sandbox trial is asked for
    Then the question goes to Contract counsel
    And no trial starts until Contract counsel has answered

  Scenario: Only allowed data (synthetic data, the team's own test accounts, public data that relates to no person, Durion's non-personal artifacts) enter the trial's sandbox
    Given a trial is set up in a tools-development sandbox
    When the trial would use customer data or personal data
    Then that data does not enter the sandbox
    And the trial runs on synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person or Durion's own non-personal artifacts
