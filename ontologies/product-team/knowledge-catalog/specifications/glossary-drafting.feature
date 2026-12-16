# id: pt:catalog/specification/glossary-drafting
# status: accepted
# version: 1.0.0
# steward: pt:role/domain-modeler
# capability: pt:capability/glossary-drafting
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/product-team/knowledge-graph/graph.yaml (description and mode reason);
#          ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 10);
#          guidelines/product-ontology/08-how-to-build.md (step 8); guidelines/product-ontology/README.md (rules 2 and 5)
# rules: pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog; tech:catalog/policy/engineering-principles-domain-modelling (EP-DOM-02, EP-DOM-07); tech:catalog/policy/engineering-principles-ai (EP-AI-08)
# Not covered, because undecided: which languages terms are drafted in; who verifies an identifier format;
# how terms from help content reach the glossary. See Open questions in capabilities/glossary-drafting.md.
Feature: Glossary drafting

  Scenario: A drafted term goes forward only after the Domain modeler has reviewed it
    Given AI has drafted a term entry from the evidence
    When the Domain modeler has not reviewed it
    Then the entry does not go forward to Meaning approval

  Scenario: A term is ready only when it says what it is, what it is not and which domain owns it
    Given a drafted term entry states a definition
    And it does not name the domain that owns the term
    When the Domain modeler considers whether it is ready
    Then it is not put forward to Meaning approval

  Scenario: An identifier format is stated only once it is verified
    Given a term has a human-facing identifier
    And no identifier format for it has been verified
    When the term entry is drafted
    Then the entry states no identifier format
    And it says to ask for the identifier as entered

  Scenario: Each meaning of an overloaded word gets its own term
    Given a word is used with two different meanings in the evidence
    When the terms are drafted
    Then each meaning has its own term entry

  Scenario: A drafted term is not approved meaning
    Given the Domain modeler has put a term entry forward
    When the term has not been approved through Meaning approval
    Then the term is not part of the approved catalog
    And no member and no AI agent acts on it as approved meaning
