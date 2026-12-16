# id: pt:catalog/specification/incident-response
# status: accepted
# version: 1.0.0
# steward: pt:role/incident-coordinator
# capability: pt:capability/incident-response
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/domain-map.md; ontologies/product-team/domain-models/journey-map.md; ontologies/management/domain-models/journey-map.md; bss:catalog/policy/security-incidents-coordinated-below-declared-emergency; mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk; mgmt:catalog/contract/emergency-declaration-and-coordination; pt:catalog/contract/on-call-and-operating-procedures; ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 1, 2)
# Roles are from the graphs (accepted, approval round 4a). No severity levels, response times or classification are stated because none is recorded.
# Not specified because undecided: how an incident is classified; the criteria for passing an incident on for referral;
#          what the team does while a declaration is awaited; how incident status reaches customers.
# Containment that takes the product offline is settled (third open register, conflict A5 / pt3-047 containment-decision-side, option (a),
#          confirmed by The Board, 10 December 2026); its scenarios below are draft.
Feature: Incident response
  Detecting, handling and resolving the product's own incidents, working with
  security operations where security is involved, and passing on for referral an
  incident that crosses teams or cannot wait for consensus.

  # Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?"
  # ("The team keeps handling its own product incidents below that level"); graph description; pt:journey/product-incident.
  Scenario: The team handles its own product incident until service is restored
    Given a failing or degraded product has been detected or reported by a customer
    And the incident is below the level of a declared emergency
    When the Incident coordinator coordinates the handling
    Then the Site reliability engineer diagnoses and resolves the incident in the team
    And service is restored
    And the handled incident is available for post-incident review

  # Domain map, SRE row; bss:catalog/policy/security-incidents-coordinated-below-declared-emergency, point 1;
  # context-map row "SRE | incident handling | Two-way".
  Scenario: A security incident in the product is handled jointly with security operations
    Given an incident suggests that the product's security may be compromised
    When the team reports it to Security operations & incident response in Business Support
    Then the incident is handled jointly with the Security incident responder
    And the team carries out containment and recovery in its own product
    And the team does not decide any notification duty

  # Product Team decisions-steward-survey.md, Product Development 2 ("Incident response in SRE carries a confirmed
  # report into triage and triggers Security incident response").
  Scenario: A confirmed report of a security incident is carried into triage and starts Security incident response
    Given a report suggests that the product's security may be compromised
    When the report is confirmed in Incident response
    Then the incident is carried into triage
    And Security incident response in Business Support is started

  # Product Team decisions-steward-survey.md, Product Development 1.
  Scenario: The Incident coordinator decides a roll-back during an incident and the Delivery engineer carries it out
    Given a product incident is being handled
    And rolling back a release would restore service
    When the Incident coordinator decides the roll-back
    Then the Delivery engineer carries it out through Release planning and rollback
    And no other approval of the roll-back is needed during the incident

  # Product Team decisions-steward-survey.md, Product Development 1; mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk.
  Scenario: A declared emergency's binding decisions reach the Incident coordinator and prevail
    Given the Management Team has declared an emergency that covers a product incident
    And it has made a binding decision for the team
    When the decision reaches the team
    Then it reaches the Incident coordinator through Consensus decisions & escalation
    And it prevails over the team's own incident handling

  # Third open register, pt3-037 (10 December 2026): the closure event reaches the team; mgmt3-067 (P-23): a binding
  # emergency decision lapses at closure, except irreversible outside commitments and the emergency records.
  Scenario: Binding decisions stop prevailing once the emergency is closed
    Given a declared emergency's binding decisions have prevailed over the team's incident handling
    When the closure of the emergency reaches the Incident coordinator through Consensus decisions & escalation
    Then the binding decisions no longer prevail over the Incident coordinator's own decisions
    And anything that was irreversible is not undone

  # Third open register, conflict A5 / pt3-047 containment-decision-side, option (a), confirmed by The Board, 10 December 2026.
  Scenario: The team contains a suspected security incident at once and tells security operations in the same step
    Given an incident suggests that the product's security may be compromised
    And harm is happening now
    When the Incident coordinator contains it, including by taking the product offline
    Then Security operations & incident response is told in the same step
    And the team does not wait for Security operations before acting to stop the harm
    And the evidence is kept and no logs are wiped

  # Third open register, conflict A5 / pt3-047 containment-decision-side, option (a), confirmed by The Board, 10 December 2026.
  Scenario: Once security operations takes part, containment and recovery are its decisions, carried out jointly
    Given Security operations & incident response is taking part in a security incident in the product
    When a containment or recovery decision is needed, including bringing the product back online
    Then the Security incident responder decides it
    And it is carried out jointly with the team in its product
    And a team that disagrees uses Security incident escalation while the decision stands

  # Decisions from review, "What is reserved to the Management Team in an emergency?";
  # mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk, point 3; graph description.
  Scenario: An incident that crosses teams or cannot wait for consensus is passed on for referral
    Given a product incident crosses teams or cannot wait for consensus
    When the Incident coordinator passes it on for referral
    Then the referral is made to the Management Team through Consensus decisions & escalation
    And the team declares no emergency and makes no binding decision itself
    And the team keeps handling its product incident

  # mgmt:catalog/contract/emergency-declaration-and-coordination, guarantee 3; Management policy, point 3.
  Scenario: A referred incident that is not declared an emergency stays with the team
    Given a product incident has been referred to the Management Team
    When the Management Team decides not to declare an emergency
    Then the incident stays with the team below the level of a declared emergency
    And the Incident coordinator keeps coordinating its handling

  # Graph mode reason: "AI detects, diagnoses and applies runbook fixes, but a person must command serious incidents,
  # decide trade-offs and refer them onward"; pt:catalog/contract/on-call-and-operating-procedures, guarantee 3.
  @proposed
  Scenario: A person commands a serious incident and AI applies only approved runbook fixes
    Given an AI agent has detected and diagnosed a product incident
    When a fix is to be applied from a runbook
    Then the AI agent applies it only if the runbook has been approved
    And a trade-off in handling the incident is decided by a person
    And only a person passes the incident on for referral
