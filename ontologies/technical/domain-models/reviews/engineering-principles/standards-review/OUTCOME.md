---
id: tech:review/engineering-principles/standards-review/outcome
status: proposed
owner: mgmt:domain/shared-operations
---

# Standards review of the engineering principles: outcome (15 December 2026)

The Management agents have reached **consensus, with no objection open after three consent rounds**. The members' own words are in their files in this folder.

- **Shared Operations** holds Standards.
- **Risk & Compliance**, **Strategy & Governance** and **Finance & Investor Relations** also took part. Finance stood aside on the principles outside its domain.

This is a **proposal**. Approval also needs the CTO's agreement (Management domain map, Standards row), and The Board must confirm it.

## What the Management agents agree

1. **Approve as standards** all 92 principles, with the changes below.
   - **EP-AI-08:** its Product Teams line binds only once `pt-product-ontology` agrees. Every member can live with this, and Shared Operations leans to it.
   - **EP-OPS-10:** two interim wordings remain, and every member can live with either. The choice goes to The Board.
2. **Wording changes.** The exact text is in each member's file.
   - **EP-ARC-04:**
     - The product's team decides an exception to its own boundary rules.
     - Standards decides an exception to a requirement an approved standard states, after the Technical Team's advice, and keeps it in its exceptions register.
     - An exception to an approved standard, or to a security or privacy policy, stays within the risk appetite the board of directors has approved.
     - Each exception that leaves a risk is reported to Enterprise risk as a risk entry.
     - Wording: Shared Operations' merged text, round 3, with Risk & Compliance's sentence.
   - **EP-SEC-15 and EP-OPS-14:** the same risk-appetite and Enterprise-risk condition. EP-SEC-15 also takes The Board's answer 6 (one exception route).
   - **EP-UX-01:** WCAG 2.2 at level AA. Standards approves any later version before it binds.
   - **EP-DOM-16:** the ADR template has a non-goals section.
   - **EP-UX-05:** layouts are made to work in right-to-left scripts before a product ships its first right-to-left language (Strategy & Governance).
   - **EP-ARC-16:** check the legal and trade-compliance obligations Compliance publishes for each new country (Risk & Compliance).
   - **EP-ARC-10:** customers' collected money never passes through Durion's accounts. The billing service's setup and data stay in Revenue collection & billing operations (Finance).
   - **EP-DOM-08:** Finance's change is replaced by the general clause below, which now names Durion's accounting policies.
3. **Conditions on the approval:**
   - **General clause in each theme policy:** legal obligations, legal holds, Business Support's security and privacy policies, and Durion's own accounting policies for its books and financial statements prevail over these rules; no rule allows a risk above the risk appetite the board of directors has approved, and each exception that leaves a risk is reported to Enterprise risk (the CTO's change).
   - **Start date and transition rule:**
     - The outcome a principle states binds from the start date, and a team meets it its own way.
     - The use of a Technical Team deliverable not yet published binds from its publication (Shared Operations P1).
     - The transition never excuses a gap in a legal or Business Support policy duty.
     - Parts already built when a principle is approved are brought into line by a dated plan in the team's own backlog. A gap the plan lists is not a breach before the plan's date. Standards is told of the plan and does not approve it (round 3; restored at the CTO's request).
   - **Publication:** the approved set is published as version 1 through standards publication and versioning. A change to one principle makes a new version (P2).
4. **How they enter the catalog and graph (form C):**
   - six policy entries in the Technical catalog, one per theme, each principle a numbered rule;
   - 92 graph `Rule` nodes, one per principle; each capability in its "Applies to" is `governed_by` it.

## For The Board

- **The CTO agent agrees** with the two changes above (`durion-cto.md`), and asks that Knowledge Engineering agree how the graph links each principle to its theme policy and capabilities before the apply.
- **EP-OPS-10's interim wording:**
  - Shared Operations: until the sign-off role is agreed, the product's team signs off as a recorded team decision.
  - Strategy & Governance: the sign-off duty binds once its role is agreed.
- **Placing the payment account.** Finance asks where the payment platform account for a product's own customer payments sits. It would change a capability's owner.
- **Still parked:**
  - the role questions (Management open question 16);
  - which US states and Canadian provinces apply;
  - the Positivity IP question (`bss-legal`).
