# id: pt:catalog/specification/local-innovation-trials
# status: draft
# steward: TBD
# capability: pt:capability/local-innovation-trials
# sources: ontologies/product-team/domain-models/domain-map.md (Product Evolution: "Local innovation");
#          ontologies/product-team/domain-models/journey-map.md ("Sharing a local innovation with the Technical Team",
#          stages 1 and 3);
#          ontologies/technical/domain-models/journey-map.md ("Investigating an innovation a Product Team discovered",
#          trigger and stage 1);
#          ontologies/product-team/knowledge-graph/graph.yaml (the capability, its description, mode and mode reason);
#          pt:catalog/contract/innovation-sharing (guarantee 2); pt:catalog/contract/new-product-idea-referral (guarantee 2);
#          mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team;
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 6);
#          ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 14)
# Not specified because undecided: whether the Innovation liaison or the team
#          chooses what is tried, and what "small scale" bounds;
#          what happens to an innovation whose trial shows no value. See Open questions in
#          capabilities/local-innovation-trials.md.
Feature: Local innovation trials
  Trying a promising local idea on a small scale to show whether it has value before sharing or proposing it.

  Scenario: A trial ends with the Innovation liaison's judgement of the innovation's value
    Given an innovation is held in Local innovation
    And the Innovation liaison has chosen to try it on a small scale
    When the trial has been run and the Innovation liaison judges whether it showed value
    Then the trial result is recorded with the innovation in Local innovation
    And Innovation sharing and New product idea referral can take the trial result into account

  Scenario: A trial is funded from the R&D share once a profit share exists
    Given the product has a profit share
    And the team has agreed by consensus a split whose R&D share covers the trial
    When the Innovation liaison's chosen trial is recorded
    Then the trial is funded from the R&D share
    And no separate consensus is asked for the trial

  Scenario: Until a profit share exists, a trial is funded from the operating budget
    Given the product has no profit share yet
    When the Innovation liaison's chosen trial is recorded
    Then the trial is funded from the team's operating budget

  # Decisions from the steward survey (Technical Team), Experimentation & Innovation 14.
  Scenario: A trial runs in the team's own sandbox
    Given the Innovation liaison has chosen to try an innovation
    When the trial is set up
    Then it runs in the Product Team's own sandbox and not on the live product
    And it uses customer data only as Business Support's privacy rules allow

  # Decisions from the steward survey (Technical Team), Experimentation & Innovation 14.
  Scenario: An innovation may be shared without a trial
    Given an innovation is held in Local innovation
    And no trial of it has been run
    When the Innovation liaison shares it with the Technical Team
    Then the innovation is shared without a trial
    And when a trial has been run, the shared write-up carries its result

  Scenario: An assessment drafted by AI is not a trial result
    Given a trial of an innovation has been run
    And an assessment of its value has been drafted with AI
    When the Innovation liaison has not judged the trial
    Then no trial result is recorded for the innovation

  Scenario: There is nothing to try until the innovation is captured
    Given no innovation is held in Local innovation for an idea
    When a trial of the idea is asked for
    Then no trial is recorded
    And the idea is to be captured in Local innovation first

  Scenario: A trial shares and passes on nothing
    Given a trial result is recorded with an innovation
    And no write-up and no referral of it has been approved by the Innovation liaison
    When the Technical Team or New product & ontology proposals looks for it
    Then nothing has been handed to the Technical Team
    And nothing has been passed on as a new product idea
    And no intellectual property has been recorded or assigned by the trial
