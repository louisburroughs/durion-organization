# id: bss:catalog/specification/off-boarding-process-development
# status: draft
# steward: TBD
# capability: bss:capability/off-boarding-process-development
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability, its edges,
#          bss:journey/customer-off-boarding-process-development and bss:journey/subscription-end-data-disposition),
#          ontologies/business-support/domain-models/domain-map.md (Legal, Contract support; Decisions from review:
#          who owns the end of a customer subscription; which subdomains hold customer off-boarding in each team;
#          legal advice by a third-party expert service),
#          ontologies/business-support/domain-models/context-map.md (section 4: the off-boarding process out to the
#          Product Teams and to the Technical Team)
# rules: pt:catalog/policy/team-carries-out-customer-off-boarding,
#        bss:catalog/policy/legal-advice-from-third-party-expert-service,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Roles named here are candidate roles from the graph; none is agreed.
# Not covered, because undecided: whether a team may depart from the published process; one process or one per
# product; publication before the data rules are approved; a contract's ending terms and a data rule that differ;
# a product's retirement; a subscription stopped for non-payment; an off-boarding under way when the process is
# revised. See Open questions in capabilities/off-boarding-process-development.md.
Feature: Off-boarding process development
  The customer off-boarding process that Product Teams carry out when a subscription ends is developed and
  kept current, in step with what the customer contract provides for its ending.

  Scenario: A current off-boarding process is published to Product Teams and is available for automation
    Given what customer contracts provide for their ending has been reviewed
    And Records management & retention has supplied the approved data rules
    And a person holding the Contract counsel role has led the design of the process
    When the Contract counsel publishes the off-boarding process
    Then Product Teams have the current off-boarding process to carry out
    And Automation & agent tooling has the process the tools automate

  Scenario: The process takes its data rules from Records management & retention and sets none itself
    Given the Records manager has approved the data rules for customer off-boarding
    When the off-boarding process is designed
    Then what the process says is returned, kept or deleted is what the approved data rules say
    And no data rule has been set in Contract support
    And the process shortens no published retention period and lifts no legal hold

  Scenario: Developing the process carries out and approves no off-boarding
    Given the off-boarding process is published
    And a customer's subscription ends
    When the customer is off-boarded
    Then the off-boarding is carried out by the customer's Product Team
    And Contract support has ended no subscription, closed no environment and handled no customer data
    And Contract support has neither approved nor refused the off-boarding

  Scenario: A legal question met while designing the process goes to the third-party expert service
    Given the design of the process raises a question of what a customer contract obliges at its ending
    When the Contract counsel takes the question up
    Then the question is put to the third-party expert service
    And the design of the process has given no legal judgement of its own

  Scenario: A revised process replaces the published one for everyone who uses it
    Given an off-boarding process is published
    And contract terms, the data rules or feedback from teams that carried it out call for a change
    When the Contract counsel publishes the revised process
    Then Product Teams have the revised process as the current one
    And Automation & agent tooling has the revised process the tools automate
