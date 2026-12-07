# id: mgmt:catalog/specification/offering-filings
# status: draft
# steward: TBD
# capability: mgmt:capability/offering-filings
# sources: ontologies/management/domain-models/domain-map.md (New investor relations; Decisions from
#          review, legal advice from a third-party expert service),
#          ontologies/management/domain-models/context-map.md (Securities regulators; New investor
#          relations to Existing investor relations, "Investor handover once committed"),
#          ontologies/management/domain-models/journey-map.md (Raising capital from new investors, stage 6),
#          ontologies/management/knowledge-graph/graph.yaml (candidate mode, provider and role contributions)
# rules: mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
# Also: ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 14, 15)
# Not covered, because undecided: which filings an offering needs and by when; how the outside legal
# service is engaged; a shortfall never made good; who signs. See Open questions in
# capabilities/offering-filings.md.
Feature: Offering filings

  Scenario: An offering filing is submitted once the accountable role holder has approved it
    Given the outside legal service has prepared an offering filing on the Investor relations officer's instruction
    And the Investor relations officer has reviewed and approved the filing
    When the filing is submitted
    Then the securities regulators have the offering filing

  Scenario: A prepared filing is not submitted until it is approved
    Given the outside legal service has prepared an offering filing
    And the Investor relations officer has not approved it
    When the filing is to be submitted
    Then the filing is not submitted

  Scenario: The financial information in a filing comes from Accounting & financial reporting
    Given an offering filing needs financial information
    When the filing is prepared
    Then the financial information in it is what the Financial controller supplied

  Scenario: A committed investor is handed over to existing investor relations
    Given an investor has committed by signing the financing documents
    And the investor's capital has been received
    When the investor is handed over
    Then the investor is with Existing investor relations
    And the investor record continues from first contact

  Scenario: An investor who has not committed is not handed over
    Given a prospective investor has not committed
    When investors are handed over to Existing investor relations
    Then that prospective investor stays with New investor relations

  Scenario: An investor is handed over only after the capital is received
    Given an investor has signed the financing documents
    And the investor's capital has not arrived, or has fallen short
    When investors are handed over to Existing investor relations
    Then that investor stays with New investor relations

  Scenario: The filing is submitted here after outside counsel prepares it and the gate clears it
    Given outside counsel has prepared an offering filing
    And the compliance gate has cleared it
    And the Investor relations officer has approved it
    When it is submitted
    Then New investor relations submits it to the securities regulators
    And its timing follows the law, not the receipt of the capital

  Scenario: A regulator inquiry goes to Compliance
    Given a securities regulator questions an offering filing
    When the inquiry reaches New investor relations
    Then it is not answered here
    And Compliance takes it over
