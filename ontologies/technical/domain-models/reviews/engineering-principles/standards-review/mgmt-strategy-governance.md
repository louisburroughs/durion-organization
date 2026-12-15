---
id: tech:review/engineering-principles/standards-review/mgmt-strategy-governance
status: draft
owner: mgmt:domain/strategy-governance
---
# Standards review, round 1: Strategy & Governance

**Answer.** Approve 90 of the 92 principles now, 4 of them with a change in wording. Approve the other 2 later. Binding them fits Product Team autonomy. After Product Development's check, every "Product Teams" line requires an outcome, not the Technical Team's tool. Every decision a principle leaves open stays with the product's own team. Nothing in the set adds a routine approval gate. I judge the set only on governance, autonomy, strategy, portfolio and brand. On whether each principle is good engineering I stand aside, because that is outside my domain. My consent is one input to Standards (`mgmt-shared-operations`), which approves by Management Team consensus with the CTO's agreement (Management domain map, Standards row; steward survey Shared Operations 1).

## Verdict per principle

The verdicts cover governance fit only. "Consent" means it can bind as written.

| EP id | Verdict | Note |
|---|---|---|
| EP-ARC-01 | consent | |
| EP-ARC-02 | consent | |
| EP-ARC-03 | consent | The grant is the owning team's own decision. |
| EP-ARC-04 | consent with change | Add at the end of the Product Teams line: "An exception record under this principle is a way of meeting it. An exception to the principle itself is asked of Management's Standards, which decides after the Technical Team's advice." Source: Management domain map, decision on exceptions to an approved standard. |
| EP-ARC-05 | consent | The exception is the team's own decision. |
| EP-ARC-06 | consent | |
| EP-ARC-07 | consent | |
| EP-ARC-08 | consent | |
| EP-ARC-09 | consent | |
| EP-ARC-10 | consent | Fits The Board's billing answer (15 December 2026). On merchant of record I stand aside: it belongs to Finance and Legal. |
| EP-ARC-11 | consent | |
| EP-ARC-12 | consent | |
| EP-ARC-13 | consent | |
| EP-ARC-14 | consent | |
| EP-ARC-15 | consent | Fits The Board's answer that hosting is decided per product. |
| EP-ARC-16 | consent | |
| EP-ARC-17 | consent | |
| EP-SEC-01 to EP-SEC-14 | consent | They apply Business Support's security and privacy policies, which bind as they are. I stand aside on their content. |
| EP-SEC-15 | consent with change | In the Product Teams line, replace "For other security policies, whether any exception route exists is still open." with "The same route covers every Business Support security and privacy policy (The Board, 15 December 2026)." Source: The Board's answer 6. |
| EP-UX-01 | consent with change | Principle: "Every screen a person can use meets the Web Content Accessibility Guidelines (WCAG) 2.2 at level AA, and a change never makes an existing screen less accessible than it was." Technical Team line: "Keep the approved level under review and propose any change to Standards. Publish reusable patterns that already meet it." Source: The Board's answer 1. |
| EP-UX-02 | consent | |
| EP-UX-03 | consent | Product Development's objection was accepted. The product keeps its own design system. |
| EP-UX-04 | consent | The team blocks its own release. |
| EP-UX-05 | consent with change | Replace "and layouts work in both left-to-right and right-to-left scripts" with "and layouts are made to work in right-to-left scripts before a product ships its first right-to-left language". Reason (strategy): the US comes first and Canada second (English and French). Global goals stay in the background, so every product should not pay for right-to-left support before its market needs it. |
| EP-UX-06 to EP-UX-15 | consent | |
| EP-OPS-01 to EP-OPS-09 | consent | |
| EP-OPS-10 | **later** | "A standing change ... needs a recorded sign-off" names no one who signs off. That role is parked (Management domain map, open question 16). A binding rule nobody can carry out leaves every team out of compliance. Approve it once the role is agreed. |
| EP-OPS-11 to EP-OPS-13 | consent | |
| EP-OPS-14 | consent | It already binds the figures only once Business Support sets them. |
| EP-OPS-15 | consent | The agent stops before accepting any risk, which is the cautious side of the parked role question. |
| EP-AI-01 to EP-AI-07 | consent | EP-AI-04 leaves the thresholds with the product's steward, which fits The Board's SilverGraph decision (14 December 2026). |
| EP-AI-08 | **later** | Its Product Teams line still needs agreement from `pt-product-ontology` (its own "Points left open"). Binding it before then would decide a line on another team's side. |
| EP-AI-09 to EP-AI-14 | consent | |
| EP-DOM-01 to EP-DOM-16 | consent | EP-DOM-12 places a duty on Business Support, which Marketing & Analytics Enablement agreed in its check. Who drafts the template first stays open and blocks nothing. |

## Position

- **Approve now (90):** every principle except the two below, with the changes to EP-ARC-04, EP-SEC-15, EP-UX-01 and EP-UX-05.
- **Approve later (2):** EP-OPS-10, once the sign-off role is agreed, and EP-AI-08, once `pt-product-ontology` agrees.
- **Condition on the approval as a whole** (*Proposal*, below): a start date and a transition rule.

## Interest protected

- **Product Team autonomy inside clear guardrails** (core principles 9 and 11). Only Management-approved standards bind (operating model Rev9, Technical Team section), and approving a standard must not turn the Technical Team's offers into gates.
- **One clear line of authority** (Governance). Who decides each kind of exception has to be plain, so the principles do not contradict the reserved authority of Standards.
- **The portfolio's cost and market order** (Strategy, Product portfolio management). Binding standards are a cost on every product's investment case, so they should follow the market order the company has chosen.

## Hard constraints

1. Only Management-approved standards bind teams. Approval is by Management Team consensus with the CTO's agreement (Management domain map, Standards row; operating model Rev9, Technical Team section).
2. A team asks Standards for an exception to an approved standard, and Standards decides after the Technical Team's advice (Management domain map, decision on retirement and exceptions). This is the source of the EP-ARC-04 change.
3. Product Teams are customers, and interfaces to them are never routine approval gates (`CLAUDE.md`, context-map design rules; core principle 11).
4. The Board's answers of 15 December 2026 (Technical domain map). The wording must match them, which is the source of the EP-UX-01 and EP-SEC-15 changes.
5. The repository is public. No ADR text is copied and no Positivity module, service or vendor is named, and the side notes are deleted on approval (The Board, 15 December 2026, point 4). This is a disclosure-policy point.
6. Role questions are parked, not decided by an approval (Management domain map, open question 16). This is the source of the EP-OPS-10 "later".

## What would change my mind

- **On EP-OPS-10:** an agreed sign-off role, or a recorded interim rule from The Board.
- **On EP-AI-08:** `pt-product-ontology`'s agreement to its line.
- **On EP-UX-05:** a recorded strategy decision to enter a right-to-left market soon. I would then consent as written.
- **On the transition rule:** if Standards shows that its exception route already handles existing products without a team being out of compliance on the day of approval, I drop the condition.

## How approved principles enter the catalog and graph

**C: six policy entries in the catalog, one per theme, and 92 `Rule` nodes in the graph, one per principle.**

- **Six policy entries.** Standards reviews the principles theme by theme, and six entries keep the catalog readable. Each entry lists its principles under their stable EP ids.
- **92 `Rule` nodes.** The governance actions work on one principle at a time: an exception (decided by Standards), a retirement (approved by Standards) and an "approve later" like the two above. Each needs an id it can point to. A `Rule` node per principle also lets each "Applies to" list become `governed_by` edges to the exact capabilities, which a theme-level rule would blur.
- Each `Rule` node cites its theme's policy entry as its catalog source.

This needs agreement from `tech-knowledge-engineering`, which owns the method.

## Proposals

1. **Start date and transition rule** for the approval. It builds on the Standards row and the exceptions decision in the Management domain map, and on Positivity being an existing product.
   - Approved principles bind new and changed work from the approval date.
   - Each team brings its existing parts into line through a dated plan in its own backlog. Standards is told of the plan; it does not approve it.
   - Until the plan's date, a gap the plan lists is not a breach.
   - To adopt it, Standards (`mgmt-shared-operations`) has to decide it, with the CTO's agreement. Needs agreement from `mgmt-shared-operations`.
2. **Wording for an exception record versus an exception to the standard.** This is the EP-ARC-04 sentence above. It builds on the same exceptions decision. To adopt it, `tech-architecture-standards` accepts the sentence.

## Cross-team conflicts

1. **"Design system" means two things.** My Brand & corporate communications subdomain owns the corporate design system and style guide (Management domain map). EP-UX-03 and EP-UX-13 speak of the Technical Team's "shared design system", which products may adopt. These are different things, but the name is the same. The shared token source should not be read as the corporate brand's design system, and product brands stay with Product Teams. Files: the Management domain map (Brand & corporate communications) and `principles-user-experience.md` (owner `tech-architecture-standards`). **What it changes:** none of a journey's stages, a capability's owner or a specification's outcome. Park it in the Technical domain map's open questions.
2. **Approved, but tagged Proposed.** The Board's answer 8 says the domain-modelling lessons enter the product-ontology guides as rules tagged *Proposed*, after Standards approves them. Approved standards appearing as Proposed rules may confuse readers about what binds. `CLAUDE.md` forbids upgrading a rule without a recorded decision, so this is left for The Board to clarify, not settled here. **What it changes:** none of the three. Park it in the Management domain map's open questions (Governance).

## Open questions and knock-on effects

- **The Positivity IP.** The principles are lessons drawn from Positivity's ADRs, and who owns the Positivity IP is still undecided (Management domain map; `CLAUDE.md`, Known gaps). The Board directed the import, and no ADR text is copied, so I do not block. Business Support Legal (`bss-legal`) should still confirm that adopting the lessons as Durion standards does not depend on that decision. Product portfolio management owns Durion's IP.
- **Stale "Points left open".** The sections in `principles-security.md`, `principles-architecture.md`, `principles-user-experience.md` and `principles-delivery.md` still list points The Board answered on 15 December 2026. They should be updated before approval.
- **Files the approval would touch:** the Technical catalog (six policy entries) and graph (92 `Rule` nodes); product-ontology guides 1, 2, 3, 5, 6 and 9 (EP-DOM, tagged Proposed); the ADR and DDR templates (non-goals); deletion of `side-notes/`; and the Management domain map's Decisions from review (the approval itself).

## Round 2

**In short.** I can live with every other member's position except one: approving EP-AI-08 **now**. I change my position on EP-OPS-10 (from "later" to "now, with a change") and on EP-ARC-04 (I drop my wording for Shared Operations', adding Risk & Compliance's risk-entry sentence). I keep my change to EP-UX-05 and my transition condition, but neither blocks the rest of the set.

### 1. EP-AI-08

- **Risk & Compliance** wants EP-AI-08 approved now, so that every AI control can be traced and tested, within its view that open points already bind only once they are settled. **Shared Operations** wants it approved later, so that a line binding Product Ontology practice is not approved before that domain is asked. **Finance** stands aside.
- **I cannot live with "now". This objection stays open.** Its Product Teams line binds a practice on `pt-product-ontology`'s side, and that agent has not been asked (`principles-ai.md`, Points left open 1). A proposal that touches another agent's side needs that agent's agreement before it is adopted. Sources: `CLAUDE.md` (agents on the same topic; ask rather than guess when responsibility moves between teams) and this agent's instructions (mark a proposal on another agent's side "needs agreement from"). The cost of waiting is low: one question to one agent. Unlike EP-OPS-14, the principle does not say it binds only once the missing answer exists.
- **What would move me:** `pt-product-ontology`'s recorded agreement. A third option would also do: approve it now with the Product Teams line reading "binds once `pt-product-ontology` agrees; until then it is guidance".

### 2. EP-OPS-10

- **Shared Operations and Finance** want it approved now, so that a parked role question does not hold back a sound rule. **Risk & Compliance** wants it approved now with "unless a legal hold applies", so that raised logs cannot be deleted while a legal hold stands (Management domain map, reach of legal holds).
- **Change of position.**
  - `previous`: approve later, because nobody is named to sign off a standing change.
  - `updated`: consent with change. Take Risk & Compliance's legal-hold change. Add to the Principle, after "needs a recorded sign-off": "(the sign-off binds once its role is agreed: Management domain map, open question 16)".
  - `new_evidence`: Shared Operations' and Risk & Compliance's point that EP-OPS-14 already binds its parked parts only once they are settled. EP-OPS-10 can follow the same pattern, so approving it decides no role and leaves no team unable to comply.
  - `constraint_check`: role questions stay parked (open question 16); no role is decided; no team is gated.

### 3. EP-ARC-04

- **Shared Operations** wants Standards to decide an exception to an approved standard, while the team keeps its own boundary exceptions, so that the reserved authority in the Management domain map is respected without a routine gate. **Risk & Compliance** wants every exception that leaves a risk recorded as a risk entry for Enterprise risk, so that risk stays within the board of directors' risk appetite (Management steward survey mgmt-068).
- **I can live with both, and I combine them.**
  - `previous`: my own added sentence.
  - `updated`: Shared Operations' wording in full, with Risk & Compliance's last sentence added: "Each exception that leaves a risk is reported to Enterprise risk as a risk entry."
  - `new_evidence`: Shared Operations' wording separates "a departure this standard allows" from "an exception to the standard" more exactly than mine did.
  - `constraint_check`: it matches the Management domain map's decision on exceptions, Board answer 6, and mgmt-068. The report to Enterprise risk is a hand-over, not an approval, so it adds no gate.

### 4. Other wording changes

- **Risk & Compliance's changes.** It wants these changes so that risk stays within the board-approved appetite, holds prevail and controls stay traceable. I can live with all four:
  - EP-ARC-16: check legal and trade obligations before a new country. This fits the market order in Strategy.
  - EP-SEC-15: the risk appetite. Merge it with Shared Operations' wording of the same line.
  - EP-OPS-11: the legal hold, and reporting data loss to Enterprise risk.
  - EP-OPS-14: the risk appetite.
- **Finance's change to EP-DOM-08** limits it to a product's measures, so that an engineering standard does not decide Durion's open accounting policy. I can live with it.
- **Finance's change to EP-ARC-10.** Finance wants customer money kept out of Durion's accounts and Durion's billing configuration placed in Revenue collection & billing operations, so that books and revenue stay clean. **I can live with it.** One note for Product portfolio management: whether Durion takes a fee on customers' card payments is an open portfolio and strategy question (Finance's own open question). This wording does not settle it, and it should not be read as settling it.
- **Finance's suggestion on EP-DOM-06** (deletion at the end of retention): I stand aside, because records retention is outside my domain.
- **Shared Operations' change to EP-DOM-16** (non-goals in the ADR template, The Board's answer 7): I consent.
- **My change to EP-UX-05** (right-to-left layouts before the first right-to-left language): no other member answered it. I keep it, because of the market order in Strategy (US first, then Canada). It is not a block: if another member objects, I would accept the text as written and park the point in the Management domain map's open questions (Strategy).

### 5. Conditions on the approval

- **Shared Operations P1** wants an outcome to bind at once and the use of an unpublished Technical deliverable to bind from its publication, so that teams are never bound to something that does not exist. **P2** wants the set published as version 1. I can live with both.
- **Risk & Compliance** wants one clause in each policy saying that legal obligations, legal holds and Business Support's security and privacy policies prevail. I can live with it, and I consent.
- **My transition rule** does not overlap with P1. P1 covers what a team must use. Mine covers what is already built on the approval date.
  - `updated` (*Proposal*): fold it into P1 as a second sentence: "Parts already built when a principle is approved are brought into line by a dated plan in the team's own backlog; a gap the plan lists is not a breach before the plan's date."
  - `constraint_check`: the plan is the team's own. Standards is told of it and does not approve it, so it adds no gate. An exception beyond the plan still goes to Standards. This needs agreement from `mgmt-shared-operations`.

## Round 3

**In short.** I consent to all five sections of Shared Operations' merged set and to Finance's proposal. I have no objection open, so nothing from me goes to the Founder agents.

### Section 1: EP-AI-08

**Consent.** I can live with both formulations:

- **Approve now, with the Product Teams line binding only once `pt-product-ontology` agrees.** This is the third option I offered in Round 2.
- **Approve later.**

Either way, no line binds on `pt-product-ontology`'s side before it agrees. That was my only objection, and it is now met.

### Section 2: EP-OPS-10

**Consent.** I can live with both formulations:

- **Mine:** "the sign-off binds once its role is agreed".
- **Shared Operations':** "Until the sign-off role is agreed, the sign-off for a standing change is a recorded decision of the product's team".

I prefer Shared Operations' sentence, because it gives teams a rule they can carry out now. It names no role, so open question 16 stays parked. It also keeps the decision inside the team, so it adds no gate. The legal hold is covered by the general clause in section 5, and I consent to that.

My position changes:

- `previous`: my own interim wording.
- `updated`: either wording, with Shared Operations' preferred.
- `new_evidence`: Shared Operations' point that a decision of the product's team is not a role.
- `constraint_check`: no role is decided (open question 16), no gate is added outside the team, and legal holds prevail through the general clause.

### Section 3: EP-ARC-04, the merged wording

**Consent.** The merged wording meets the decision in the Management domain map: Standards decides an exception to an approved standard, after the Technical Team's advice. It also takes in Board answer 6 and mgmt-068. A team's exceptions to its own boundary rules stay with the team, so this adds no routine gate.

### Section 4: changes proposed by one member

**Consent to all of them, with one stand-aside.**

- The changes I consent to are Risk & Compliance's changes to EP-ARC-16, EP-SEC-15, EP-OPS-11 and EP-OPS-14, Finance's changes to EP-ARC-10 and EP-DOM-08, and my own change to EP-UX-05.
- On Finance's suggestion for EP-DOM-06 I stand aside, because records retention is outside my domain.
- My portfolio note on EP-ARC-10 stands. The wording does not settle whether Durion takes a fee on customers' card payments.

### Section 5: conditions on the approval

**Consent** to all three conditions:

- the general clause;
- the start date and transition rule, merged with P1;
- P2, publishing the set as version 1.

These meet the condition I set in round 1.

### Finance's proposal

Finance proposes adding "and Durion's own accounting policies govern its books and financial statements" to the general clause. **Consent.** It places Durion's own accounting policy where it already sits, in Accounting & financial reporting. It does not reach a product's operational measures, and it contradicts nothing in Governance. If it is adopted, Finance drops its EP-DOM-08 change, and I can live with that too.

### Still parked (not objections)

- **Two cross-team notes**, which change no journey's stages, no capability's owner and no specification's outcome:
  - "design system" meaning two things: Technical domain map;
  - approved principles entering the guides tagged Proposed: Management domain map, for The Board.
- **The Positivity IP question**, which needs a check by `bss-legal`.
