# id: pt:catalog/specification/customer-discovery-research
# status: accepted
# version: 1.0.0
# steward: pt:role/customer-insight-steward
# capability: pt:capability/customer-discovery-research
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (the capability, its mode, its edges to Product design & UX
#          and to the Product designer and Practitioner researcher roles);
#          ontologies/product-team/domain-models/journey-map.md ("Researching customer problems", stages 1 to 4;
#          "Proposing a new product or ontology", stage 2);
#          ontologies/product-team/domain-models/context-map.md ("Customer feedback & discovery | Product roadmap & improvement | feedback & needs");
#          ontologies/product-team/domain-models/domain-map.md (Product Evolution, "The Management Team decides whether to authorize a new venture");
#          bss:catalog/policy/privacy-requirements-published-once-for-every-team (points 2 and 4)
# decisions: ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 9);
#            ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-52: draft policy content,
#            needs evidence; P-57: draft, needs evidence only in part, see the scenario comment);
#            ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-42, C-03: draft, needs evidence);
#            ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-057)
# Not specified because undecided: how findings cross to Product design & UX or Knowledge acquisition & practitioner
#          research (no context-map row); what happens when too few customers take part or a participant withdraws.
#          See Open questions in capabilities/customer-discovery-research.md.
Feature: Customer discovery research
  Actively exploring customer problems through interviews, surveys and observation,
  beyond what arrives as feedback.

  Scenario: Findings on a customer problem are available to product design
    Given the team needs to understand a customer problem that feedback alone does not explain
    And a research question has been framed
    When the Customer insight steward explores the problem with customers through interviews, surveys or observation
    Then findings on the customer problem are recorded against the research question
    And the findings are available to product design

  Scenario: Findings are not a need for the roadmap
    Given findings on a customer problem have been recorded
    When the findings are asked for as a need for the roadmap
    Then the findings are not given as a stated need
    And a need reaches the roadmap only once it is stated in Customer need synthesis

  Scenario: Customer research is done within the published privacy requirements
    Given Business Support has published privacy requirements
    When the Customer insight steward recruits customers for research
    Then the research is done within the published privacy requirements
    And no draft or unpublished requirement is treated as a requirement

  Scenario: Findings are evidence for an opportunity assessment and decide nothing
    Given a new product idea is being assessed
    And findings on the problems of the customers it would serve have been recorded
    When the Customer insight steward supplies the findings as evidence of customer needs for the opportunity assessment
    Then the findings support the claims about who the product would serve
    And the findings decide nothing about the venture

  Scenario: Research for a new product idea sits here, including among non-customers
    Given a new product idea is being assessed
    And the customers it would serve include people who are not customers of the existing product
    When the Customer insight steward explores their problems
    Then the research is done in Customer feedback & discovery under the Research privacy safeguards, widened to cover it
    And the new market is studied in Marketing, not in this capability

  # Open register 3, P-57 (The Board, 10 December 2026; draft). Voluntary taking part, withdrawal and the points explained first
  # are supported in part by pt:rag/research-note-research-participants-consent-and-payments (findings 2 and 4);
  # still needs evidence: state law, Canadian privacy law, and consent rules for non-customers (pt5-083).
  Scenario: Discovery research follows the safeguards
    Given a discovery study is to be held with customers
    When a participant is approached
    Then taking part is voluntary and does not affect the service the customer gets
    And the purpose, the recording, who will see the material and how long it is kept are explained before the session
    And what is gathered is used for discovery only
    And the findings name needs, never a person

  # Open register 3, P-52 (The Board, 10 December 2026; draft, needs evidence); consent records follow P-12
  # (open register 4, C-03, The Board, 11 December 2026).
  Scenario: Recordings are deleted 90 days after the findings are written
    Given findings from a discovery session have been written
    And no legal hold applies to the session material
    When 90 days have passed since the findings were written
    Then the recordings of the session are deleted
    And masked notes and transcripts are kept for 2 years
    And the consent records are kept as long as the material they cover plus 12 months

  # Open register 4, P-42 (The Board, 11 December 2026; draft, needs evidence).
  Scenario: Research material is used beyond the safeguards only with fresh consent and the team's consensus
    Given research material from a discovery study is held
    And a use beyond the safeguards is proposed
    When the Customer insight steward brings the proposed use
    Then the material is used that way only if the participant has given fresh, separate consent for the new use
    And the team has agreed the use by consensus, recorded by the Consensus facilitator
    And otherwise the material is not used beyond the safeguards

  Scenario: Non-customers are approached only where the team has agreed by consensus
    Given a discovery study would approach people who are not customers
    When the study is planned
    Then nobody is approached until the team has agreed by consensus, for that study, who is approached and how
    And a person reached through a customer, partner or other organisation is approached only if that organisation has agreed too
