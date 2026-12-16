# id: mgmt:catalog/specification/role-and-pay-frameworks
# status: accepted
# version: 1.0.0
# steward: mgmt:role/people-and-pay-framework-steward
# capability: mgmt:capability/role-and-pay-frameworks
# decision: mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5c (specifications)
# sources: ontologies/management/domain-models/domain-map.md (Human Resources hiring and pay model;
#          Decisions from review: roles and base pay, earning more than base pay, other countries, South Carolina rates),
#          ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 11, Human Resources 12),
#          ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-025),
#          ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-41, R-33)
# rules: mgmt:catalog/policy/published-roles-and-base-pay
# Not covered, because undecided: adjustment bands for high-wage US areas (P-41: decided later), the inflation measure,
# the pay data sources, what a team does while a requested role is decided, and whether a rate is
# yearly or hourly.
# See Open questions in capabilities/role-and-pay-frameworks.md.
Feature: Role and pay frameworks

  Scenario: A team finds the role and its base pay when it opens a vacancy
    Given the Management Team has determined the roles and their base pay rates
    And they are published on the company intranet
    When a Product Team opens a vacancy for a published role
    Then the team can see the base pay rate for that role
    And the vacancy carries the published rate for the role

  Scenario: A US role is benchmarked to the South Carolina market wherever the person works
    Given a role is published for the US
    When its base pay rate is determined
    Then the rate is based on the South Carolina market
    And the benchmark does not say where the person hired into the role works

  Scenario: A role in another country is benchmarked to the corporate headquarters' market there
    Given Durion has a corporate headquarters in another country or region
    When the base pay rate for a role in that country or region is determined
    Then the rate is based on the market of the corporate headquarters in that country or region
    And the South Carolina rates do not carry over

  Scenario: Base pay stays the published rate and extra earnings come from profit sharing
    Given a team member holds a published role
    When the member's team allocates part of its profit participation to bonuses
    Then the member's base pay stays the published rate for the role
    And the extra earnings are profit sharing, not a change to base pay

  # Third open register, P-41 (The Board, 10 December 2026)
  Scenario: One published rate applies everywhere in the US until high-wage areas are decided
    Given a role is published for the US
    And a person hired into the role will work in a high-wage area of the US
    When the person's base pay is set
    Then it is the one published rate for the role

  # Third open register, R-33 (The Board, 10 December 2026)
  Scenario: The board sets a successor CEO's or CTO's base pay at appointment
    Given the board is appointing a successor CEO or CTO
    When the successor's base pay is set
    Then the board sets it at appointment, on a proposal benchmarked to the South Carolina market
    And the Corporate secretary records it

  Scenario: The published rates carry the yearly inflation adjustment
    Given the yearly inflation adjustment has been agreed as a change to the frameworks
    When the adjusted rates are published on the company intranet
    Then every role still has a known, published base pay rate
    And teams hire within the adjusted rates from then on

  Scenario: The yearly adjustment is agreed by consensus once costed
    Given the yearly inflation adjustment of the published rates is prepared
    And its cost has not been worked out
    When the adjustment is put to the Management Team
    Then the frameworks are not changed
    And they are changed only once the costed adjustment is agreed by Management Team consensus

  # open register-2 pt2-025 (Board answer 6)
  Scenario: The frameworks hold no bonus rules
    Given a team designs its bonus structure
    When it reads the rules it must design within
    Then it reads the corporate bonus rules drafted in Governance
    And the role and pay frameworks give it roles and base pay only, and no bonus rules

  Scenario: Competencies are published with each role
    Given the Management Team publishes a role
    When the role is published on the company intranet
    Then the role's competencies are published with it
    And the Technical Team's skills framework is read to check that it fits them

  Scenario: A team may request a role that is not published
    Given the role a team needs is not in the published frameworks
    When the team requests the role
    Then the Management Team decides whether to publish it

  Scenario: Announcements follow publication and name nobody
    Given the frameworks have been changed
    When the change is announced
    Then the announcement comes after the frameworks are published
    And it names no person
