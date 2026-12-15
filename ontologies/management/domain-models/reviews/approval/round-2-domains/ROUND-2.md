# Approval round 2: domains and subdomains (ledger)

Status: working record. Nothing here is decided until The Board confirms it.

## First answers (each member on its own)

33 members answered: 27 consent and 6 object. Every objection is in the objecting member's own domain. Each says which recorded decision the current row contradicts and gives a correction, labelled as a Proposal. A Proposal fixes a contradiction with a recorded decision; it adds no new responsibility.

The consistency reviewer checked all four teams mechanically. Every domain and subdomain label equals its name in the domain map, and every subdomain has exactly one `part_of` edge, to the domain it sits under. Counts: Management 6 domains and 28 subdomains; Business Support 9 and 29; Technical 7 and 30; Product Team 7 and 27. That makes 29 domains and 114 subdomains.

## Objections and the Proposals that answer them

| # | Team | Member | Node | Text objected to | Recorded decision it contradicts | Proposal (the member's words) |
| --- | --- | --- | --- | --- | --- | --- |
| O1 | Technical | `tech-architecture-standards` | `tech:subdomain/component-sourcing-build-or-buy` | "Deciding whether to source or build components" | Technical Decisions from review, 14 December 2026: a buy-or-build result is a recommendation; the owning team decides and records why if it differs; for a vendor every product depends on, the Technical Team's choice binds on technical fit and Procurement selects and signs (conflict 22; open point 4) | "Recommending whether to buy or build components, against the buy-or-build criteria. The owning team decides and records why if it differs. For a vendor every product depends on, the Technical Team's choice binds on technical fit; Procurement selects, contracts and signs." The billing sentence stays. |
| O2 | Management | `mgmt-finance-investor-relations` | `mgmt:subdomain/payables` | "for the purchases Product Teams make within their limits" | mgmt5-005, confirmed by X13: every team's own purchase, the Management Team's included, is paid through Payables | "...and for the purchases each team makes within its limits (a purchase above a limit only with the Management Team's recorded decision, C-15)." |
| O3 | Management | `mgmt-finance-investor-relations` | `mgmt:subdomain/tax-statutory-filings` | "Sales tax is handled by the billing provider" | Finance & Investor Relations 13 and 5: Durion runs the bought billing service; billing service configuration sets each plan's sales-tax treatment; this subdomain oversees sales tax and decides each difference | "The billing service calculates and collects sales tax; Revenue collection & billing operations sets each plan's treatment, and this subdomain oversees it and decides each difference (Finance & Investor Relations 13)." |
| O4 | Management | `mgmt-shared-operations` | `mgmt:subdomain/shared-services-management` | "The service agreements with the Business Support and Technical Teams for the services they provide" (the whole row) | Shared Operations 4 and 11; conflict 13: three responsibilities the decisions place here are missing (declaring a mandatory change, publishing and tracking mandatory changes and requests for a later date, service performance reviews) | Add: "Also service performance reviews, and mandatory cross-team changes: declaring one on an approved standard or a vendor exit, publishing and tracking every mandatory change (including those Compliance declares from a legal obligation), and taking requests for a later date (Shared Operations 4 and 11; conflict 13)." |
| O5 | Management | `mgmt-team-management` | `mgmt:subdomain/consensus-decisions-escalation` | "the CEO or the CTO decides … the board, whose answer binds, except on a hiring decision, where it is input" | L-29 and L-29a (The Board, 11 December 2026): opening a vacancy and choosing a candidate are separate decisions; the answer of the board of directors, the CEO or the CTO binds on opening a vacancy, and on choosing a candidate it is direction only | "…if that doesn't resolve it, the CEO or the CTO answers, depending on the domain the matter belongs to. Then the board of directors answers. Either answer binds, including on opening a vacancy. On choosing a candidate it is input only, and the team must still reach consensus (K-03; L-29, L-29a)." |
| O6 | Business Support | `bss-financial-advisory` | `bss:subdomain/product-economics-profit-participation` | "calculating each team's profit participation under the Management Team's rules" | C-04 (The Board, 11 December 2026): profit for profit sharing is Financial Advisory's definition; the Management Team sets the percentages (P-12, P-42); the reserve is set by P-37 | "...and calculating each team's profit participation, using Financial Advisory's profit definition and the participation percentages and reserve set elsewhere (C-04, P-12, P-37)." |
| O7 | Product Team | `pt-finance` | `pt:subdomain/profit-participation-allocation` | "Allocating the team's share of net subscription profits" | C-04: profit for profit sharing is Financial Advisory's definition (operating profit less a reserve share, losses carried forward); K-23 already removed "net subscription revenue" from P-49 | "Allocating the team's share of its product's profit, as Business Support Financial Advisory defines it, to marketing, bonuses or R&D, and setting its bonus structure within corporate rules." |

## Cross-team points raised (not settled here)

- `mgmt-human-resources`: Talent acquisition's "developing employees in the Technical Team" may overlap with the Technical Team's Talent Development (onboarding, mentoring, transfer). `tech-talent-development` found no conflict. Neither member says the point changes a stage, an owner or an outcome. It is left for the Management agents.
- `mgmt-strategy-governance`: the Governance row cites "confirmed by The Board on 9 December 2026" inside text about the board of directors. The two-boards ruling keeps the two apart, so the citation could move to the decisions table.

## Notes (wording the members would prefer; not objections)

Recorded so that a later wording pass can use them. None changes the approval.

- **Headings with no paragraph:**
  - Strategy & Governance (Management);
  - Architecture & Standards and AI & Agent Engineering (Technical);
  - Finance and Product Evolution (Product Team).
  - Members proposed paragraphs for AI & Agent Engineering, Architecture & Standards and Product Evolution.
- **Long rows that carry decision ids and dates in the scope text:** Product Team Sales & customer contracts, and others (research librarian, consistency reviewer, knowledge steward).
- **Where, not who:** the Technical Team's Consensus decisions & escalation row names a role ("the team's Consensus facilitator"). Raised by `tech-team-management`, citing R-55.
- **Rows that leave out a responsibility a decision adds, without contradicting it:**
  - Business Support: Security policy & risk, Identity & access management, Security operations, Vendor management advice, Recruiting partner sourcing, Contract support, Membership & hiring ("after the team's own budget check").
  - Management: Payroll & benefits, Enterprise risk ("each team" reports, per L3; the CEO's or the CTO's binding decisions in an emergency), Procurement, Team budget ("under board-approved profit rules").
  - Technical: Automation & agent tooling, portability ("after a trial"), Billing (card payments), Ontology engineering methods.
  - Product Team: Product succession & continuity (carrying out a retirement), Membership & hiring (the offer comes from Talent acquisition), Product design & UX, DevOps.
- **Wording that could read as binding when it isn't:**
  - "Swagger/OpenAPI documentation standards" (Technical);
  - "reporting standards" (Business Support, to "shared reporting standards").
- **Citations:** the Product Team Sales row cites "C-01", which in that team's own survey file is a different item; "open register 4, C-01" would be clearer (`pt-go-to-market`). The Product Team's "What the team decides" table still says "above delegated limits", where C-01 and P-41 make the test the terms, not the value.
- **Outdated decision rows outside this round** (decisions tables, not scope text):
  - Business Support Service Management 6 and the security-risk row of 7 December 2026 still send matters to Governance, the route E-0 to E-3 replaced;
  - Product Team decisions line 113, "not yet named", is answered at line 121.

## Consent round (each team on its own Proposals)

Each team's other members were asked whether they could live with their team's Proposals.

- **Management, O2 to O5:** all six members consent. The owners keep O2, O3 (`mgmt-finance-investor-relations`), O4 (`mgmt-shared-operations`) and O5 (`mgmt-team-management`) as written.
  - `mgmt-finance-investor-relations` suggests citing "C-15, P-05" in O2, closer to mgmt5-005. The substance is the same.
  - `mgmt-team-management` notes that L-29a's own word for choosing a candidate is "direction", where O5 says "input". Both mean the answer does not bind. The wording is left for a later pass.
  - `mgmt-risk-compliance` confirms O4 matches its Compliance row (conflict 13).
- **Business Support, O6:** every member consents or stands aside (Data Management & Security and Marketing & Analytics Enablement stand aside: outside their domains). `bss-team-management` confirms that Team budget & profit-share allocation is untouched.
- **Technical, O1:** every member consents or stands aside. They all cite the Technical decision of 14 December 2026 (domain map, line 168).
- **Durion Product Team, O7:** ten members consent and one objects.
  - `knowledge-steward` objects that "its product's profit" contradicts P-33 (pt5-078: company-wide distributable profit, measured once, not charged to the product's P&L). It proposes "its share of company-wide distributable profit, as Business Support Financial Advisory defines profit (C-04, P-33)".
  - The objection went back to the owner, `pt-finance`. P-33's title names "the three teams", so whether it covers a Product Team's own share is the question.
  - **Round 3.** `pt-finance` showed that P-33 covers only the three support teams' shares (`open-register-5/CHOICES.md`, lines 331 to 338). The steward accepted this, but still objected to naming a base that no decision names for the Product Team. It offered wording with no base. `pt-finance` consented, because C-04, which the wording cites, already names the base (the product P&L's operating profit less a reserve share, losses carried forward). **O7 as agreed:** "Allocating the team's share of distributable profit, as Business Support Financial Advisory defines it (C-04), to marketing, bonuses or R&D, and setting its bonus structure within corporate rules."

**Result of step 1:** every team consents to its own domains and subdomains, with the seven corrections O1 to O7 (O7 in its round-3 wording).

## Step 2: the Management agents, for Governance

All six Management agents agree to the 29 domains and 114 subdomains with O1 to O7 applied (O7 in its round-3 wording). Nobody objects. Their notes for a later wording pass:

- `mgmt-strategy-governance`:
  - O5 could use L-29a's own word, "direction", in place of "input".
  - The Governance row's citation of The Board could move to the decisions table.
- `mgmt-finance-investor-relations`: Accounting & financial reporting "owns the profit participation rules that Business Support applies". Since C-04 it would read better as "owns the participation percentages and reserve rules (P-12, P-37, P-42)".
- `mgmt-human-resources`: the Talent acquisition overlap does not block. Talent acquisition says where a person is placed in the Technical Team, and Talent Development says what happens after. Both rows say "developing employees"; the wording is parked.
- `mgmt-team-management`: the Team budget row could add "under board-approved profit rules".
- `mgmt-risk-compliance`: the Enterprise risk row could add "each team" reports (L3) and the binding emergency decisions.
- `mgmt-shared-operations`: the Procurement row's missing responsibilities are a wording gap, not a contradiction.

Status: agreed by the teams and by the Management agents; confirmed by The Board (15 December 2026).

## The Board (15 December 2026)

- **Confirmed:** all 143 nodes (29 domains, 114 subdomains) are `accepted`, with O1 to O7 applied.
- **Wording notes done now**, through the teams (below), not parked.
- **One pull request** for round 2.

## Wording pass

Each owning domain agent proposed edits drawn from recorded decisions ([`WORDING.md`](WORDING.md), W1 to W43); each team was asked to consent on its own section. No objection was left:

- **W36** was revised by its owner (Legal) on new evidence: the delegated signature limit covers purchases only (K-17); a customer contract is checked for team approval and standard terms (C-01); a contract with no purchase goes to the Management Team (C-02). Business Support consented.
- **W42** (Financial Advisory) fixed O6's citation: the bare P-12 and P-37 are open register 4's (share base, reserve); the participation percentages are not set yet. Business Support consented.
- **W43** (Architecture & Standards, agreed by Shared Operations) replaced O1's "Procurement selects" with open point 4's wording: Procurement confirms the vendor checks, holds the contract and signs; a vendor that fails returns to the Technical Team. The Technical agents consented.
- W10's citation gained Product Evolution 12 (knowledge steward).

**The Board's answers on the wording pass:**

- All 43 edits confirmed.
- Open point 4 holds over the Technical row of 14 December 2026, whose verb is marked superseded in place.
- New rows say where work sits, not who acts: the owners reworded W28 (Procurement) and W31 to W33 (Security policy & risk, Security operations & incident response, Identity & access management) before the commit. Other existing rows that make a subdomain act are not swept in this round.
- Rules that new rows state from internal decisions alone (card data, written notice, sanctions, privacy impact check, payroll returns; research librarian) are parked as evidence still needed: Management domain map, open question 17.

## Points left open

- Optional suggestions not applied: "after facilitation (K-01)" in W34 (Coaching & Advice); "(personal data masked first, C-05)" in W18 (Knowledge Engineering); "user accounts, under Customer onboarding & education's lead" in W22 (Customer Experience); "register 4 C-01 (Terms)" in W12 and W15 (knowledge steward).
- Not checked: that W28's spend overview and AI model account links appear on both teams' sides of the context maps (cartographer).
- Raised by owners, outside this round: the four-class data classification has no subdomain; selecting an AI model provider has no subdomain; an emergency touching both the CEO's and the CTO's domains is undecided; K-17 not yet reconciled with Legal 1 and P-62 in every file; the same Product Team sentence in the generated `journey-map.md`.
- A shape so an accepted node never sits `part_of` a non-accepted one is not written.

**Next round:** capabilities.
