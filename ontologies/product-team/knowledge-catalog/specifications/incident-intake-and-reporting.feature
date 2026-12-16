# id: pt:catalog/specification/incident-intake-and-reporting
# status: accepted
# version: 1.0.0
# steward: pt:role/support-specialist
# capability: pt:capability/incident-intake-and-reporting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode and mode reason, role edges),
#          ontologies/product-team/domain-models/context-map.md (rows "reported incidents",
#          "Approved outside messages in a declared emergency"),
#          ontologies/product-team/domain-models/domain-map.md (SRE row; Decisions from review on emergencies
#          and on customer data lost without a security breach),
#          ontologies/product-team/domain-models/journey-map.md (Keeping customers informed during a product incident),
#          ontologies/business-support/domain-models/journey-map.md (Responding to a security incident, stage 1),
#          bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling,
#          mgmt:catalog/contract/brand-corporate-communications-to-customer-support-emergency-messages
# rules: bss:catalog/policy/security-incidents-coordinated-below-declared-emergency (point 1),
#        mgmt:catalog/policy/outside-communications-in-the-corporations-name (points 3 and 4),
#        mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk (points 3 and 4)
# decisions: ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-24:
#            this capability alone delivers the approved emergency message, from Emergency communications
#            coordination; Support request handling no longer does);
#            ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-037)
# Not covered, because undecided: what makes reports point to an incident; whether a suspected security
# incident reported by a customer goes to SRE or straight to Security operations & incident response; how
# status updates and the list of affected customers reach Customer support; out-of-hours reports.
# (How customers are told of a breach is settled, open register pt-056: not through this capability.)
# See Open questions in capabilities/incident-intake-and-reporting.md.
Feature: Incident intake and reporting

  @proposed
  Scenario: Customer reports that point to a product incident are passed to SRE once a person confirms them
    Given customer support requests point to a possible product incident
    When the Support specialist confirms that they point to an incident
    Then the reported incident is passed to SRE
    And nothing is passed to SRE as a reported incident before the Support specialist has confirmed it

  Scenario: Whether a reported incident is a security incident is not decided in Customer support
    Given customer reports suggest that the product's security may be compromised
    When the reported incident is passed to SRE
    Then it is not classified as a security incident in Customer support, and its severity is not decided there
    And it does not decide whether Durion notifies anyone of a breach

  @proposed
  Scenario: Affected customers are told only what a person has approved
    Given an incident affects the team's customers
    And a notice to the affected customers has been drafted
    When the Support specialist approves the notice
    Then the affected customers receive the approved notice
    And no notice reaches them before it is approved

  Scenario: Customers whose data is lost or corrupted without a security breach are kept informed
    Given customer data has been lost or corrupted in the product without a security breach
    When notices to the affected customers are approved while the loss is handled and when it is closed
    Then the affected customers are told what happened, what was done and what it means for them

  Scenario: In a declared emergency the team delivers the Management-approved message to its own customers
    Given the Management Team has declared an emergency
    And Brand & corporate communications has approved the outside message for the team's customers
    When the message reaches Customer support from Emergency communications coordination
    Then the team delivers the approved message, unchanged, to its own customers through this capability
    And it delivers no other message to them as the emergency message

  # Open register 3, pt3-037 (ROUND-2-OUTCOME 2.1, ROUND-3-OUTCOME): the closure event
  # mgmt:event/emergency-declaration-and-coordination/emergency-closed-for-product-team is consumed here.
  Scenario: Once the emergency is closed the team stops delivering emergency messages
    Given the Management Team had declared an emergency
    And the closure of the emergency has reached the team from Enterprise risk
    When a message is to be delivered to the team's customers as the emergency message
    Then it is not delivered as the emergency message
    And the team's messages to its customers go back to the ordinary customer incident notices
