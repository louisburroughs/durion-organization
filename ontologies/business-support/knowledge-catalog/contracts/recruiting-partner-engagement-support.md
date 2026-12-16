---
id: bss:catalog/contract/recruiting-partner-engagement-support
status: accepted
steward: bss:role/recruiting-partner-liaison
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/recruiting-partner-engagement-support
graph_nodes: [bss:capability/recruiting-partner-engagement-support]
sources: [bss:catalog/capability/recruiting-partner-engagement-support, bss:catalog/specification/recruiting-partner-engagement-support, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/journey-map.md, ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 10 and 12), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-041), ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-074), ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-054), ontologies/business-support/domain-models/decisions-steward-survey.md (bss3-025)]
---

# Recruiting partner engagement support: capability contract

Promises a team that has chosen a recruiting partner help to engage it, through to agreed terms and a signed contract. It sits in Recruiting partner sourcing. The team is the buyer.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Request for help engaging a partner | That the team has chosen a partner and wants help engaging it | Membership & hiring (Product Team), as `pt:event/member-selection-and-hiring/partner-engagement-help-requested` (bss3-025; bss5-054) | no | always |
| The chosen partner | Which recruiting partner the team chose (a business, not a person) | The requesting team | no | always |
| The partner's terms | What the partner offers and asks | Recruiting partners & agencies (external party, through an anti-corruption layer) | no | always |
| Partner contract draft | The drafted contract | Contract support (Legal), provided by a third-party expert service | no | always |
| Delegated signature and outside-buying limits | The limits a contract and an order must fit; set relative to the team's approved yearly budget (P-31; no separate Business Support limit, P-05); *Proposed:* the upper dollar cap, not yet set (K-18) | Governance (Management Team), published in Service catalog & service levels | no | always |
| Privacy impact check result | Whether the partner's handling of personal data passed | Privacy & data protection (`bss:capability/data-protection-impact-checks`; People Enablement 10); read from `bss:event/data-protection-impact-checks/privacy-check-result-approved`, emitted by `approve-privacy-check-result`, with the partner (for a sole trader, the firm's trading name only), the result and the date, never the assessment's detail (fourth open register, bss4-054) | no | when the partner will handle personal data |
| Vendor security check result | Whether the partner meets the vendor security requirements | Security policy & risk (`bss:capability/vendor-security-requirements`; People Enablement 10; open register bss-041); read from `bss:event/vendor-security-requirements/vendor-assessment-result-approved` (third open register, bss3-024) | no | when the partner will handle personal data |
| Risk acceptance or exception | The owning team's written, time-limited acceptance of the risk within appetite where the policy allows it, or an exception recorded in Security policy & risk | The owning team; Security policy & risk | no | only when a check has failed |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Agreed terms | The terms agreed with the partner | The requesting team, sent to the team as one notice, `bss:event/recruiting-partner-engagement-support/partner-contract-signed` (bss5-054) | no |
| Signed partner contract | A contract in place with the partner | The requesting team, sent to the team as one notice, `bss:event/recruiting-partner-engagement-support/partner-contract-signed` (bss5-054); the partner | no |
| Contract for Management Team signature | A contract above the delegated limits | Governance (Management Team), by way of Contract support | no |

## Preconditions

1. The team has chosen a recruiting partner (scenario "A team engages the recruiting partner it chose").
2. The team has asked Business Support for help engaging it (same scenario).
3. For a partner who will handle personal data: it has passed the privacy impact check and the vendor security check, or, where a check failed, the owning team has accepted the risk in writing, for a limited time and within appetite, where the policy allows it, or an exception is recorded in Security policy & risk (scenarios "A partner who will handle personal data is engaged only after both checks" and "A partner who fails a check is not engaged"; People Enablement 10, as amended in review).

## Guarantees

1. Terms are agreed and a signed contract with the partner is in place; from then on the partner is the team's vendor, which the team manages itself (scenario "A team engages the recruiting partner it chose").
2. A contract within the delegated signature limits is signed under that authority (scenario "A partner contract within delegated limits is signed under that authority").
3. A contract above the limits goes to the Management Team for signature, and the team is helped to get it there (scenario "A partner contract above delegated limits goes to the Management Team").
4. The Product Team places the order within its limits, its purchasing role approving it within the published limits; a retained or success fee may pass to the Management Team's Payables before receipt; Payables pays and matches the invoice; Business Support does not buy (scenario "The team buys the partner's service"; People Enablement 12, owned by Finance).
5. Drafting and negotiating the contract sits in Contract support; this capability asks for that work and does not do it (entry, "Exceptions").
6. A partner who fails a check is not engaged, unless the risk is accepted or an exception recorded as precondition 3 allows; nobody accepts a risk above appetite. Otherwise the team is helped to seek another partner (scenario "A partner who fails a check is not engaged"; People Enablement 10).
7. A change to the privacy or vendor security requirements starts a re-check of an engaged partner who handles personal data (scenario "A changed requirement starts a re-check"; People Enablement 10).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has not chosen a partner | `bss.not-ready.recruiting-partner-not-chosen` | No engagement starts | Chooses a partner (with `bss:capability/recruiting-partner-search` if it wants), then asks again |
| *Proposed.* It cannot be told whether the contract is within or above the delegated limits, because the limits have no values | `bss.undecided.delegated-limit-values` | No contract is signed on an assumed limit | Raises the open question (known gap in `CLAUDE.md`) |
| No approved privacy impact check result is recorded for a partner who will handle personal data | `bss.not-found.no-privacy-check-recorded` | The partner is not engaged | Asks Privacy & data protection for the check, then goes on |
| No vendor security check result exists for a partner who will handle personal data | `bss.not-found.no-vendor-check-result` | The partner is not engaged | Asks for the check, then goes on |
| The partner failed a check and no risk acceptance or recorded exception covers it | `bss.declined.recruiting-partner-failed-checks` | The partner is not engaged | Seeks another partner, or the owning team accepts the risk where the policy allows it |
| *Proposed.* The partner stops before terms are agreed | Open | Open: no source covers it | Open |
| *Proposed.* Contract support's third-party expert service cannot deliver the draft | Open: a code for Legal to define | Open | Open |

## Rules enforced

No rule entry of People Enablement's own (entry, "Rules it depends on"). The rules it leans on are not yet catalog entries:

- Contract signature: delegated authority within limits; above them, Management Team signature (domain map, Scope decisions): guarantees 2 and 3. Owned in Legal and the Management Team.
- The Product Team buys, Business Support advises, Payables pays (domain map, Decisions from review): guarantees 1 and 4.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/recruiting-partner-search` | precedes | `bss:capability/recruiting-partner-engagement-support` | Search ends with the team's choice; engagement starts from a chosen partner |
| `bss:capability/recruiting-partner-engagement-support` | requires | `bss:capability/data-protection-impact-checks` | Precondition 3 (People Enablement 10); a graph edge |
| `bss:capability/recruiting-partner-engagement-support` | requires | `bss:capability/vendor-security-requirements` | Precondition 3; the capability that holds the vendor security check is named (open register bss-041) |
| `bss:capability/recruiting-partner-engagement-support` | precedes | `bss:capability/application-intake` | Shortlists come from engaged partners |

The specification of `bss:capability/preliminary-candidate-screening` has "a recruiting partner the team has engaged" sending a shortlist. That is the partner's output, not this capability's, so no edge to screening is reported.

## Links

- Capability entry: [`../capabilities/recruiting-partner-engagement-support.md`](../capabilities/recruiting-partner-engagement-support.md)
- Specification: [`../specifications/recruiting-partner-engagement-support.feature`](../specifications/recruiting-partner-engagement-support.feature)
- Rules: none in the catalog yet (see Rules enforced).
- Decisions: Business Support domain map, Scope decisions, "Contract signature"; Decisions from review, "Who buys, and who advises?", "Who sets the limits ...?" and "Is legal advice given in-house or by an outside expert service?".
- Cross-domain contracts it relies on: [`recruiting-partner-sourcing-to-membership-hiring-fitting-partners.md`](recruiting-partner-sourcing-to-membership-hiring-fitting-partners.md) (the team's request for engagement help). The check results are read from the vendor security requirements and data protection impact checks contracts, read-only (fourth open register, bss4-055 A and bss4-054).

## Open questions

1. *Settled in part (fourth open register, bss4-014):* the row "Recruiting partner sourcing to Membership & hiring" is drawn (third open register, bss3-025) and its cross-domain contract carries the team's request for engagement help in. *Settled 11 December 2026 (fifth open register, bss5-054):* the request for engagement help arrives as `pt:event/member-selection-and-hiring/partner-engagement-help-requested`, and the agreed terms and the signed contract go back on the same row as one notice, `bss:event/recruiting-partner-engagement-support/partner-contract-signed`, emitted by `record-signed-contract`: a terms summary and the contract record's reference, not the contract text (business documents, no personal data). The Management Team's own row (bss5-055 A) has no contract or events yet.
2. The values of the outside-buying and delegated-signature limits. Engaging a recruiting partner has no separate Business Support limit: the Management Team's outside-buying limit applies, and above it the above-limit route (third open register, P-05; the same limit Procurement Advisory applies, R2-4.19). P-31 sets them relative to the team's approved yearly budget (one purchase up to 10%; signature within that, 12 months or less, on standard terms) with an upper dollar cap the Management Team sets at the first operating budget (K-18); the cap has no value yet, and an above-limit purchase is decided by the CEO (R-31).
3. Who is the contracting party on Durion's side, and whether one partner contract can serve several teams (entry, open question 3).
4. What a partner contract must say about candidates' personal data: privacy requirements not written; outside law not in the RAG (entry, open question 4). That the checks are conditions of engagement is decided (precondition 3).
5. What happens when the partner withdraws, or Contract support's outside provider cannot deliver: no source.
6. *Closed (open register bss-041 and bss-074):* the vendor security check is held by `bss:capability/vendor-security-requirements` in Security policy & risk, and the code for a failed check is `bss.declined.recruiting-partner-failed-checks` (defined). A partner who fails is not engaged unless the owning team accepts the risk in writing, or an exception is recorded; nobody accepts a risk above appetite.
