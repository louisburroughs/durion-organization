---
id: tech:review/engineering-principles/standards-review/durion-cto
status: proposed
owner: durion-cto (founder agent)
---

# Standards review of the engineering principles: the CTO agent's answer (15 December 2026)

This is a founder agent's proposal. It is not the CTO's agreement until The Board confirms it. The `durion-ceo` agent has not yet been shown this answer.

## Answer: agree, with two changes to the record and one condition on the apply

I agree that Standards approves all 92 principles as set out in `OUTCOME.md`, with the changes below. Approving them follows the recorded route: Standards approves by Management Team consensus with the CTO's agreement (Management domain map, Standards row; steward survey Shared Operations 1). The Board's eight answers of 15 December 2026 (Technical domain map) are already decided, and the outcome follows them.

### Change 1: the general clause, as the members agreed it in round 3

`OUTCOME.md` item 3 drops two parts of the clause that Shared Operations and Risk & Compliance consented to in round 3 (`mgmt-shared-operations.md`, Round 3, section 5; `mgmt-risk-compliance.md`). Nobody objected to them. Exact wording for each theme policy:

> Legal obligations, legal holds, Business Support's security and privacy policies, the risk appetite the board of directors has approved, and Durion's own accounting policies for its books and financial statements prevail over these rules. Each exception that leaves a risk is reported to Enterprise risk.

**Reason.** The board of directors approves the risk appetite and nobody accepts a risk above it (I-7, I-8). The principles must not read as if they could. This matches EP-ARC-04, EP-SEC-15 and EP-OPS-14 as the outcome already words them (principles 3, 9).

### Change 2: the transition rule, as the members agreed it in round 3

`OUTCOME.md` keeps "a team meets it its own way" but drops the plan for parts already built. Add, as in the round-3 text (`mgmt-shared-operations.md`, Round 3, section 5; Strategy & Governance's proposal):

> Parts already built when a principle is approved are brought into line by a dated plan in the team's own backlog. A gap the plan lists is not a breach before the plan's date. Standards is told of the plan and does not approve it.

**Reason.** Without it, every gap in an existing product becomes an exception request to Standards. That is a routine gate (principle 11; CLAUDE.md, context-map rule on Product Teams as customers). The limit already in the outcome stays: the transition never excuses a gap in a legal or Business Support policy duty.

### Condition on the apply (form C)

I agree with form C: six Technical policy entries and 92 `Rule` nodes. Before the apply, Knowledge Engineering (`tech-knowledge-engineering`) must agree two points. First, that a `Rule` node may take a theme entry, with an anchor, as its catalog source under the catalog-check shapes (Finance raised this). Second, that capabilities of other teams may be `governed_by` a Technical `Rule` node. Only capabilities take `governed_by`; the subdomains named in "Applies to" do not, unless Knowledge Engineering proposes otherwise. This is a tooling point, not a reason to delay approval.

### Points I agree with as written

- **EP-AI-08:** the Product Teams line binds only once `pt-product-ontology` agrees, and is guidance until then. A line that binds a domain that has not been asked would breach principle 10. The rest binds now.
- **EP-ARC-04, EP-SEC-15, EP-OPS-14:** they keep Standards' exceptions decision (Management domain map, exceptions row; mgmt-068) and The Board's answer 6 (one security and privacy exception route). They also follow I-8 and I-10.
- **EP-ARC-10 (Finance's change):** customers' collected money never passes through Durion's accounts. This fits The Board's answer 2 (a bought, processor-neutral payment service). It does not decide where the platform account sits (below).
- **EP-UX-01, EP-DOM-16:** already decided (The Board's answers 1 and 7).
- **EP-UX-05, EP-ARC-16, EP-DOM-08 (via the clause), P2:** no objection.

## For The Board

### EP-OPS-10's interim wording

**Outcome: Answer, leaning to Shared Operations' wording.**

> Until the sign-off role is agreed, the sign-off for a standing change is a recorded decision of the product's team.

**Because.** The principle's own "Why" says temporary logging that becomes permanent is how detail leaks into live. Under "binds once its role is agreed", a standing change needs no sign-off at all meanwhile. The interim wording keeps the control working now. It names no role, so Management open question 16 stays parked (I-3). It adds no gate outside the team (principles 6, 9, 11). Every Management member can live with either wording.

**What would make it firm: a question of intent for The Board.**
When a principle's duty waits on a role nobody holds yet, what happens meanwhile?
- **A.** The product's team carries the duty itself, by recorded team decision, until the role is agreed. *(I lean here.)*
- **B.** The duty does not bind until the role is agreed.
- **C.** It depends on the duty: a safety control (such as logging) takes A, anything else takes B.

It would also settle the other parked sign-offs in `../README.md`: who signs off a suppressed finding, and the interim on whether an AI agent may ever accept a risk (EP-OPS-15). On the last, principle 13 and I-8 already limit what any interim could allow.

### Where the payment platform account for a product's own customer payments sits

**Outcome: Ask the founder (leaning A).**

**What the record settles.**
- Card payments a product takes from its own customers go through the standard, bought, processor-neutral payment service (The Board, 15 December 2026, answer 2).
- The standard billing service's configuration and data sit in Revenue collection & billing operations. Procurement keeps the vendor relationship. Workplace technology & support handles console access (Management domain map, "Is the standard billing service part of the finance system?").
- The Technical Team sources the service and provides the integration each product embeds. The Management Team collects revenue centrally (Technical domain map, Billing).
- The Technical Team runs nothing in production (operating model; CLAUDE.md). So the account cannot sit in `tech:capability/standard-billing-integration`.
- EP-ARC-10 says "one platform account", with each paying customer the merchant of record on its own account under it.

**What it does not settle.** Whether that one account is a corporate asset or part of each product. Nor whether Durion takes a fee on customers' payments, which would be Durion revenue (Finance's open question). Both turn on intent.

**Question of intent for The Board.**
Is the payment relationship behind a product's customer payments a corporate responsibility held once for Durion, or part of the product each team owns end to end?
- **A.** Corporate: the one platform account sits in Revenue collection & billing operations, beside Durion's own billing. Each Product Team onboards its customers' own accounts and runs the integration in `pt:capability/billing-integration-operation`. *(I lean here: principle 9, "corporate responsibility is not decentralized"; one account across products; the recorded placement of the billing service's configuration.)*
- **B.** Product: each Product Team holds its own platform account for its product, under the standard service. Revenue collection & billing operations keeps only Durion's own billing.
- **C.** Corporate account, product operation: the account is held in Revenue collection & billing operations, but its day-to-day configuration for a product is delegated to that product's team.

Under any option, customers' money never passes through Durion's accounts (EP-ARC-10). The answer changes a capability's owner, so it needs `tech-architecture-standards` and `pt-product-development` to agree how it is carried through. The fee question is a capital and portfolio question; I do not ask it here.

## Still parked, not touched by this answer

- The role questions (Management open question 16).
- Which US states and Canadian provinces apply.
- The Positivity IP question (`bss-legal`).
- EP-DOM-06's retention wording, which waits on the records owner's agreement.
