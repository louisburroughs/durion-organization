# id: tech:catalog/specification/experiment-based-learning
# status: accepted
# version: 1.0.0
# steward: tech:role/mentor
# capability: tech:capability/experiment-based-learning
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/domain-models/context-map.md (Technology research & experiments to
#          Mentoring & skill growth, "learning through experiments"), ontologies/technical/domain-models/journey-map.md
#          (Growing a member's skills through mentoring and experiments, trigger and stages 1, 2 and 4),
#          tech:catalog/contract/development-planning (guarantee 3), tech:catalog/contract/mentor-matching (guarantee 3),
#          tech:catalog/contract/practical-experimentation (preconditions 2 and 3, guarantees 1, 2 and 4),
#          graph mode and mode reason of tech:capability/experiment-based-learning (candidate),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8)
# rules: tech:catalog/policy/tools-development-sandboxes-are-non-production,
#        mgmt:catalog/invariant/only-management-ends-employment, mgmt:catalog/policy/published-roles-and-base-pay
# Decided (open-register/FINAL-SET.md, tech-061): the member's own agreement is needed before the member joins.
# Decided (decisions-steward-survey.md, Talent Development other 14; open-register-2/CONFIRMATIONS.md, 16): access to
# the experiment's sandbox is requested in Sandbox provisioning and granted in Identity & access management (no scenario
# here: this capability grants none).
# Not covered, because undecided: what happens when no experiment fits the plan or an experiment ends early; what the
# Mentor's evidence of growth holds. Decided (Talent Development 10): a member a Product Team hired directly learns
# here only with a Technical Team mentor matched on that team's request (no scenario here).
# See Open questions in capabilities/experiment-based-learning.md.
Feature: Experiment-based learning

  Scenario: A member learns on an experiment chosen to fit the development plan, alongside the Mentor
    Given a member has an agreed development plan and a matched Mentor
    And Technology research & experiments has an experiment that fits the plan
    And the Technology researcher who owns the experiment has agreed to host the member
    When the Mentor chooses the experiment for the member
    Then the member works on the experiment alongside the Mentor
    And the Mentor's evidence of the member's growth from the work is available to the check of progress against the plan

  @proposed
  Scenario: An experiment an AI agent suggests is not a choice
    Given an AI agent has suggested experiments that may fit a member's development plan
    And no Mentor has chosen any of them
    When it is asked which experiments the member is learning on
    Then the member is not shown as learning on any of the suggested experiments

  Scenario: No experiment is chosen without an agreed plan and a matched Mentor
    Given a member has no agreed development plan, or no matched Mentor
    When an experiment is to be chosen for the member's learning
    Then no experiment is chosen for the member

  Scenario: A member joins an experiment only when its researcher agrees to host
    Given a Mentor has chosen an experiment for a member's learning
    And the Technology researcher who owns the experiment has not agreed to host the member
    When it is asked which experiments the member is learning on
    Then the member is not shown as learning on the experiment

  Scenario: A member joins an experiment only with the member's own agreement
    Given a Mentor has chosen an experiment for a member's learning
    And the member and the Mentor have not agreed the joining as a revision of the development plan
    When it is asked which experiments the member is learning on
    Then the member is not shown as learning on the experiment

  Scenario: The member's work on an experiment stays out of production
    Given a member is learning on an experiment
    When the member works on it
    Then the work runs only in a tools-development sandbox
    And nothing of it runs in production or in a Product Team's sandbox

  Scenario: Learning on an experiment leaves employment, role and base pay as the Management Team set them
    Given a member is learning on an experiment
    When the Mentor gives evidence of the member's growth
    Then the member's employment, placement, published role and base pay remain as the Management Team set them
