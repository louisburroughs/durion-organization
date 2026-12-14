---
agent: bss-legal
date: 2026-12-14
status: draft
---

# Legal check of runtime policy 2

## Answers

**Rules 4 and 5 fit, with three gaps.** Legal already advises on provider contracts this way: a checklist of terms, read against the signed contract.

1. **4a is too thin for California.** Under California's CCPA rules, a service-provider contract must have ten terms. They include named, specific business purposes, no use outside the direct relationship, an audit right, notice when the provider can no longer comply, help with consumer requests, and a right to stop unauthorized use ([11 CCR §7051(a)](https://www.law.cornell.edu/regulations/california/11-CCR-7051); California). "Service provider, no selling" covers only the first. Other states use "controller/processor" terms; which states apply is open (E-02). Canada: PIPEDA asks for comparable protection by contract (as in the draft).
2. **Contract terms beyond data are missing:** deletion or return of data at the end of the contract, the liability cap and indemnity for a data breach, governing law and forum, and which document wins if they conflict.
3. **Rule 5 says Legal "reads the terms".** The recorded decision is that Contract support **drafts** (Business Support `decisions-steward-survey.md` line 99). Legal would negotiate missing terms, not only report them. Signature stays under delegated authority or with the Management Team.

**The TypeSafe reading is sound as far as the public terms go**, with these corrections:

- **4c:** a privacy policy is usually a notice, not a contract term. The MCA's "not without prior consent" governs, so the result stands.
- **4d:** zero retention is "unknown" until it is in the order form or the MCA. A docs page is not a contract term.
- **Not assessed:** California law with arbitration (finding 51) means disputes are not heard in Delaware or South Carolina courts. Legal can live with that, but it should be noted.
- **IP:** the MCA bars "training competing models on the output" (finding 51). Durion builds AI products, so `mgmt-strategy-governance` should know before outputs are reused. Also, the MCA does not name Jev, so whether the licence covers Jev is unclear.
- Whether the DPA meets all ten §7051 terms was not read.

## Agreement with recommendations

- **B1 (a): agree**, on one condition: "masked" has to mean de-identified under the state law that applies. Until the states are known, Privacy & data protection decides what counts.
- **B2 (a): agree.** Durion's IP is owned and approved by `mgmt-strategy-governance`; Legal only records it and prepares documents.
- **B3 (a): agree, if zero retention is a signed term.** If a provider offers zero retention only on request, with no contract term, Legal treats it as no zero retention.

## Cross-team conflicts

- **Who holds a model-provider contract.** DRAFT.md line 77 says "Procurement holds the contract". Management `decisions-steward-survey.md` line 79 says an account one Product Team uses alone is that team's. Business Support `decisions-steward-survey.md` line 459 (P-07) lets a team buy its own account within its limit. Technical `domain-map.md` line 139 has a shared contract with accounts under it. It changes a capability's owner (who holds the contract and the data-handling entry). Steward.
- **Legal's verb.** DRAFT.md line 77 ("reads") against Business Support decisions line 99 ("drafts"). It changes no journey, owner or outcome. Park it in the Business Support domain map's open questions.

## Proposals

- *Proposal* (builds on 11 CCR §7051): replace 4a with "a data processing agreement containing every term the applicable state law requires (in California, 11 CCR §7051(a))". Add 4g: "deletion or return at end of contract, and a breach liability not capped below an amount set by Enterprise risk". To adopt: The Board, with agreement from `mgmt-risk-compliance` on 4g.
- *Proposal:* rule 5 reads "Legal (Contract support) drafts and negotiates the 4a–4g terms".
