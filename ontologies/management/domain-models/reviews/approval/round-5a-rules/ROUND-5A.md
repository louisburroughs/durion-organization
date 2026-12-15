# Approval round 5a: policies and invariants (ledger)

The method is in [`BRIEF.md`](BRIEF.md) (The Board, 15 December 2026).

**Scope:** 110 draft policies and 2 invariants in the four knowledge catalogs. The six engineering-principles policies were already accepted.

## Step 1a: the owners' review

The agent of the domain each rule governs reviewed it: 26 domain agents in all ([`findings/`](findings/)). Every one of the 112 rules has exactly one steward role, and each steward is an accepted role. The findings fall into these kinds:

- **Kind 5, an open point a recorded decision already settles** (the largest group): the open point is removed or narrowed, citing the decision.
- **Kind 2, graph nodes:** capabilities a rule governs are added to its `graph_nodes`. The largest additions are to *Legal advice from a third-party expert service* (14 capabilities and 2 subdomains) and *Financial advice is advisory* (20 nodes).
- **Kind 1, contradicts a recorded decision:** for example, a customer contract is no longer checked against the signature limit (K-17, C-01); a cross-team emergency's binding decisions are taken by the CEO or the CTO (Risk & Compliance 1); and the yearly pay adjustment sits in Talent acquisition (Human Resources 11).
- **Kind 4, wording:** a subdomain no longer "acts"; registers are named for bare codes.
- **Kind 6, a source missing for a statement of law:** one finding.

## Step 1b: team consent

All 29 domain agents answered, and the consistency reviewer checked the ids, stewards and citations. Two objections were raised in round 1. Both were inside the Management agents, and both were settled in round 2. **No objection is left.**

- **Corporate buying sits in Procurement, open question 4:** Human Resources objected that outplacement providers are already decided (Human Resources 18: Organizational well-being chooses them; Procurement sources them and holds the contract). Shared Operations consented on that evidence. The open question now reads "Whether an insurer or broker that another Management domain uses is contracted through Procurement.", and outplacement providers join the list of providers already decided.
- **Consensus unless on the executive decision list:** Strategy & Governance proposed adding termination as an entry on the list. Team Management objected under Team Management 12: each entry names one executive, and the only joint entry is a complaint's outcome. The row "Who decides a termination?" (Human Resources 1) never puts termination on the list. Strategy & Governance withdrew, and Human Resources withdrew its consent, both on reading those two rows. The text becomes: "Entry named so far: the outcome of a complaint about a member below C-level. A termination is also decided outside Management Team consensus, by the CEO and the CTO together by consensus (Human Resources 1); whether it is an entry of the list is not recorded." Strategy & Governance and Human Resources ask that it end "A C-level executive's termination goes to the board (Human Resources 1)". This is for Step 2.
- **Shared vendor selected in Component sourcing, contract held in Procurement:** Shared Operations proposed, and Architecture & Standards consented: "Preparing the supplier risk assessment and exit plan, confirming the vendor checks, holding the contract and signing sit in Procurement" (Shared Operations 5). Architecture & Standards notes that Shared Operations 5 also needs the CTO's agreement to the assessment and plan, which the policy does not yet say. This is for Step 2.
- **Cross-team points, all consented:**
  - Customer Experience agreed that *service credit and refund decisions* is governed by the pricing-limit rule.
  - Risk & Compliance and Coaching & Advice agreed to the *Enterprise risk officer* as steward of *People risk reported in aggregate only*, and to its added nodes (mgmt-080).
  - The owners of the Legal and Financial Advisory capabilities agreed to the node additions.
- **Reviewer, to fix during the apply:**
  - strip the note from the people-risk steward cell;
  - name the 4 December 2026 row behind *Runtime access to a published ontology*;
  - give the register for each bare "P-29";
  - *AI agent log retention*: its two-year floor for breach records rests on Canadian federal law only, so the policy says so, and the lack of a US source is listed as evidence still needed.

## Step 2: Governance

All six Management agents **agree** for Governance: accepting the 112 rules as Steps 1a and 1b leave them breaks no recorded decision. Each rule keeps its steward role, and open points stay open. They also agreed two wording points:

- **W1:** the executive-decision-list text ends "A C-level executive's termination goes to the board (Human Resources 1)." Here "the board" is the board of directors.
- **W2:** the shared-vendor policy adds "with the CTO's agreement to the supplier risk assessment and exit plan (Shared Operations 5)".

Nothing needed a separate choice from The Board.

**The "needs agreement" notes (Customer Experience 8 and 9).** Statement 5 of *Team carries out customer off-boarding* rests on these two rows, so the agreements they ask for are recorded here:
- Customer Experience 9 asks for agreement from Product Development and Product Evolution. Product Development consented to statement 5 by name in Step 1b. Product Evolution consented to its team's findings in Step 1b.
- Customer Experience 8 asks for agreement from Data Management & Security, but only for how leaving reasons that name a contact are handled. Statement 5 does not state that handling, so nothing in this round waits on that agreement.

## Step 3: The Board

**Confirmed** (15 December 2026): all 112 rules accepted as Steps 1 and 2 leave them. Recorded in the Management domain map, Decisions from review, "Are the policies and invariants approved?".

## Step 4: apply

- **The rule files:** the owning domain agents carried their findings, the Step 1b outcomes and W1 and W2 into the files, and set each steward. A script then set `status: accepted`, `version: 1.0.0` and `decision`, and removed the "Draft. Not agreed until the steward approves it." lines, the "Draft." openings and the "draft" tags on links to other rules in the set.
- **The graph:** the 106 `Rule` nodes of these rules have `props.status: accepted` and `props.decision`. `RuleProps` gained `decision` (`scripts/models.py`), and the JSON Schema was regenerated. Six Business Support privacy and security rules of 14 December 2026 have no `Rule` node; none was added.
- **The catalog model:** an entry's front matter may carry `decision` (`scripts/catalog_models.py`).
- **Other files:** the catalog logs, `ontologies/_schemas/README.md` and `CLAUDE.md`.
- **Left for later:**
  - Business Support `competency-questions.md` line 116 still cites open question 2 of *Access follows access policy*, which this round removed.
  - Data Management & Security kept the privacy policy's open question 1 and marked it settled, because points 14 and 16 cite the open questions by number.
  - Bare register codes other than P-29 (for example P-34) still have no register named.
  - The optional `team-risk-reporting` node is not in *Team manages its own key-person dependency* (Product Evolution).
  - The six privacy and security rules have no graph node.
