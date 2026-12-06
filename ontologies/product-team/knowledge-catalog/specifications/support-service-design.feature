# id: pt:catalog/specification/support-service-design
# status: draft
# steward: TBD
# capability: pt:capability/support-service-design
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason, role edges,
#          relations to SRE and Customer onboarding & education),
#          ontologies/product-team/domain-models/journey-map.md (Designing and reviewing the support service, stages 3 to 5;
#          Preparing customers and support for a release, stage 3; Designing the customer experience, stage 5),
#          ontologies/product-team/domain-models/domain-map.md (Purchasing & outside services; SRE),
#          pt:catalog/contract/customer-support-to-sre-reported-incidents
# rules: pt:catalog/invariant/consensus-not-voting
# Not covered, because undecided: promised service levels; whether the design sets the limits for AI answering;
# how the proposal reaches and the decision returns from Consensus decisions & escalation; escalation alignment
# with SRE beyond reported incidents; the self-service channel; support hours and on-call; what a design contains.
# See Open questions in capabilities/support-service-design.md.
Feature: Support service design

  Scenario: A support service design is proposed for the team's agreement
    Given the support service is set up for a product or comes up for review
    When the Support specialist, with AI analysis and drafts, designs the support service
    Then a support service design with its channels, hours, priorities, escalation procedures and tools is proposed for the team's agreement
    And the Incident coordinator and the Education content author contribute on escalation and on help content as the self-service channel

  Scenario: The design takes effect only once the team has agreed it
    Given a support service design has been proposed
    When the team has agreed it by consensus
    Then it is recorded in Customer support as the way the product's support works

  Scenario: A proposed design does not take effect without the team's agreement
    Given a support service design has been proposed
    And the team has not agreed it
    When it is to take effect
    Then it does not take effect
    And the support service design already agreed stands

  Scenario: A tool the design names is bought in Purchasing & outside services
    Given an agreed support service design names a tool the team does not have
    When the tool is to be bought
    Then nothing is bought in Customer support
    And the need is taken to Purchasing & outside services

  Scenario: Incidents are escalated through SRE's incident handling
    Given a support service design sets its escalation procedures
    When customer reports point to a product incident
    Then the escalation passes them to SRE as reported incidents
    And the incident is handled in SRE, not in Customer support
