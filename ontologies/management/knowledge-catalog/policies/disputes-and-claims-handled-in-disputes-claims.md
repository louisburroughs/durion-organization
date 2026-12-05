---
id: mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [mgmt:subdomain/disputes-claims, mgmt:capability/lawsuit-and-claim-intake, mgmt:capability/defence-direction, mgmt:capability/outside-counsel-instruction, mgmt:capability/dispute-settlement-and-resolution]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
---

# Disputes and claims of the corporation are handled in Disputes & claims

Draft. Not agreed until the steward approves it.

Disputes and litigation are an activity for the corporation and sit in the Management Team, in Disputes & claims; Business Support's Legal domain advises and supports the case and does not run it.

1. **Where disputes sit.** Receiving lawsuits and claims, directing the defence, instructing outside counsel and pursuing claims sit in Disputes & claims (Risk & Compliance, Management Team).[^1]
2. **Business Support advises and supports.** Business Support's Legal domain keeps advising Product Teams and supports the case; it does not direct the defence or instruct counsel for a dispute.[^2]
3. **Every claim, whoever the other party.** Disputes & claims covers every claim by or against the company, whoever the other party is.[^3]
4. **Chargebacks.** A card chargeback is handled as routine in Revenue collection & billing operations and is taken over in Disputes & claims only if it becomes a legal claim, which is when the third-party billing provider hands the issue back to Durion.[^4]
5. **Legal hold.** Disputes & claims may request a legal hold directly from Business Support's Records management & retention.[^5]
6. **Legal judgement comes from outside counsel.** Where the substance of the work is legal advice or legal judgement, outside legal counsel provides it, and a Management role instructs them and approves or works with the result.[^6]

This entry states where the work sits. It does not state who decides to settle, at what level the board is involved, who pays a settlement or judgment, or anything the law requires (see Open questions).

## Classification

`application-policy`: choices recorded in the domain map's "Decisions from review" table, which a later decision could change.

## Related rules

- [Who may request a legal hold](../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md) (Business Support Team, draft): point 5 from the side that receives the request.
- [Legal advice comes from a third-party expert service](../../../business-support/knowledge-catalog/policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft): the same choice on Business Support's side.
- [Contracts above a delegated signature limit are signed in Governance](contracts-above-delegated-limits-signed-in-governance.md) and [The list of who may bind the company is kept in Governance](signing-authority-kept-in-governance.md) (Management Team, draft): they bear on who signs a settlement.
- [Buying for the corporation sits in Procurement and is paid through Payables](corporate-buying-sits-in-procurement.md) (Management Team, draft): it bears on engaging and paying outside counsel.
- [Compliance leads every government inquiry or audit as the single point of contact](compliance-leads-every-government-inquiry.md) (Management Team, draft): an inquiry is not a claim.

## Open questions

- Who in the Management Team decides to settle, and at what level the board is involved, is not recorded (gap in `mgmt:journey/lawsuit-defence`, stage 6).
- No capability names paying a settlement or judgment (gap in the same journey, stage 8).
- How much control an insurer takes over a defence depends on the policy; nothing is recorded (gap in `mgmt:journey/insurance-claim`, stage 3).
- The point at which a vendor issue becomes a claim is not defined, unlike a chargeback (gap in `mgmt:journey/vendor-performance-issue`, stage 4).
- A claim by an employee or former employee "leads to" Employment & separation (journey); how the two share it, and what personal data crosses, is not recorded.
- No context-map row carries legal papers from Governance (registered agent, official mail) to Disputes & claims, or a claim's exposure and outcome to Accounting & financial reporting or to Governance.
- Whether the settlement of a dispute is a "contract" tested against a delegated signature limit, and which limit applies to a matter of the corporation's own, is not recorded; the limits have no values.

[^1]: `ontologies/management/domain-models/domain-map.md`, Decisions from review, "Who owns disputes and litigation ...?" and "Which Management subdomain holds disputes and litigation?"; Risk & Compliance, Disputes & claims row.
[^2]: Same decisions; `ontologies/management/domain-models/context-map.md`, section 3, Business Support Team, Disputes & claims, "Legal advice and case support on disputes and litigation".
[^3]: Domain map, Decisions from review, "Where do card chargebacks end and disputes begin, and does Disputes & claims cover claims against parties other than suppliers?".
[^4]: Same decision and "When does a card chargeback become a legal claim?"; context map, section 1, Revenue collection & billing operations to Disputes & claims, "Chargebacks the billing provider hands back".
[^5]: Domain map, Decisions from review, "Who may request a legal hold?"; context map, section 3, Business Support Team, Disputes & claims, "Legal hold requests".
[^6]: Domain map, Decisions from review, "Does the Management Team get its legal advice in-house or from an outside expert service?"; context map, section 3, External legal counsel, Disputes & claims, "Instructions on disputes and litigation; advice and representation back".
