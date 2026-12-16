# id: pt:catalog/specification/research-privacy-safeguards
# status: accepted
# version: 1.0.0
# steward: pt:role/practitioner-researcher
# capability: pt:capability/research-privacy-safeguards
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml; ontologies/business-support/domain-models/journey-map.md
#          (Setting and maintaining privacy requirements, stage 5); ontologies/product-team/domain-models/journey-map.md
#          (Running a round of practitioner research, stages 3 and 7);
#          ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 5);
#          ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 1);
#          ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 18)
# rules: bss:catalog/policy/privacy-requirements-published-once-for-every-team,
#        bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
# Decided 7 December 2026 (Product Ontology 5): the safeguards, including recording consent, come before the research
# method is chosen; a new product's start uses them at its stage 5. (Knowledge Engineering 1): the Technical Team's
# safeguards are offered for adoption and bind only where Standards approves them or they carry Business Support's
# privacy policy. (Data Management & Security 18): personal data is kept in the team's own restricted store under the
# retention schedule, at the data classification's sensitivity; a privacy referral runs alongside the work.
# Decided 10 December 2026 (open register 2, bss2-014): two restricted stores, each with one holder: the restricted
# research store in Knowledge acquisition & practitioner research, the product research repository in Product design & UX.
# (open register 2, tech2-049): a withdrawal is recorded here and nothing more is recorded from the practitioner.
# Sources: ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-014);
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-049)
# Decided 10 December 2026 (third open register, P-60; draft): consent is written or electronic, with
# a separate yes for recording and for an AI agent taking part. Evidence: pt:rag/research-note-research-participants-consent-and-payments,
# findings 2 and 4; the form and the separate yes for an AI agent still need evidence.
# Decided as draft (third open register, P-12, P-52 and K-20; fourth open register, pt4-065 and The Board's C-03,
# 11 December 2026; needs evidence): the periods the restricted research store applies, cited, not set here.
# Decided as draft (fourth open register, P-42, 11 December 2026): no use beyond the safeguards without fresh,
# separate consent and the team's consensus.
# Sources: ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-12, P-52);
#          ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-20);
#          ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (C-03, P-42)
# Not covered, because undecided: which US state
# (or Canadian) law applies; the period for a record kind neither P-12 nor P-52 covers; what happens to records
# already made when a practitioner withdraws (Business Support's privacy policy).
# See Open questions in capabilities/research-privacy-safeguards.md.
Feature: Research privacy safeguards

  Scenario: The published privacy requirements are applied to the team's practitioner research
    Given privacy requirements approved by the Privacy officer have been published in Privacy & data protection
    And the team plans practitioner research
    When the Practitioner researcher applies the requirements to the research
    Then the research applies the published requirements as they are
    And the team decides for itself how to meet them

  Scenario: A requirement that is not approved is not applied as a requirement
    Given a privacy requirement is still a draft
    When the Practitioner researcher applies the requirements to the research
    Then the draft is not treated as a requirement of the research

  Scenario: Asking for help with a requirement is not asking for approval
    Given the Practitioner researcher is unsure what a published requirement means for the research
    When the Practitioner researcher asks Privacy & data protection for an explanation or help
    Then the team receives the explanation or help
    And the research is neither approved nor refused through that request

  Scenario: Research records are kept by the retention schedule, not by a period of the team's own
    Given research records are held in Knowledge acquisition & practitioner research
    When the team decides how long to keep them
    Then they are kept for the period set for their kind in Records management & retention
    And the team sets no period of its own

  Scenario: Research records under a legal hold are not disposed of
    Given research records are held in Knowledge acquisition & practitioner research
    And a legal hold covers them
    When their disposal is considered
    Then the records are kept
    And they are not disposed of until the hold is lifted

  Scenario: The safeguards come before the research method is chosen
    Given the team plans a round of practitioner research
    When the safeguards applied to the research have not been recorded
    Then no research method is chosen for the round
    And no practitioner is recruited

  Scenario: Consent is recorded as part of the safeguards before anyone is recorded
    Given the safeguards applied to the research have been recorded
    And a practitioner's consent to take part and to be recorded has not been recorded
    When the practitioner is to be interviewed, observed or recorded
    Then the practitioner is not recorded

  Scenario: The Technical Team's safeguards bind only where Standards approves them or they carry the privacy policy
    Given a safeguard for practitioner research is offered from the Technical Team's Practitioner research methods
    And Standards has not approved it
    And it does not carry Business Support's privacy policy
    When the team applies safeguards to its research
    Then the team decides whether to adopt that safeguard
    And the published privacy requirements still apply to the research

  Scenario: Research personal data is kept in the team's own restricted store
    Given the research gathers personal data from practitioners
    When the team keeps that data
    Then it is kept in the team's own restricted store
    And it is kept under the retention schedule
    And its sensitivity is the one Business Support's data classification gives it

  Scenario: A privacy referral runs alongside the research and does not stop it
    Given the team's research has been referred to Privacy & data protection
    When the referral has not yet been answered
    Then the research goes on under the safeguards applied to it

  Scenario: Practitioner research data and usability session material are kept in two stores, each with its holder
    Given the team holds personal data from practitioner research
    And the team holds usability and research session material
    When the team keeps them
    Then the practitioner research personal data is kept in the restricted research store held in Knowledge acquisition & practitioner research
    And the usability and research session material is kept in the product research repository held in Product design & UX
    And each store has one named holder under the retention schedule

  Scenario: A withdrawal is recorded and nothing more is recorded from the practitioner
    Given a practitioner's consent has been recorded
    When the practitioner withdraws
    Then the withdrawal is recorded as part of the safeguards
    And nothing more is recorded from that practitioner

  # Basis: third open register, P-60 (FINAL-SET.md, 10 December 2026; draft policy content). Evidence: pt:rag/research-note-research-participants-consent-and-payments,
  # findings 2 and 4; the form and the separate yes for an AI agent still need evidence
  Scenario: Consent is written, with a separate yes for recording and for an AI agent
    Given a practitioner is to take part in a session
    When the practitioner's consent is recorded as part of the safeguards
    Then it is recorded only in written or electronic form, before the session
    And it states what the research is for, what is recorded, who may see it, how long it is kept and that it can be withdrawn
    And a separate yes is recorded for recording the session and for an AI agent taking part

  # Basis: third open register, P-12, P-52 and K-20; fourth open register, pt4-065 and C-03 (draft, needs evidence)
  Scenario: The restricted research store applies the periods of the retention schedule
    Given research records are held in the restricted research store
    And no legal hold covers them
    When their periods are applied
    Then a session recording is disposed of 90 days after its findings are written
    And masked notes and transcripts are kept 2 years
    And other raw material is disposed of 12 months after the study ends
    And a consent record is kept as long as the material it covers plus 12 months
    And the team sets none of these periods itself

  # Basis: fourth open register, P-42 (The Board, 11 December 2026; draft)
  Scenario: Research material is not used beyond the safeguards without fresh consent and the team's consensus
    Given research material is held under the safeguards applied to it
    And the participant has not given fresh, separate consent for a new use
    When someone asks to use the material for that new use
    Then the material is not used for it
    And the use waits for the participant's fresh consent and the team's consensus, recorded by the Consensus facilitator

  # Basis: fifth open register, pt5-058 (11 December 2026; Proposal), with P-42
  Scenario: Fresh consent for a new use is recorded where the first consent was recorded
    Given a practitioner's consent to take part was recorded in Research privacy safeguards
    And the team has agreed a new use of the practitioner's research material by consensus, recorded by the Consensus facilitator
    When the practitioner gives fresh, separate consent to that use
    Then the fresh consent is recorded in Research privacy safeguards with a reference to the consensus record
    And the material may be used for that use only
