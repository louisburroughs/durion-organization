# id: bss:catalog/specification/off-boarding-process-development
# status: accepted
# version: 1.0.0
# steward: bss:role/contract-counsel
# capability: bss:capability/off-boarding-process-development
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/business-support/knowledge-graph/graph.yaml (the capability, its edges,
#          bss:journey/customer-off-boarding-process-development and bss:journey/subscription-end-data-disposition),
#          ontologies/business-support/domain-models/domain-map.md (Legal, Contract support; Decisions from review:
#          who owns the end of a customer subscription; which subdomains hold customer off-boarding in each team;
#          legal advice by a third-party expert service),
#          ontologies/business-support/domain-models/context-map.md (section 4: the off-boarding process out to the
#          Product Teams and to the Technical Team),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 9),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 13),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 15)
# rules: pt:catalog/policy/team-carries-out-customer-off-boarding,
#        bss:catalog/policy/legal-advice-from-third-party-expert-service,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Not covered, because undecided: where a team's reason for departing is recorded; one process or one per
# product; a contract's ending terms and a data rule that differ;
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

  Scenario: The data rules, legal holds and contract obligations in the process bind
    Given the published process carries the data rules, any legal hold and the customer contract's obligations
    When a Product Team carries out an off-boarding
    Then the team follows those parts of the process as they are

  Scenario: A team may depart from the rest of the process with a recorded reason
    Given a step of the published process is not a data rule, a legal hold or a contract obligation
    When a Product Team departs from that step
    Then the departure is allowed
    And the team records its reason

  Scenario: At an ending the published process is read, not developed again
    Given an off-boarding process is published
    When a customer's subscription ends
    Then the team reads the published process for the ending
    And no new process is developed for that ending

  Scenario: A customer non-renewal goes to off-boarding
    Given a Product Team has decided not to renew a customer contract
    And the non-renewal is recorded in Sales & customer contracts' register
    When the contract reaches its end
    Then the customer is off-boarded by the published process
    And a written notice is prepared only where the contract requires one

  Scenario: Only the data steps wait for approved data rules
    Given the off-boarding process and the data rules are being drafted in parallel
    And the Records manager has not yet approved the data rules
    When the Contract counsel publishes the process
    Then the process is published without its data steps
    And the data steps are added once the data rules are approved

  Scenario: The data rules and the privacy check reach the tools inside the process
    Given the data rules are approved and Privacy & data protection has checked the data steps
    When the Contract counsel publishes the process
    Then Automation & agent tooling receives the data rules and the privacy check inside the process it automates
