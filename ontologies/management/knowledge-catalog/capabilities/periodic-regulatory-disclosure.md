---
id: mgmt:catalog/capability/periodic-regulatory-disclosure
status: accepted
steward: mgmt:role/investor-relations-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/periodic-regulatory-disclosure]
sources:
  - ontologies/management/domain-models/domain-map.md (Finance & Investor Relations, Existing investor relations; Strategy & Governance, Governance; Decisions from review, "Does the Management Team get its legal advice in-house or from an outside expert service?", "How is a capability's degree of automation recorded?")
  - ontologies/management/domain-models/context-map.md (section 1, Governance to Existing investor relations, Accounting & financial reporting to Existing investor relations; section 2, Finance & Investor Relations to investors and regulators; section 3, Securities regulators, "Periodic disclosures")
  - ontologies/management/domain-models/journey-map.md (Reporting to investors and shareholders, stage 5)
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/contract/governance-to-existing-investor-relations-disclosure-policy
  - mgmt:catalog/contract/offering-filings
  - mgmt:catalog/contract/investor-reporting
  - ontologies/management/knowledge-graph/graph.yaml (capability, basis "proposal"; roles and journeys)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 14)
---

# Periodic regulatory disclosure

Prepares the periodic disclosures made to securities regulators about the company and its investors.

## Where it sits

Existing investor relations subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Securities regulators are an external party connected to this subdomain for "Periodic disclosures", two-way, through an anti-corruption layer (context map, section 3). The disclosure policy sits in Governance and controls what may be said (context map, Governance to Existing investor relations); anything leaving the company passes the disclosure gate in Governance and Compliance. The filings made when capital is raised sit in New investor relations ([Offering filings](offering-filings.md)); routine compliance filings sit in Compliance ([Regulatory filings and inspections](regulatory-filings-and-inspections.md)).

The graph marks this capability `basis: proposal`: no domain-map line names it; it follows from the context-map row "Securities regulators, Existing investor relations, Periodic disclosures".

## Roles

- Accountable: Investor relations officer (`mgmt:role/investor-relations-officer`).
- Contributing: Financial controller (financial content of the periodic disclosures).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: third-party. Reason given in the graph: regulatory disclosures need outside securities expertise; a role holder reviews and approves each and may have to sign by law (jurisdiction to check). For a third-party capability the mode describes Durion's part (Decisions from review): an outside securities service prepares, and a Management role instructs it and approves the result. *Proposed:* "outside securities service" names the third-party expert service; no source names it, or says whether it is the same service that prepares offering filings.

## Starts when

In `mgmt:journey/investor-reporting-cycle`, stage 5 ("Delivery to investors and any periodic regulatory disclosure"): a reporting date has arrived, the investor report has been cleared, and a periodic disclosure to securities regulators is due. Open: whether any periodic disclosure is due at all, to which regulator and when; the journey says "any" (open question 1).

## Ends when

An approved periodic disclosure that has passed the disclosure gate has been submitted to the securities regulators, or it has been established that none is due. Open: what follows when the regulator questions or does not accept it.

## Exceptions

Settled by a decision or a map:

- Nothing is submitted until the accountable role holder has reviewed and approved it (candidate mode).
- Nothing is submitted that has not passed the disclosure gate, and only information approved under the disclosure policy leaves the company ([disclosure gate policy](../policies/disclosure-gate-for-what-leaves-the-company.md), points 2 and 3).
- Internal plans and the portfolio model are never exposed directly (same policy, point 4).
- An offering filing is not made here (it sits in New investor relations), and neither is a tax return, a statutory financial filing or a routine compliance filing.
- The judgement of what securities law requires is the outside service's; nothing here states the law.
- Existing investor relations submits periodic disclosures, after outside counsel prepares them and the compliance gate clears them (Finance & Investor Relations 14).
- Outside counsel is engaged through Corporate purchasing and instructed by Existing investor relations (conflict 26; open point 5).

Not settled; each is an open question:

- Who signs a disclosure for the company.

## Rules it depends on

- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft).
- [Obligations published once for every domain](../policies/obligations-published-once-for-every-domain.md) (Management Team, draft): which periodic disclosures bind the corporation would be in the obligations register. None is published; no context-map row carries securities rules from Compliance to Existing investor relations (the row "Securities and offering rules" ends in New investor relations).
- Management domain map, Decisions from review, "Does the Management Team get its legal advice in-house or from an outside expert service?" Recorded; no catalog entry.
- [Signing authority kept in Governance](../policies/signing-authority-kept-in-governance.md) (Management Team, draft): who may sign for the company is kept in Governance; who signs a disclosure is not recorded.

## Used by

- `mgmt:journey/investor-reporting-cycle`, stage 5, "Delivery to investors and any periodic regulatory disclosure".

## Specification

[`../specifications/periodic-regulatory-disclosure.feature`](../specifications/periodic-regulatory-disclosure.feature)

## Contract

[`../contracts/periodic-regulatory-disclosure.md`](../contracts/periodic-regulatory-disclosure.md) (draft). No cross-domain contract was written: securities regulators and the outside service are external parties, the financial content stays inside Finance & Investor Relations, and the row "Governance to Existing investor relations, Disclosure policy" already has its contract, owned in Governance.

## Personal data

Open. The graph says the disclosures are "about the company and its investors": a disclosure may name investors, directors or officers. Their identity and holdings are personal data where they are individuals; the investor record is held in Existing investor relations and the register of directors and officers in Governance. Flagged as personal data until it is known what a disclosure holds.

## Evidence

No outside evidence is in the RAG for this capability. Nothing in this entry states what US federal or state securities law, or Canadian provincial securities law, requires a company to disclose periodically, or whether any such duty applies to Durion Software Solutions. See the run notes, evidence needed.

## Open questions

1. Whether any periodic disclosure to a securities regulator is due from Durion Software Solutions, which, to which regulator (US federal, the states involved, later a Canadian province) and when. No obligation is published and no source is in the RAG. Until it is answered, every operation that needs it stops.
2. **Settled (Finance & Investor Relations 14, 7 December 2026):** Existing investor relations submits periodic disclosures, after outside counsel prepares them and the compliance gate clears them; the outside service does not submit.
3. **Settled** (conflict 26; leftover L5): outside counsel is engaged through Corporate purchasing and instructed by Existing investor relations on the two-way row External legal counsel, Existing investor relations.
4. Who signs a disclosure for the company, and whether anyone beyond the accountable role holder approves (the graph: "may have to sign by law (jurisdiction to check)").
5. What a disclosure holds about investors, directors and officers, and so what personal data it carries.
6. Whether the financial content is the approved financial statements or other financial information, and whether figures for a period that is not closed may be disclosed.
7. How a disclosure reaches the disclosure gate and what the gate tests (open in the gate's own entries).
8. **Settled (Finance & Investor Relations 14):** Compliance takes over any regulator inquiry about a disclosure.
9. Whether an event between reporting dates can require a disclosure (the capability is named "periodic"; nothing covers the other case).
