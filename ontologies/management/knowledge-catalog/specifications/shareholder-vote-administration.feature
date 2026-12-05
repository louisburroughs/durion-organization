# id: mgmt:catalog/specification/shareholder-vote-administration
# status: draft
# steward: TBD
# capability: mgmt:capability/shareholder-vote-administration
# sources: ontologies/management/domain-models/domain-map.md (Existing investor relations),
#          ontologies/management/domain-models/context-map.md (Existing investors & shareholders),
#          ontologies/management/domain-models/journey-map.md (Holding a shareholder or investor vote)
# Not covered, because undecided: which matters need a vote; who may vote, notice, quorum, the majority
# needed and consent in writing (Delaware law and the corporate documents are not in the RAG); where the
# share register is kept; a vote that does not approve the matter; a disputed count; a withdrawn matter.
# No scenario states how a count decides. See Open questions in capabilities/shareholder-vote-administration.md.
# The second and third scenarios rest on the capability's candidate mode (graph); the fourth on a
# candidate journey (mgmt:journey/shareholder-vote), not on a recorded decision.
Feature: Shareholder vote administration

  Scenario: A matter that needs shareholder or investor approval is put to a vote and its outcome is recorded
    Given a matter has been identified as needing shareholder or investor approval
    And those entitled to vote are known
    When the vote is organized and held
    Then the outcome of the vote is recorded

  Scenario: Voting materials do not go out until a role holder has approved them
    Given the notice and voting materials for a vote have been prepared
    When the Investor relations officer has not approved them
    Then nothing is sent to shareholders or investors

  Scenario: An outcome stands only once a role holder has certified it
    Given the votes cast have been counted
    When the Investor relations officer has not certified the outcome
    Then nothing is passed on as the outcome of the vote

  Scenario: The certified outcome is passed on to be recorded and reported
    Given the Investor relations officer has certified the outcome of a vote
    When the vote is complete
    Then the outcome is passed on to be recorded in the corporate records
    And the outcome is passed on to be reported to investors
    And it is passed on as it was certified

  Scenario: Organizing a vote decides neither the matter nor whether it needs a vote
    Given a company-level transaction has been identified as needing a shareholder vote
    When the vote is organized
    Then whether the matter needs a vote is not decided by organizing it
    And the matter is decided only by the votes cast
