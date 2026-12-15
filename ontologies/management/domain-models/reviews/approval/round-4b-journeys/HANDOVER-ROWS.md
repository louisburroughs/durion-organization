# Hand-over rows proposed by the owning agents (round 4b)

Proposals until the other side consents. CM = context-map.md; §1 subdomain connections, §4 other Durion teams.

bss-dms items 1, 7:
Item 1: IAM x SRE NOT COVERED (only access requests, BSS 249 / PT 324). IAM x Automation tooling NO FLOW. SecOps->IAM same domain. ADD (needs pt-product-development):
BSS §4 Product Teams: | Identity & access management | The AI agent's identity suspended once triage confirms an incident, after the team's own halt control has stopped the agent; the team's request to reinstate the identity, once the Security incident responder agrees to restoring the agent, and the reinstatement back (DMS 3) | Two-way |
PT §BSS: | SRE | The AI agent's identity suspended by Identity & access management once triage confirms an incident, after the team's halt control has stopped the agent; the team's request to reinstate it, once the Security incident responder agrees, and the reinstatement back (DMS 3) | Two-way |
Item 7a internal-system-lifecycle s1: Workplace tech NO FLOW (SO 12). ADD (needs mgmt-shared-operations, mgmt-finance-investor-relations, mgmt-human-resources for payroll):
BSS §4 Management: | Privacy & data protection | An internal system's requirements, stated by its owning function (Payroll & benefits or Accounting & financial reporting) before sourcing; the data protection impact check result back, for the owner to accept (Shared Operations 12) | Two-way |
MGMT CM: | Business Support Team | Payroll & benefits | An internal system's requirements, to Privacy & data protection, before sourcing; the data protection impact check result back (Shared Operations 12) | Two-way |
MGMT CM: | Business Support Team | Accounting & financial reporting | An internal system's requirements, to Privacy & data protection, before sourcing; the data protection impact check result back (Shared Operations 12) | Two-way |
Item 7b: Privacy x Compliance NO FLOW (SO 6); Privacy->Procurement COVERED (BSS 416, MGMT 431).
Item 1 (tech-ai side): Automation & agent tooling x IAM: NO FLOW (controls never grant/suspend identity, contract guarantee 5 line 61; DSS 3). x SRE: NO FLOW at s3; but controls' release to teams has no row (contract line 45 OQ1). Proposal (needs pt-product-development):
TECH CM Product Teams: | Automation & agent tooling | Verified agent confirmation and halt controls (autonomy level, confirmation before an action, halt); the team applies and operates them, and adopting them is its own choice | Out to the team |
PT CM Technical Team: | SRE | Agent confirmation and halt controls from Automation & agent tooling, applied and operated by the team | Into the Product Team |
Why: contract guarantees 3 and 4; Technical DM "Who owns AI governance for product AI agents?".
Item 10 (tech-ai side): Domain agent methods x Consensus: NO FLOW (no DAM capability on s4). Practitioner research methods x Consensus: COVERED (Board 10 Dec, OR2 point 7; TECH CM 207, PT CM 387).
Items 2/3/4 (bss-service-management). Basis C&A 4 (BSS DSS line 25). Needs pt-management (2,3), pt-product-evolution (4).
Items 2+3: inside BSS COVERED (BSS CM 95, 67). ADD:
BSS §4 Product Teams: | Service catalog & service levels | A request for a catalog service (conflict coaching, consensus or TMLU facilitation, start-up coaching) from the team's Consensus decisions & escalation, raised by a person; acknowledgement and routing back (Coaching & Advice 4) | Two-way |
PT §4 Business Support: | Consensus decisions & escalation | Requests for a catalog service, to Service catalog & service levels (service request intake), raised by a person; acknowledgement and routing back (Coaching & Advice 4) | Two-way |
Item 4: ADD:
BSS §4: | Service catalog & service levels | A request for compliant-path design from Product roadmap & improvement; acknowledgement and routing back (round 4b, pt-product-evolution stage 2 change) | Two-way |
PT §4: | Product roadmap & improvement | Request for compliant-path design, to Service catalog & service levels; acknowledgement and routing back | Two-way |
BSS §1: | Service catalog & service levels | Regulatory & compliance advisory | requests for compliant-path design | Compliant-path design is requested through service request intake |
Option: one team-level row (bss-064 precedent, PT line 372). Open: Privacy officer / Security risk architect intake rows -> bss-dms.
pt-management (items 3,6,10):
Item 3 s1: COVERED for request (PT CM 337, BSS 258) [CONFLICTS with bss-svc reading of C&A 4: intake via Service catalog]. Start-up offer has no row. ADD (needs bss-coaching-advice):
PT §BSS: | Consensus decisions & escalation | Business Support's offer of consensus facilitation when a new team starts; the team accepts by asking (SS Coaching & Advice 4) | Into the Product Team |
BSS §PT: | Consensus facilitation & escalation support | Offer of consensus facilitation to a new team at start-up; acceptance comes as the team's request (SS Coaching & Advice 4) | Out to the team |
Item 3 s4 (both): PT Consensus x TMLU facilitation NO FLOW. Optional PT §1: | Consensus decisions & escalation | Responsibilities & TMLUs | The team's consensus on a member's TMLU, for the record | SS Coaching & Advice 13 |
Item 6 lead-to-signed-contract s4: NO FLOW cross-team (PT 350). PT §1 (needs pt-go-to-market): | Consensus decisions & escalation | Sales & customer contracts | The team's recorded consensus on a discount beyond the team's range or a plan exception (team decision record) | P-41 (pt4-083) |
team-vendor-exit s2: NO FLOW to advisers. PT §1 (needs pt-finance): | Consensus decisions & escalation | Purchasing & outside services | The team's consensus on a vendor exit plan, renegotiation or exit (team decision record) | R-37 (pt3-077); K-14 |
Item 10: COVERED cross-team (PT decisions line 305 "no new row"; PT 387, TECH 207). PT §1 (needs pt-product-ontology): | Consensus decisions & escalation | Knowledge acquisition & practitioner research | The team's recorded acceptance or refusal of a method pilot | tech2-048 |
Knock-on: PT Between-domains has no Management->GTM/Finance/Ontology pattern (LEFT-OPEN-4).
Item 5 (bss-legal): IP support x Knowledge acquisition: COVERED via catalog (PT CM line 71 KA->Catalog stewardship; BSS CM line 279 / PT CM line 359 Catalog stewardship <-> IP support, approved inventory, Q-129). Direct row would bypass catalog (pt:policy/evidence-becomes-knowledge-only-through-the-catalog). IP support x New product & ontology proposals: NO FLOW (venture handover feeds inventory inside PT; IP via mgmt ip-ownership-and-assignment-approval requires edge, graph line 25322). No proposals.
Item 8 (pt-evo): Product succession -> Payables COVERED (PT CM 284, MGMT CM 350). Product succession -> Purchasing & outside services NOT COVERED (team-vendor-exit-planning contract line 58). Needs pt-finance. ADD PT CM:
S1: | Product succession & continuity | Purchasing & outside services | The product's end (retired, sold, spun off or transferred) and its date, so the team's vendor exits are planned; shared vendors are left untouched | Steward survey decision Finance & Investor Relations 8 (retirement execution ends the product's vendors); Finance 13 |
S2 Between domains: | Product Evolution → Finance | Customer–supplier | A product's end drives the plan to exit the team's own vendors; Finance settles nothing itself, because final invoices go to Payables from Product succession & continuity. |
Item 9 (tech-exp): Packaging -> Product engineering PARTLY COVERED; AMEND rows (needs pt-product-development).
TECH CM line 204 -> | Packaging & dissemination | packaged reusable assets; for a packaged innovation outside the maintained reusable set, a warning of a fault in it, then the corrected package or notice that it is withdrawn; advice, the team decides (steward survey EI 3; open register, tech-046; The Board, R-47) | Out to the team |
PT CM line 384 -> | Product engineering | packaged reusable assets; for a packaged innovation outside the maintained reusable set, a fault warning, then the corrected package or notice of withdrawal, from Packaging & dissemination; advice, the team decides (steward survey EI 3; open register, tech-046; The Board, R-47) | Into the Product Team |
Settles adopter-fault-notification contract open question (line 50). Packaging x DevOps: NO FLOW.
Item 11 (tech-ke): ADD (needs pt-product-ontology). Basis PO 16 (PT DSS 151), tech4-063 (TECH DSS 531).
TECH CM §4 Product Teams: | Shared semantic model registry | Notice to adopting teams of every new version, fault or withdrawal of an adopted shared model, through Shared model notification; each team decides when to act and records the risk, and the version it chooses comes back for the registry's record (Product Ontology 16; fourth open register, tech4-063) | Two-way |
PT CM Technical Team: | Domain modeling & context mapping | Notice of every new version, fault or withdrawal of an adopted shared model, from Shared semantic model registry; the team decides when to act and records the risk, and the version it chooses goes back for the registry's record (Product Ontology 16; fourth open register, tech4-063) | Two-way |
Item 12: s1 COVERED (TECH 224/PT 404; TECH 209/PT 389). OQ tooling x Knowledge acquisition, x Business analytics: NO FLOW. Note for pt-product-ontology: no PT row Business analytics -> Catalog stewardship for usage evidence.

## Outcome of the other side's consent (15 December 2026)

Every row below has consent from both sides; apply them as written, with these changes:
- **Items 2 and 3:** Coaching & Advice, as owner of Coaching & Advice 4, confirms requests reach it through service request intake; Product Team Management changed position on that evidence. Apply the intake rows. In the start-up offer rows, "the team accepts by asking" becomes "the team accepts by a request through service request intake", and "acceptance comes as the team's request" becomes "acceptance comes as the team's request through service request intake". Trim PT context map line 337 to "Facilitation and a check of remaining steps, after the request through service request intake; notice that help has ended, back" and trim BSS line 258 the same way. Item 3 stage 4's optional PT §1 TMLU row is applied.
- **Item 4:** apply the three rows; keep PT line 316 and BSS line 241 (they carry the advice itself). Cite round 4b and Product Evolution's stage 2 finding, not Coaching & Advice 4.
- **Item 6:** in the lead-to-signed-contract row, "beyond the team's range" becomes "beyond the discount range the team set but within the team pricing limit" (P-41).
- **Item 7a:** the two Management rows end "...the data protection impact check result back, for Payroll & benefits to accept (Shared Operations 12)" and "...for Accounting & financial reporting to accept (Shared Operations 12)".
- **Item 10:** the proposed PT §1 row is **dropped**: Product Ontology objected under the recorded decision at PT decisions-steward-survey.md line 305 (tech2-048, "no new row"), which Product Team Management also cited. Covered by PT line 387 and TECH line 207.
- **Item 12:** no Business analytics to Catalog stewardship row (Product Ontology: usage evidence reaches the catalog through Knowledge acquisition, PT line 71).
- Items 1, 8, 9 and 11: as written. Items 5 and 12: covered, no row.
