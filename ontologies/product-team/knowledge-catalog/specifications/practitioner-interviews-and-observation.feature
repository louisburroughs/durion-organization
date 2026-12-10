# id: pt:catalog/specification/practitioner-interviews-and-observation
# status: draft
# steward: TBD
# capability: pt:capability/practitioner-interviews-and-observation
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description, mode reason, relations);
#          ontologies/product-team/domain-models/journey-map.md (Running a round of practitioner research;
#          Building the ontology of an existing product, stage 14); guidelines/product-ontology/04-practitioner-research.md;
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 4, 5 and 6)
# rules: pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog,
#        tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention
# Decided 7 December 2026: attributed evidence names a pseudonymous research record (Product Ontology 4); consent is
# recorded in Research privacy safeguards before the method choice, and recruitment and any incentive sit here
# (Product Ontology 5); a person is always present in an AI-run session, only a piloted method version is offered, and
# a round finishes on its chosen version unless the safeguards change, with the team told (Product Ontology 6).
# Decided 10 December 2026 (open register 2, tech2-049): in a pilot the team hosts, it recruits here after the
# safeguards and consent are recorded; a withdrawal is recorded in Research privacy safeguards and nothing more is
# recorded from the practitioner. Source: ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-049)
# Not covered, because undecided: in what form consent is obtained; the rules for any incentive; which US state or
# Canadian law applies; too few participants in a round that is not a pilot; records already made when a practitioner
# withdraws.
# See Open questions in capabilities/practitioner-interviews-and-observation.md.
Feature: Practitioner interviews and observation

  Scenario: Interviews and observation answer a research question with findings held as evidence
    Given the Domain modeler has framed a research question from an open modeling choice
    And the safeguards applied to the research have been recorded
    When the Practitioner researcher interviews and observes practitioners, with AI help
    Then the findings on the goal, value, decisions, inputs, outcomes, exceptions and constraints behind the work are recorded as evidence with provenance
    And no finding is treated as a rule of the product

  Scenario: A difference between what practitioners say and what they do is investigated
    Given practitioners describe one way of doing the work
    And they are observed doing it another way
    When the findings are recorded
    Then the difference is recorded as a finding to investigate
    And the product's current software is not taken to define how the work should be done

  Scenario: Interpretations are not approved knowledge until stewards and practitioners validate them
    Given candidate concepts and rules have been drawn from the findings
    When stewards and practitioners have not validated them
    Then they go forward as evidence only
    And none of them is approved knowledge in the catalog

  Scenario: A person leads the research relationship
    Given interviews or observation of practitioners are to be held
    When the sessions are run
    Then the Practitioner researcher leads the relationship with the practitioners
    And AI helps to run, transcribe and analyse the sessions without leading them alone

  Scenario: Findings leave the research without practitioners' personal details
    Given findings are recorded from the research records
    When the findings are passed on as evidence
    Then they carry no practitioner's personal details
    And the research records stay in Knowledge acquisition & practitioner research

  Scenario: Findings are attributed to a pseudonymous research record
    Given findings are recorded from a practitioner's session
    When their provenance is recorded
    Then it names a pseudonymous research record in the RAG
    And the practitioner's name stays in the restricted research store

  Scenario: Practitioners are recruited here, after the safeguards and with consent recorded
    Given the safeguards applied to the research have been recorded
    When practitioners are found and recruited, with any incentive offered
    Then the recruitment is part of this round of interviews and observation
    And no recruited practitioner is recorded before the practitioner's consent is recorded in Research privacy safeguards

  Scenario: Practitioners for a hosted pilot are recruited here
    Given the team hosts a pilot of a Technical Team research method
    And the safeguards and consent have been recorded in Research privacy safeguards
    When practitioners are found for the pilot
    Then the team recruits them in this capability
    And the Technical Team's Practitioner research methods recruits nobody

  Scenario: Nothing more is recorded from a practitioner who has withdrawn
    Given a practitioner's withdrawal has been recorded in Research privacy safeguards
    When a session with that practitioner is to be recorded
    Then nothing more is recorded from the practitioner

  Scenario: An AI-run session always has a person present
    Given a session is to be run with an AI interviewer or observer
    When no person from the team is present
    Then the session is not held

  Scenario: Only a piloted method version is used
    Given a version of a research method has not been piloted
    When the team chooses a method for a round
    Then that version is not offered for the round

  Scenario: A round finishes on the method version it chose
    Given a round of research has chosen a method version
    And a new version of the method is released during the round
    When the safeguards have not changed
    Then the round finishes on the version it chose
    And the team is told of the new version

  Scenario: A change of safeguards moves the round to a new version
    Given a round of research has chosen a method version
    When a new version is released because the safeguards changed
    Then the round moves to the new version
    And the team is told
