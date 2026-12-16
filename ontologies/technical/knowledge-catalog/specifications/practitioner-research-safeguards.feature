# id: tech:catalog/specification/practitioner-research-safeguards
# status: accepted
# version: 1.0.0
# steward: tech:role/practitioner-research-methodologist
# capability: tech:capability/practitioner-research-safeguards
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# proposed: 1 scenario tagged @proposed stays proposals (approval round 5c)
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/business-support/domain-models/journey-map.md (Setting and maintaining privacy requirements, stage 5),
#          ontologies/technical/domain-models/journey-map.md (Updating practitioner research safeguards after an outside change),
#          ontologies/technical/domain-models/context-map.md (design principles 1 and 2; row "practitioner research methods"),
#          guidelines/product-ontology/04-practitioner-research.md (Safeguards, Proposed),
#          ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 1),
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 18),
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 4)
# rules: tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention (points 1 to 10; Proposed safeguards);
#        bss:catalog/policy/privacy-requirements-published-once-for-every-team;
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything (points 1 and 2)
# Not covered, because undecided: how consent is obtained and in what form it is recorded; which US states' or Canadian law applies;
# the evidence for the draft retention periods (P-12, C-03) and their place in the published retention schedule; how the Technical Team learns of a changed privacy or retention rule;
# how teams learn of a changed safeguard. See Open questions in capabilities/practitioner-research-safeguards.md.
Feature: Practitioner research safeguards

  Scenario: Safeguards set by the Practitioner research methodologist come with the practitioner research methods
    Given privacy requirements that bear on practitioner research have been published
    And the Practitioner research methodologist has set safeguards that follow them
    When a Product Team takes up the practitioner research methods
    Then the safeguards come with the methods
    And each states the published privacy requirements and retention rules it follows

  @proposed
  Scenario: A safeguard drafted with AI help is not a safeguard until the methodologist sets it
    Given an AI agent has drafted a revised safeguard after a privacy requirement changed
    And the Practitioner research methodologist has not set it
    When a Product Team reads the safeguards
    Then the drafted revision is not among them
    And the safeguards set before still stand

  Scenario: The safeguards ask for consent, minimal data, restricted access and defined retention
    Given a Product Team plans interviews of domain practitioners under the safeguards
    When the Practitioner researcher reads them
    Then they ask for informed consent and authorization before recording
    And they ask that only the sensitive data the knowledge needs is recorded
    And they ask that access to recordings and transcripts is restricted
    And they ask that recordings and transcripts are kept for the period Records management & retention sets and deleted when it ends
    And they ask that personal details are kept out of the knowledge catalog and the knowledge graph

  Scenario: The safeguards set no retention period of their own
    Given no retention period is published for practitioner research recordings
    When the Practitioner research methodologist sets the safeguards
    Then the safeguards state no period of their own
    And the period is left to Records management & retention

  Scenario: The safeguards approve no team's research and hold no research records
    Given a Product Team runs practitioner research under the safeguards
    When the research ends
    Then the Technical Team has approved or stopped nothing of the team's research
    And the team holds the research records and carries out the retention rule for them

  Scenario: The safeguards are offered for adoption and bind only where approved or carrying privacy policy
    Given the Practitioner research methodologist has set safeguards
    And Standards has approved none of them as a standard
    When a Product Team decides how to run its practitioner research
    Then the team may adopt the safeguards or not
    And only the safeguards that carry Business Support's privacy policy bind the team

  Scenario: The team doing the research keeps consent and personal data in its own restricted store
    Given a Product Team runs practitioner research under the safeguards
    When a practitioner gives consent and a session is recorded
    Then the team records the consent
    And it keeps the personal data in its own restricted store under the retention schedule
    And the sensitivity of the data follows Business Support's data classification

  Scenario: A privacy referral runs alongside the research and does not stop it
    Given a Product Team has referred a privacy point in its research to Privacy & data protection
    When the referral is still open
    Then the research goes on
    And the referral runs alongside it

  Scenario: Practitioner evidence in the RAG is pseudonymous
    Given a practitioner's evidence is to be recorded in the team's RAG
    When its provenance is written
    Then it is attributed to a pseudonymous research record
    And the practitioner's name stays in the team's restricted research store
