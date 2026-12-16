# id: pt:catalog/specification/lead-generation
# status: accepted
# version: 1.0.0
# steward: pt:role/product-marketer
# capability: pt:capability/lead-generation
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/domain-models/context-map.md (sections 1 and 3: "leads"; "interest, leads"),
#          ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason),
#          pt:catalog/contract/opportunity-management
# Not covered, because undecided: what makes interest a lead and how a lead is scored; what may be kept
# about a prospect and how a prospect may be contacted; a referral or self-service sign-up as a lead;
# a prospect who withdraws interest. See Open questions in capabilities/lead-generation.md.
Feature: Lead generation

  Scenario: A prospect's interest becomes a lead handed to sales
    Given a prospect has shown interest through marketing
    When the interest is captured
    Then it is recorded as a lead
    And the lead is handed to Sales & customer contracts

  Scenario: A lead is not a qualified sales opportunity
    Given a lead has been handed to Sales & customer contracts
    When the lead is asked for as a sales opportunity
    Then it is not given as one
    And qualifying it remains the Account executive's in Opportunity management

  @proposed
  Scenario: Lead quality is reviewed afterwards
    Given leads have been captured and handed over with no person present
    When the Product marketer reviews the quality of the leads
    Then the review comes after the hand-over
    And the hand-over did not wait for it
