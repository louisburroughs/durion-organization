# id: tech:catalog/specification/research-method-piloting
# status: draft
# steward: TBD
# capability: tech:capability/research-method-piloting
# sources: ontologies/technical/knowledge-graph/graph.yaml (description, mode and mode reason; candidate),
#          ontologies/technical/domain-models/journey-map.md (Releasing a practitioner research method, stages 1 to 5),
#          ontologies/technical/domain-models/context-map.md (design principle 2; section 3 "method pilots"),
#          guidelines/product-ontology/04-practitioner-research.md (Safeguards, Proposed; last paragraph)
# rules: tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention (points 1, 5, 6 and 7; Proposed safeguards);
#        tech:catalog/contract/practitioner-research-safeguards (guarantee 2)
# decisions: ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 7 and 8)
# decisions: ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-055)
# Not covered, because undecided: which Product Team capability records a team's decision on a pilot invitation; how practitioners are found and what follows if too few take part or one withdraws; how the
# pilot result reaches Adoption documentation; whether a data protection impact check is required.
# See Open questions in capabilities/research-method-piloting.md.
Feature: Research method piloting

  Scenario: A designed method is piloted with domain practitioners under the set safeguards
    Given an interview or observation method has been designed
    And the Practitioner research methodologist has set the practitioner research safeguards
    And success criteria for the pilot were written before it started
    And a willing Product Team runs the pilot inside its own practitioner research
    When the Practitioner research methodologist pilots the method with domain practitioners
    Then informed consent and authorization are obtained before anything is recorded
    And observations on how the method worked are recorded for the methodologist to judge

  Scenario: No pilot is held before the safeguards are set
    Given an interview or observation method has been designed
    And its safeguards have been drafted but the Practitioner research methodologist has not set them
    When a pilot with domain practitioners is planned
    Then no session with practitioners is held
    And the draft is put to the Practitioner research methodologist

  Scenario: An assessment drafted with AI help is not a pilot result until the methodologist judges it
    Given an AI agent has drafted an assessment of how a piloted method worked
    And the Practitioner research methodologist has not recorded a judgement
    When the pilot result is asked for
    Then there is no pilot result
    And the drafted assessment is not given in its place

  Scenario: The pilot result holds no practitioner's personal details
    Given the Practitioner research methodologist has judged how a piloted method worked
    When the pilot result is recorded
    Then it says how the method worked
    And it names no practitioner and holds none of their personal details

  Scenario: Piloting offers nothing to Product Teams and runs none of their research
    Given the Practitioner research methodologist has recorded a pilot result
    When the pilot ends
    Then the method has not yet been offered to Product Teams
    And no Product Team's research has been approved or stopped by the pilot

  Scenario: A pilot runs inside a willing Product Team's research, which holds the records
    Given a willing Product Team runs a pilot inside its own practitioner research
    When the pilot's sessions are recorded
    Then the recordings, transcripts and consent are held by that Product Team under the retention rule
    And Practitioner research methods keeps only de-identified findings about the method

  Scenario: A pilot is an open invitation that a Product Team may decline
    Given a new interview or observation method is ready to pilot
    And success criteria for the pilot were written beforehand
    When Research method piloting invites Product Teams to host the pilot
    Then the invitation carries the method description, the success criteria and what is kept as de-identified findings
    And a Product Team accepts or declines by its own consensus, recorded as its own decision
    And no gate applies and no team is obliged to host the pilot

  Scenario: A pilot does not start without success criteria written first
    Given a new interview or observation method is ready to pilot
    And no success criteria have been written for the pilot
    When the pilot is to start
    Then no pilot starts
    And the Practitioner research methodologist writes the criteria first

  Scenario: A pilot is judged against criteria written before it starts
    Given success criteria were written before a pilot started
    When the Practitioner research methodologist judges how the method worked
    Then the judgement is made against those criteria
    And the judgement is recorded in Practitioner research methods as passed or not passed

  Scenario: A method is not offered without a pilot that passed
    Given a new interview or observation method has no recorded pilot result that passed
    When the method is to be passed on for its offer to Product Teams
    Then nothing is passed on
    And the method is piloted, or revised and piloted again
