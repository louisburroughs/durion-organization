# id: pt:catalog/specification/post-incident-review
# status: accepted
# version: 1.0.0
# steward: pt:role/incident-coordinator
# capability: pt:capability/post-incident-review
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 2 scenarios tagged @proposed stay proposals (approval round 5c)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/product-team/domain-models/context-map.md; ontologies/product-team/domain-models/journey-map.md; ontologies/management/domain-models/journey-map.md; mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk; bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling; ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 3)
# Roles are from the graphs (accepted). "Blameless" rests on the accepted Incident coordinator role and the accepted stage name of pt:journey/product-incident.
# Not specified because undecided: how lessons from a declared emergency reach the continuity plan and the risk register;
#          whether committing to fixes is a decision of the team by consensus;
#          which incidents are reviewed.
Feature: Post-incident review
  Reviewing incidents and turning what was learned into fixes for the product.

  # Graph description; context-map row "SRE | Product engineering | fixes, sandbox environments" ("Incidents become fixes");
  # pt:journey/product-incident, stages 7 and 8.
  @proposed
  Scenario: A handled incident is reviewed and the committed fixes pass to Product engineering
    Given a product incident has been handled in Incident response
    When the Incident coordinator holds the post-incident review
    Then the causes of the incident are agreed by the people taking part
    And the fixes they commit to pass to Product engineering to be built

  # Graph mode reason: "AI assembles the timeline and drafts findings; people must agree honestly on causes and which fixes to commit to."
  @proposed
  Scenario: Findings drafted by AI are not the review's findings until people agree on them
    Given an AI agent has assembled the incident's timeline and drafted findings
    When the people taking part have not yet agreed on the causes
    Then no cause is recorded as agreed
    And no fix is committed to

  # Incident coordinator role description ("its blameless review"); pt:journey/product-incident, stage 7, "Blameless post-incident review".
  Scenario: The review is blameless
    Given a product incident is being reviewed
    When its causes are agreed
    Then the findings state causes in the product and in how it is run
    And no member is named as to blame

  # pt:journey/security-incident-product-side, stage 7, "Joint post-incident review"; row "SRE | incident handling | Two-way".
  Scenario: A security incident in the product is reviewed jointly with security operations
    Given a security incident in the product has been handled jointly with Security operations & incident response
    When the team reviews the product side of the incident
    Then the Security incident responder takes part in the review
    And the fixes to the product that the team commits to pass to Product engineering

  # mgmt:catalog/policy/cross-team-emergencies-declared-in-enterprise-risk, points 1 and 2;
  # gap on stage 7 of mgmt:journey/cross-team-emergency ("the post-incident reviews belong to the teams").
  Scenario: After a declared emergency the team reviews its own product side
    Given a declared emergency that involved the product has been closed and returned to the team
    When the team holds its post-incident review
    Then the review covers the product side of the incident
    And it does not review or change the binding decisions made in Enterprise risk

  # Technical decisions-steward-survey.md, Delivery Practices & Tooling 3: a lesson from an incident goes directly into
  # Incident practice guidance as an input; Product Team innovation intake leaves the journey.
  Scenario: Lessons for reliability practice go directly to Incident practice guidance
    Given the people taking part have agreed a lesson for reliability practice
    When the review's results are handed over
    Then the lesson goes to Incident practice guidance in the Technical Team as an input
    And it does not pass through Product Team innovation intake
