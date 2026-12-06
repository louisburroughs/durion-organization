# id: mgmt:catalog/specification/management-member-complaint-intake
# status: draft
# steward: TBD
# capability: mgmt:capability/management-member-complaint-intake
# sources: ontologies/management/domain-models/domain-map.md (Governance row; Decisions from review on complaints
#          about Management Team members), ontologies/management/domain-models/context-map.md (section 1; section 3),
#          ontologies/management/domain-models/journey-map.md (Handling a complaint about a Management Team member;
#          Investigating a complaint about a Management Team member)
# rules: mgmt:catalog/policy/complaints-about-management-team-members-received-in-governance,
#        mgmt:catalog/policy/consensus-unless-on-the-executive-decision-list
# Not covered, because undecided: what a complaint holds and who receives it; a complaint about several members at
# different levels; a withdrawn complaint; a decider who is party to the matter; protection of the complainant from
# intake; where the complaint is kept. See Open questions in capabilities/management-member-complaint-intake.md.
Feature: Management member complaint intake

  Scenario: A complaint about a member below C-level is passed to Employment & separation for investigation
    Given someone raises a complaint about a Management Team member who is not a C-level executive
    When the complaint is received in Governance
    Then it is passed to Employment & separation for investigation
    And the C-level executives are named as the deciders of its outcome
    And it is not taken to the Management Team's consensus

  Scenario: A complaint about a C-level executive is taken to the board
    Given someone raises a complaint about a C-level executive
    When the complaint is received in Governance
    Then it is taken to the board, which manages an external investigator and decides the outcome
    And it is not passed to Employment & separation for investigation
    And its outcome is given to neither the CEO nor the CTO

  Scenario: A report about Governance itself is not received in Governance
    Given someone raises a report about Governance itself
    When it is brought to Governance
    Then it is not received in Governance
    And the place that takes it is Human Resources

  Scenario: A complaint about someone who is not a Management Team member is not received here
    Given someone raises a conduct or wage complaint about a person who is not a Management Team member
    When it is brought to Governance
    Then it is not received as a complaint about a Management Team member
    And the place that receives it is complaint intake in Employment & separation

  Scenario: A complaint is never routed to its subject
    Given a complaint about a Management Team member has been received in Governance
    When it is routed for investigation
    Then it is never passed to the member it is about to investigate
