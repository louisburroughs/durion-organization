---
id: mgmt:catalog/capability/offering-filings
status: accepted
steward: mgmt:role/investor-relations-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/offering-filings]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, New investor relations; Compliance; Decisions from review, "Does the Management Team get its legal advice in-house or from an outside expert service?", "How is a capability's degree of automation recorded?")
  - ontologies/management/domain-models/context-map.md (section 1, Compliance to New investor relations, New investor relations to Existing investor relations; section 2, the disclosure gate; section 3, Securities regulators, External legal counsel)
  - ontologies/management/domain-models/journey-map.md (Raising capital from new investors, stages 6 to 8)
  - ontologies/management/knowledge-catalog/glossary.md (Investor record, Prospective investor)
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 26)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-056)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-057)
---

# Offering filings

Prepares and submits offering filings to securities regulators and hands committed investors over to existing investor relations.

## Where it sits

New investor relations subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The securities and offering rules come from Compliance (context map: "Raising capital is regulated"). Once committed, an investor passes to Existing investor relations in the same domain, with one investor record from first contact to reporting. Compliance has a capability of its own for filings and inspections with regulators (`mgmt:capability/regulatory-filings-and-inspections`), used in the same journey stage; how the two divide an offering filing is open (Open questions 1).

## Roles

- Accountable: Investor relations officer (`mgmt:role/investor-relations-officer`).
- Contributing: Financial controller (financial information required in the filings).
- In `mgmt:journey/capital-raise`, stage 6 also names the Compliance officer.
- The outside legal expertise is held by Outside financing counsel (`mgmt:role/outside-financing-counsel`), a role held outside Durion; it relates to Financing counsel instruction in the graph, not to this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: third-party. Reason given in the graph: securities filings need outside legal expertise Durion does not hold; a role holder reviews and approves each filing. For a third-party capability the mode describes Durion's part in it (domain map, Decisions from review).

## Starts when

An offering is to be made to investors. In `mgmt:journey/capital-raise` that is stage 6, after the term sheet is negotiated (stage 5). Which event makes a filing due is not recorded, and no source in the RAG says which filings an offering needs (Open questions 2).

## Ends when

The offering filing has been submitted to the securities regulators, and the investors who have committed have been handed over to Existing investor relations. In the journey, capital is then received and recorded (stage 7) and the new shareholders recorded (stage 8).

## Exceptions

Settled by a map, a decision or a catalog entry:

- A filing that the accountable role holder has not approved is not submitted (candidate mode: "a role holder reviews and approves each filing").
- Only an investor who has committed is handed over to Existing investor relations (context map: "Investor handover once committed").
- A filing leaves the company for a regulator, so it passes the disclosure gate ([policy](../policies/disclosure-gate-for-what-leaves-the-company.md), points 2 and 3).

Not settled; each is an open question:

- The outside legal service does not deliver the prepared filing.
- The regulator questions, rejects or does not accept the filing.
- No filing is needed for the offering, or it is not known whether one is.
- An investor withdraws after committing.

## Rules it depends on

- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft).
- "Securities and offering rules" (context map, Compliance to New investor relations). The rules themselves are not in the catalog or the RAG; no rule is stated here.
- [Obligations and required controls are published once for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): the form in which Compliance's rules reach this capability.
- "Where the substance of a Management capability is legal advice or legal judgement, outside legal counsel provides it and a Management role instructs them and approves or works with the result" (domain map, Decisions from review). Recorded as a decision; no catalog entry.
- "One investor record from first contact to reporting" (context map, New investor relations to Existing investor relations).

## Used by

- `mgmt:journey/capital-raise`, stage 6, "Offering filing with securities regulators".
- No other journey uses it in the graph.

## Specification

[`../specifications/offering-filings.feature`](../specifications/offering-filings.feature)

## Contract

[`../contracts/offering-filings.md`](../contracts/offering-filings.md) (draft). No cross-domain contract was written: the filing goes to an external party; the investor handover is inside the domain; the row "Compliance to New investor relations, Securities and offering rules" is for Compliance to write, as the owner of what is exposed; and the link between External legal counsel and New investor relations (instruction out, advice, drafts and filings back) is a two-way external-party link through the anti-corruption layer, not a cross-domain contract (leftover L5; Open questions 3).

## Personal data

An investor may be a person, and the people who act for one are persons. An offering filing may have to name investors, directors or officers; whether it does is not in any source (Open questions 6). The investor record is held in New investor relations until the handover and in Existing investor relations after it; both are flagged in the contract.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states a legal rule: which filings an offering needs, with which regulators and by when (US federal securities law, the states where investors are, Delaware for the entity; then Canada) is listed in the run notes, evidence needed.

## Open questions

1. **Settled (Finance & Investor Relations 14, 7 December 2026):** New investor relations submits offering filings after outside counsel prepares them and the compliance gate clears them; every outward raise document passes the gate; Compliance takes over any regulator inquiry. Stage 6 drops Regulatory filings and inspections unless another notice falls due (a graph change, listed in the knock-on notes). *Settled since* (fourth open register, mgmt4-051, option A, consent, 11 December 2026): stage 6 of `mgmt:journey/capital-raise` also uses `mgmt:capability/outbound-disclosure-compliance-check`, with the note "at stage 6 the check covers what is filed and anything changed since the stage 3 check"; Governance's `disclosure-policy` is not added at stage 6. The edge is a graph change for the steward.
2. Which filings an offering needs, with which regulators, and by when. No source in the RAG; the states where investors are located are not listed.
3. **Route settled (conflict 26, confirmed 9 December 2026):** counsel for financing documents and offering filings is engaged through Corporate purchasing (Procurement), instructed by Finance & Investor Relations, with the checks in proportion and urgent engagements not gated; Business Support's Legal supports the terms. Risk & Compliance's route for disputes and inquiries is unchanged; Compliance leads regulator inquiries; a financing that becomes a dispute passes to Disputes & claims. No role id is added. **Instructing subdomain settled (point 5, confirmed 9 December 2026):** by the matter, one instructing subdomain is named and recorded for each engagement, and Finance & Investor Relations decides which applies. For an offering to new investors it is New investor relations; a matter spanning two subdomains still has one named. Legal advises and does not instruct. **Leftover L5 (confirmed 9 December 2026):** the context map draws a two-way link through the anti-corruption layer from New investor relations, Capital planning and Existing investor relations to External legal counsel (instruction from the one named instructing subdomain; advice, drafts and filings back), replacing the one-way row from counsel to New investor relations; the engagement stays on Procurement's Suppliers row. **Decided (open register items mgmt-056 and mgmt-057, confirmed 9 December 2026):** `mgmt:capability/outside-counsel-instruction` is not widened; the instructing is done in the new capability `mgmt:capability/financing-counsel-instruction` in Capital planning (candidate), and Governance's transaction row excludes financings, which the one named Finance & Investor Relations subdomain instructs. **Which role instructs: answered** (The Board, R-14, third open register, 10 December 2026): for an offering to new investors, the Investor relations officer. The firm holds the role Outside financing counsel (`mgmt:role/outside-financing-counsel`, R-19).
4. **Settled (Finance & Investor Relations 15):** an investor is committed once the financing documents are signed; the handover follows the receipt of the capital (stage 8 after 7); filing timing follows the law, not the receipt; if capital falls short the investor stays with New investor relations.
5. What is handed over, and what the investor record holds.
6. Whether a filing names persons, and which safeguards then apply.
7. Whether anyone beyond the accountable role holder approves a filing (the board, the CEO, a person on the signing list), and who signs it for the company.
8. **Settled** (Strategy & Governance 8): the shareholder register sits with the corporate records in Governance. Still open: the row by which committed investors reach it.
