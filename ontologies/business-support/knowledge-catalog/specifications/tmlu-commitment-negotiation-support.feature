# id: bss:catalog/specification/tmlu-commitment-negotiation-support
# status: draft
# steward: TBD
# capability: bss:capability/tmlu-commitment-negotiation-support
# Roles named here are candidate roles from the graph; none is agreed.
# Written for mgmt:journey/product-team-rebuild, stage 5. No scenario covers a negotiation
# that ends without agreement, or a request from a team that is not a Product Team: both
# are open questions in the capability entry.
Feature: TMLU commitment negotiation support
  The negotiation of TMLU commitments between a member and the team is facilitated
  at the team's request. The team keeps the record.

  Scenario: A rebuilt team's member and the team agree commitments with a facilitator
    Given a Product Team that has been rebuilt has asked for facilitation of a TMLU negotiation
    And the negotiation is between one of its members and the team
    When the TMLU facilitator facilitates the negotiation
    And the member and the team agree the member's commitments
    Then the commitments are those the member and the team agreed
    And the team keeps the record in its own TMLU records

  Scenario: Business Support holds no TMLU record
    Given a facilitated TMLU negotiation has ended
    When the team records what was agreed
    Then the record is in the team's own TMLU records
    And Business Support holds no TMLU record
    And what was said in the negotiation stays behind the confidentiality wall

  Scenario: The facilitator supports the process and decides no commitment
    Given the TMLU facilitator is facilitating a TMLU negotiation
    When the facilitator, with the help of AI, offers wording options for a commitment
    Then the member and the team choose the wording, or none of it
    And neither the facilitator nor AI sets, agrees or decides a commitment

  Scenario: A team negotiates a TMLU without asking for facilitation
    Given a Product Team has not asked for facilitation
    When a member and the team negotiate the member's TMLU
    Then the negotiation takes place in the team
    And no approval from Business Support is needed for the TMLU
