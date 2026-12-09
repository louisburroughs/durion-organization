---
id: mgmt:domain-model/review/open-register/choices
status: draft
owner: Management Team (Governance)
---

# Open register: choices for The Board (consent, choice of options)

Collated by the knowledge steward on 9 December 2026 from `ROUND-2-OUTCOME.md` (section "Consent, choice of options (20)"), the four `register-<team>.md` files and `round-2/`. **This file decides nothing and invents nothing.** Each "Proposed pick" is the owning agent's own preferred option with its conditions, a proposal until The Board's answer is recorded. The owning agent is the first agent named in the "Owning agent(s)" column of the item's row in its register. Where that agent states a preference only as "my own round 1 answer" or "my proposal", that counts as its preference. Every option below is acceptable to every responding agent unless a "Not acceptable" line says otherwise.

## Summary

| Item | Question | Owning agent | Proposed pick | FLAG |
| --- | --- | --- | --- | --- |
| mgmt-071 | "Risk appetite to Procurement": the row names no message. | mgmt-risk-compliance | B (row 102 stands); A also acceptable with one change | |
| mgmt-085 | Which matters fall under which subject in the Management Team's own-deadlock route. | mgmt-team-management | — (FLAG: Board to choose) | FLAG |
| tech-040 | Which capability writes the ambiguity-detection criteria (AAE 10). | tech-ai-agent-engineering | A (new capability `ambiguity-criteria-writing`), with the criteria named and read by an edge | |
| pt-052 | Which SRE capability confirms a plan's service levels, and the edge to `plan-and-subscription-design`. | pt-go-to-market | A (new SRE capability `plan-service-level-confirmation`) | |
| pt-111 | What the Product Team does with a vendor failure notice in Product continuity planning. | pt-product-evolution | B (plan marked for review; hand-over to `team-vendor-exit-planning`) | |
| mgmt-058 | Wording of the stage 5 `gap` of `mgmt:journey/capital-raise`. | mgmt-finance-investor-relations | B, with the sentence on drafting dropped (otherwise `bss-legal` objects as stale) | |
| mgmt-076 | Technical Team's "Service agreements" row and its cross-domain contract. | mgmt-shared-operations | A (the providing subdomain is the party) | |
| bss-057 | Which Technical subdomain receives the single vulnerability notice. | bss-data-management-security | A (Reusable frameworks & components, via `component-advisory-and-withdrawal`) | |
| bss-059 | Which Technical and Product Team subdomains hold data to suspend disposal for. | bss-data-management-security | By part: Product B (or A with Product design & UX); Management C plus Procurement; Technical A | |
| bss-061 | Where each team's restricted store sits (privacy referral). | bss-data-management-security | By part: Technical C (B also acceptable); Management B; Product Team Knowledge acquisition & practitioner research | |
| tech-045 | Does a packaged innovation need a licence record? | tech-architecture-standards | A (every component has a licence record) | |
| tech-059 | What follows when criteria do not match the published role and pay framework. | tech-talent-development | B (criteria not published until they match), with HR's condition | |
| tech-063 | Which report informs the Management Team of agreed criteria; does `readiness-review` stay in stage 1. | tech-talent-development | B (`advancement-and-transfer-reporting`), with HR's condition | |
| tech-066 | What happens if the team still cannot agree after an escalation returns a matter. | tech-team-management | B (to The Board with positions, no second escalation) | |
| tech-074 | Which ends the "SRE and DevOps" row has in both context maps. | tech-delivery-practices-tooling | B (SRE only; DevOps on the pipeline row), with the route stated | |
| tech-079 | Which capability sends the reply and credit back to Local innovation. | tech-experimentation-innovation | B (`product-team-innovation-intake`), with one sender and the row drawn | |
| tech-081 | Which Technical subdomain is the party to the service-agreements row (SO 10). | tech-experimentation-innovation | B (Packaging & dissemination via `technical-service-offering`), with the providing subdomain named | |
| pt-057 | Is chargeback evidence supply its own capability or an operation of Customer contract register. | pt-go-to-market | B (operation of `customer-contract-register`), with stage 2 of `card-chargeback` naming the hand-over | |
| pt-075 | Which capability reports back at stage 5 of `innovation-generalization-and-validation` (agreed part stands). | pt-product-evolution | B (`innovation-outcome-reporting`), with it as the only sender | |
| pt-076 | Does the harvested ontology reach `semantic-model-registration` by a typed edge or a `uses` stage. | pt-product-evolution | A (typed edge `triggers`, read as an offer) | |

Items marked FLAG: 1 (mgmt-085). pt-076 and tech-040 are picks on the owner's own proposal where it also accepts the other option; see their notes.

---

## mgmt-071

**Question:** "Risk appetite to Procurement": the row names no message.

**Owning agent:** `mgmt-risk-compliance`. **Its preference:** B; A with one change.

**Options:**
- **A** (`mgmt-risk-compliance`): nothing crosses from Enterprise risk to Procurement under "Risk appetite to Procurement"; strike that wording from Enterprise risk's side; the message is "approved risk appetite", Governance to Procurement. Condition: the appetite is the one Governance has set and the board has approved, applied in Enterprise risk's assessment; Enterprise risk does not originate it and it reaches Procurement through Governance. Row 102 keeps its content, with Governance as sender, and the other two messages stay (`mgmt-shared-operations` objects if the row were removed).
- **B** (`mgmt-shared-operations`): the row names its message (Management context-map.md row 102): risk appetite goes from Enterprise risk to Procurement and the accepted assessment goes back. No condition; `mgmt-strategy-governance` objects only to wording that makes Enterprise risk the author of the appetite.

**Other agents:**
- `mgmt-shared-operations`: B preferred; A only if row 102 keeps its content.
- `mgmt-strategy-governance`: B; A also.

**Proposed pick:** B (`mgmt-risk-compliance`), with the row's wording saying the appetite is the one Governance has set and the board has approved (`mgmt-risk-compliance` can live with the row if so worded).

---

## mgmt-085

**Question:** Which matters fall under which subject in the Management Team's own-deadlock route.

**Owning agent:** `mgmt-team-management`. **Its preference:** no preference stated (round 2: "A or B (both)"; A is more precise). **FLAG**

**Options:** both labelled Proposal; both agree on strategy and product direction (CEO settles), people and hiring (direction only) and the reserved debt, equity and sale of the company (both, no tie-breaker).
- **A** (`mgmt-strategy-governance`): Technical matters (CTO settles) are Standards and Shared services management where the matter is technical, plus the Technical Team's standards proposals; finance and sales (direction only) include a team's pricing or contract above the limit; a matter that fits no subject or two (Governance's own operating rules, Risk & Compliance outside an emergency, Workplace technology, Procurement) is direction only; Governance keeps the classification on the executive decision list and the board approves a change. Condition: a matter fitting no subject or two stays direction only, never a tie-break inside the team (principle 10) (`mgmt-team-management`).
- **B** (`mgmt-team-management`): Technical matters (CTO settles) are all matters in Shared Operations (standards, workplace technology and procurement of technology) and the product's technical direction; Risk & Compliance matters and anything fitting no class are direction only until the Board says otherwise; a matter spanning two classes is direction only. Condition: Governance keeps the classification on the executive decision list and the board approves any change, as in A (`mgmt-strategy-governance`).

Note: both agents note the reserved list may be policy content (P).

**Other agents:**
- `mgmt-strategy-governance`: A (its own); B also.

**Proposed pick:** — (FLAG: Board to choose)

---

## tech-040

**Question:** Which capability writes the ambiguity-detection criteria (Knowledge Engineering) (AAE 10).

**Owning agent:** `tech-ai-agent-engineering`. **Its preference:** A ("A is my proposal"); B also acceptable (simpler).

**Options:** either way the criteria need a named capability and an edge that `ambiguity-detection` reads (`tech-ai-agent-engineering`).
- **A** (`tech-ai-agent-engineering`): add the candidate capability `tech:capability/ambiguity-criteria-writing` ("Ambiguity criteria writing") in `tech:subdomain/ontology-engineering-methods`, mode ai-led-human-approved, provider in-house, owned by `tech:role/ontology-methodologist`, with the edge `ambiguity-detection` requires it and a use at stage 2 of `tech:journey/domain-agent-method-release`. Condition: the role and mode are marked as Proposals (`tech-knowledge-engineering`).
- **B** (`tech-knowledge-engineering`): `tech:capability/knowledge-graph-and-catalog-method` writes the criteria through its output "The ambiguity criteria"; add the edge `tech:capability/ambiguity-detection` requires `tech:capability/knowledge-graph-and-catalog-method`; no new capability.

**Other agents:**
- `tech-knowledge-engineering`: B (its own); A also.

**Proposed pick:** A (`tech-ai-agent-engineering`), with the role and mode marked as Proposals and the edge that `ambiguity-detection` reads.

---

## pt-052

**Question:** Which SRE capability confirms a plan's service levels, and the edge from it to `pt:capability/plan-and-subscription-design`.

**Owning agent:** `pt-go-to-market`. **Its preference:** A; B also.

**Options:** either way the confirmation rests on the team's recorded targets where there are no measurements (`pt-product-development`).
- **A** (`pt-go-to-market`): add a candidate capability `pt:capability/plan-service-level-confirmation` in `pt:subdomain/sre` and the edge `plan-and-subscription-design` requires it; `reliability-monitoring` stays as is.
- **B** (`pt-product-development`): `pt:capability/reliability-monitoring` (SRE) confirms that a plan's service levels can be kept; add the edge `reliability-monitoring` precedes `plan-and-subscription-design` and a row SRE to Pricing & subscriptions, resting on `recovery-exercising`. Condition: the edge is drawn and the row from SRE to Pricing & subscriptions is added (`pt-go-to-market`).

**Other agents:**
- `pt-product-development`: A or B (it owns SRE; `pt-go-to-market` says it should choose).

**Proposed pick:** A (`pt-go-to-market`), with the confirmation resting on the team's recorded targets where there are no measurements. Note: `pt-product-development` owns SRE and states no preference.

---

## pt-111

**Question:** What the Product Team does with a vendor failure notice in Product continuity planning (PE 11, Product Development 11); `pt.undecided.team-side-without-members` stays.

**Owning agent:** `pt-product-evolution`. **Its preference:** B (its own); A acceptable.

**Options:** either way neither changes the budget or the purchasing limits (`pt-finance`).
- **A** (`pt-product-development`): on a vendor failure notice, Product continuity planning records it against the plan, reviews the sections that depend on the vendor, and puts to the team's consensus whether to start exit planning; exit planning and the vendor stay in Purchasing & outside services; one guarantee and one scenario state this. Condition: the plan is still marked as needing review at once and the hand-over to `team-vendor-exit-planning` is kept; the plan record does not wait for consensus (`pt-product-evolution`).
- **B** (`pt-product-evolution`): `pt:capability/product-continuity-planning` records the notice against the matching vendor dependency and marks the plan as needing review; the Continuity steward updates the plan between reviews without waiting for consensus and the next periodic review takes the change to the team's consensus; where the team leaves the vendor the plan hands over to `pt:capability/team-vendor-exit-planning`; one guarantee and one scenario. Condition: SRE's published vendor services are still used to find the sections that depend on the vendor, and the team's consensus still decides whether to start exit planning (`pt-product-development`).

**Other agents:**
- `pt-finance`: A or B; B's hand-over to `team-vendor-exit-planning` is the clearer link.
- `pt-product-development`: A or B.

**Proposed pick:** B (`pt-product-evolution`), with `pt-product-development`'s condition. Note: `pt-product-evolution` says B needs `pt-finance`'s agreement, which `pt-finance` gave.

---

## mgmt-058

**Question:** Wording of the stage 5 `gap` of `mgmt:journey/capital-raise`.

**Owning agent:** `mgmt-finance-investor-relations`. **Its preference:** B (prefer); A and C also.

**Options:** `mgmt-finance-investor-relations` objects only to wording that makes Legal instruct financing counsel.
- **A** (`bss-legal`): "No capability covers Legal's advice on financing documents; the nearest, bss:capability/legal-constraint-explanation, is framed for a team's own work and is not widened. Drafts and filings come from outside counsel. Signature authority for financing documents and the state securities rules that apply are not recorded."
- **B** (`mgmt-finance-investor-relations`): "Legal advises on request through bss:role/regulatory-advisor. Whether Legal drafts financing documents is open (bss.undecided.transaction-contract-support-scope). Signature authority for financing documents is not recorded." Not acceptable as written: `bss-legal` objects as stale (bss-119 retires `bss.undecided.transaction-contract-support-scope`); `bss-legal` could live with B if the sentence on drafting were dropped.
- **C** (`mgmt-shared-operations`): "No capability covers Legal's support of financing documents."

**Other agents:**
- `bss-legal`: A (its wording); C also fine; B only if the drafting sentence is dropped.
- `mgmt-shared-operations`: C preferred; A and B also acceptable.

**Proposed pick:** B (`mgmt-finance-investor-relations`), with the sentence "Whether Legal drafts financing documents is open (...)" dropped, which is `bss-legal`'s condition. As collated, only A or C reach consent without that change.

---

## mgmt-076

**Question:** Technical Team's "Service agreements" row and its cross-domain contract.

**Owning agent:** `mgmt-shared-operations`. **Its preference:** A; B acceptable as a single contact point.

**Options:** the Technical service-agreements row needs one cross-domain contract under either option.
- **A** (`mgmt-shared-operations`): the Technical party is the subdomain that provides the service: `tech:subdomain/technology-research-experiments` for research, `tech:subdomain/tools-development-sandboxes` for tools, the owning subdomain for a method (for example `tech:subdomain/technology-portability-migration-methods`), with one cross-domain contract. Condition: the contract still names `technical-service-offering` as the source of the service description (`tech-experimentation-innovation`).
- **B** (`tech-experimentation-innovation`): the party is `tech:subdomain/packaging-dissemination`, through `tech:capability/technical-service-offering`, and the cross-domain contract names that capability as the Technical side. Condition: the agreement still names the providing subdomain for each service; `mgmt-shared-operations` objects if B meant it could not name who provides the service.

**Other agents:**
- `tech-experimentation-innovation`: A or B; prefers B.
- `bss-service-management`: stands aside; either, provided the Business Support side stays `bss:subdomain/service-catalog-service-levels`.

**Proposed pick:** A (`mgmt-shared-operations`), with the one cross-domain contract naming `technical-service-offering` as the source of the service description.

---

## bss-057

**Question:** Context-map link: single vulnerability notice from Security operations & incident response to the Technical Team (receiving subdomain not named).

**Owning agent:** `bss-data-management-security`. **Its preference:** A; B also.

**Options:** either way the notice is sent once and passed on inside the team (DSS 6: one notice, adopters found from the shipped-component inventory) (`bss-data-management-security`).
- **A** (`bss-data-management-security`, `tech-delivery-practices-tooling`): the single vulnerability notice goes to Reusable frameworks & components in the Technical Team, through `tech:capability/component-advisory-and-withdrawal`.
- **B** (`tech-architecture-standards`): it is received by CI/CD practices & pipeline tooling (`tech:capability/dependency-watch-tooling`) and passed on inside the Technical Team to `recommended-component-watch` and `component-advisory-and-withdrawal`. Condition: CI/CD practices & pipeline tooling only passes it on and does not own the response (`tech-delivery-practices-tooling`).

**Other agents:**
- `tech-delivery-practices-tooling`: A preferred; B livable.
- `tech-architecture-standards`: A or B; does not object to A as the row on the context map.

**Proposed pick:** A (`bss-data-management-security`), with the notice sent once and passed on inside the team.

---

## bss-059

**Question:** Context-map link: Records management & retention to every holder to suspend disposal (subdomains not named).

**Owning agent:** `bss-data-management-security` (the register's first agent). Per part, the agent whose team's part it is.

**Options (by part):**
- **A** (`bss-data-management-security`): Product Team DevOps and Customer success & accounts; Technical Team Tools-development sandboxes and Automation & agent tooling; Management Team Workplace technology & support and Corporate records keeping.
- **B** (`pt-product-development`, Product Team part): DevOps and Product design & UX only; SRE's sandboxes need no row.
- **C** (`mgmt-shared-operations`, Management part): `mgmt:subdomain/workplace-technology-and-support` and `mgmt:subdomain/procurement`, the Governance and Human Resources holders left to their agents.

Conditions: Procurement must be on the Management list (`mgmt-shared-operations` could not live with a list that leaves it out); Corporate records keeping and Human Resources holders are for `mgmt-strategy-governance` and `mgmt-human-resources`, who gave no round 2 answer on this item; for the Product Team, DevOps and Product design & UX stay if Customer success & accounts is drawn (`pt-product-development`), and `bss-data-management-security` drops Customer success & accounts if `pt-product-development` says DevOps covers disposal at off-boarding; a list of holders in the hold-notice routing, not one link per record, is enough (`bss-data-management-security`). Only the Technical part has no answer from a Technical agent (it rests on `bss-data-management-security` alone).

**Other agents' preferences:**
- `bss-data-management-security`: Product B; Management C plus Corporate records keeping where Governance's agent confirms it; Technical A.
- `mgmt-shared-operations`: C, and the Management part of A if Procurement is added.
- `pt-product-development`: B for the Product Team part; also A if Product design & UX is added.

**Proposed pick (by part):**
- Product Team part: B, DevOps and Product design & UX (`pt-product-development`; `bss-data-management-security` also accepts B).
- Management part: C, Workplace technology & support and Procurement (`mgmt-shared-operations`), with Corporate records keeping added only where `mgmt-strategy-governance` confirms it (`bss-data-management-security`'s condition).
- Technical part: A, Tools-development sandboxes and Automation & agent tooling (`bss-data-management-security`; no Technical agent answered).

---

## bss-061

**Question:** Context-map link: privacy referral from the Technical Team and Management Team; where each team's restricted store sits.

**Owning agent:** `bss-data-management-security` (the register's first agent). Per part, the agent whose team's part it is.

**Options (by part):**
- **Product Team part** (compatible between the two responders): Knowledge acquisition & practitioner research (`bss-data-management-security`, `pt-product-ontology`).
- **Technical part:**
  - A (`bss-data-management-security`): Practitioner research methods (research data) and Onboarding & capability assessment (assessment data). Not acceptable to `tech-knowledge-engineering` (cannot support naming that subdomain unless it holds personal data) or `tech-talent-development` (cannot live with a row naming Practitioner research methods as holder of assessment data).
  - B (`tech-knowledge-engineering`): Practitioner research methods holds no restricted store and no row is drawn from it.
  - C (`tech-talent-development`): assessments in Onboarding & capability assessment, development plans in Mentoring & skill growth, readiness findings in Advancement & transfer pathways, one row from Onboarding & capability assessment.
- **Management part:**
  - A (`bss-data-management-security`): Talent acquisition (candidate assessments). Acceptable to `mgmt-human-resources` only if worded "applicant assessments, until selection and hand-over to new-hire intake", in addition to B.
  - B (`mgmt-human-resources`): Human Resources, the HR/payroll system under Payroll & benefits, with Employment & separation recording employment facts.

Condition for all: every restricted store has a named holder under the retention schedule (`bss-data-management-security`).

**Other agents' preferences:**
- `bss-data-management-security`: Technical B or C; Management B.
- `mgmt-human-resources`: Management B; stands aside on the others.
- `tech-knowledge-engineering`: Technical B or C.
- `tech-talent-development`: Technical C, and A's Onboarding & capability assessment half, and B; stands aside on Management.
- `pt-product-ontology`: Product Team part; stands aside on the others.

**Proposed pick (by part):**
- Technical part: C (`tech-talent-development`, whose team's part it is; `tech-knowledge-engineering` and `bss-data-management-security` accept B or C).
- Management part: B (`mgmt-human-resources`; `bss-data-management-security` also prefers B).
- Product Team part: Knowledge acquisition & practitioner research (`pt-product-ontology`).

---

## tech-045

**Question:** A&S 8: does a packaged innovation need a licence record?

**Owning agent:** `tech-architecture-standards`. **Its preference:** A; B only on its condition.

**Options:** either way the licence obligation is not made to depend on advice (`bss-legal`).
- **A** (`tech-architecture-standards`): a packaged innovation entering the maintained set needs a record in `tech:capability/licence-clearance-record-keeping`, like any other component (the licences of the third-party material in it and the licence it is released under).
- **B** (`bss-legal`): it needs the component licence record only where it contains or depends on third-party or open-source material; one made wholly by Durion with no such material needs no licence record and is recorded as Durion IP in `bss:capability/ip-recording`. Conditions: a Durion-only packaged innovation still has its release licence recorded in the register entry, pointing to `ip-recording`, so the one register stays complete (`tech-architecture-standards`); Durion-made material is recorded as IP in `ip-recording` (`bss-legal`).

**Other agents:**
- `bss-legal`: A or B (no stake in which the Technical Team picks).
- `bss-procurement-advisory`: stands aside; either.

**Proposed pick:** A (`tech-architecture-standards`), with the licence obligation not made to depend on advice.

---

## tech-059

**Question:** TD 2: what follows when criteria do not match the published role and pay framework.

**Owning agent:** `tech-talent-development`. **Its preference:** B ("my round 1 answer"); A also acceptable.

**Options:**
- **A** (`mgmt-human-resources`): criteria and framework are drafted in parallel and neither waits; an agreed criterion pointing to a role the published framework does not have still stands for the Technical Team's own decisions, but role and pay change only to a published role at its one published rate; the Technical Team requests the missing role from Talent acquisition and the Management Team decides (HR 12). Condition: role and pay change only to a published role at its one published rate, as A says (`tech-talent-development`, HR 12).
- **B** (`tech-talent-development`): criteria that do not match the published framework are not published and no advancement is decided on them; the Technical Team revises the criteria, or sends a request to the Management Team in the next `tech:capability/advancement-and-transfer-reporting` report, and the framework stays as published until Management changes it. Condition: a request for a missing role goes to Talent acquisition and the Management Team decides, not only through the Technical report (`mgmt-human-resources`).

**Other agents:**
- `mgmt-human-resources`: A (its own); B also, with one change.

**Proposed pick:** B (`tech-talent-development`), with a request for a missing role going to Talent acquisition and the Management Team deciding (`mgmt-human-resources`).

---

## tech-063

**Question:** TD 1: which report informs the Management Team of agreed criteria; whether `readiness-review` stays in stage 1 of `pay-change-after-advancement`.

**Owning agent:** `tech-talent-development`. **Its preference:** B (its own); A also acceptable.

**Options:** agreed part (`mgmt-human-resources`, `tech-talent-development`): `tech:capability/readiness-review` leaves stage 1 of `mgmt:journey/pay-change-after-advancement`. Either way: no member names in either report (`tech-talent-development`).
- **A** (`mgmt-human-resources`): "Agreed advancement criteria", sent by Advancement criteria definition to Talent acquisition's role and pay frameworks, which informs the Management Team.
- **B** (`tech-talent-development`): `tech:capability/advancement-and-transfer-reporting` also tells the Management Team of agreed criteria (no member names), and stage 1 keeps `mgmt:capability/advancement-outcome-intake` and that report. Condition: the Technical report is also sent to Talent acquisition's role and pay frameworks (`mgmt-human-resources`).

**Other agents:**
- `mgmt-human-resources`: A (its own); B also, with one change.

**Proposed pick:** B (`tech-talent-development`), with the report also sent to Talent acquisition's role and pay frameworks and no member names; the agreed part stands.

---

## tech-066

**Question:** TM 3: what happens if the team still cannot agree after an escalation returns a matter.

**Owning agent:** `tech-team-management`. **Its preference:** B (its own); A also.

**Options:** all three agree that nothing is decided for the team and the status quo stands (for hiring, no vacancy is opened and nobody is handed over), and that facilitation may be offered again. `mgmt-strategy-governance` objects only to a route in which Governance or the board decides for the team. A and B are the same in effect.
- **A** (`bss-coaching-advice`): Governance is not asked a second time on the same question; the unresolved matter and each member's position go to the Management Team's route for the steward (The Board).
- **B** (`tech-team-management`): no second escalation to Governance; the team sends the matter to The Board with each member's position; applies to every matter, as the hiring route does.
- (C, `mgmt-strategy-governance`: the team may escalate a second time only if it states what has changed; Governance reports a matter still stalled after a second escalation to the board as information. Not acceptable as it stands to `bss-coaching-advice` or `tech-team-management`.)

**Other agents:**
- `bss-coaching-advice`: A or B.
- `mgmt-strategy-governance`: C (its own); A and B also.

**Proposed pick:** B (`tech-team-management`). Knock-on: the hiring route already ends at The Board with no second escalation; A and B extend that to every matter.

---

## tech-074

**Question:** DPT 1: which ends the "SRE and DevOps" row has in both context maps.

**Owning agent:** `tech-delivery-practices-tooling`. **Its preference:** B; A livable.

**Options:** both agree on the Technical end, `tech:subdomain/reliability-observability-practices`.
- **A** (`pt-product-development`): the Product Team end is two rows, SRE (recovery exercising, incident practice, runbooks and on-call) and DevOps (capacity planning), each named "reliability and observability practices & tooling"; rename the existing SRE row and add a DevOps row. Condition: the DevOps capacity-planning row stays separate from the pipeline row (`tech-delivery-practices-tooling`).
- **B** (`tech-delivery-practices-tooling`): the Product Team end is `pt:subdomain/sre` only, renamed "reliability and observability practices & tooling" and made two-way; DevOps has no end of this row and uses the "pipeline tooling, CI checks" row. Condition: DevOps capacity planning can still reach the practices through the SRE row and the "pipeline tooling, CI checks" row, and that route is stated (`pt-product-development`).

**Other agents:**
- `pt-product-development`: A or B; prefers A unless the route in the condition is stated.

**Proposed pick:** B (`tech-delivery-practices-tooling`), with the route for DevOps capacity planning stated.

---

## tech-079

**Question:** PE 5: the reply to the origin team when `innovation-generalization` reports the outcome and credit back to Local innovation.

**Owning agent:** `tech-experimentation-innovation`. **Its preference:** B; A also.

**Options:** either way there is one sender of the reply and of the credit back to Local innovation, and a context-map row from Technical generalization & validation to Local innovation is drawn. Same split as pt-075; the two should be decided together.
- **A** (`pt-product-evolution`): sent by one new candidate capability `tech:capability/innovation-outcome-reporting` ("Innovation outcome reporting") in Experimentation & Innovation, used at stage 5 of `tech:journey/innovation-generalization-and-validation` and at the "Recording of findings and reply to the origin team" stage of `tech:journey/innovation-intake-and-experiment`, with the row to Local innovation.
- **B** (`tech-experimentation-innovation`): sent by `tech:capability/product-team-innovation-intake`, used at stage 5 of the same journey, which answers contract open question 2 of `innovation-generalization`.

**Other agents:**
- `pt-product-evolution`: A (its own) and B.

**Proposed pick:** B (`tech-experimentation-innovation`), with one sender and the row from Technical generalization & validation to Local innovation drawn.

---

## tech-081

**Question:** Two-sided hand-offs: the Technical service-agreements row (SO 10) with no cross-domain contract (the `parallel_with` edge between `pt:capability/contract-signature-routing` and `bss:capability/signature-routing` is pt-016's work and is not decided here).

**Owning agent:** `tech-experimentation-innovation`. **Its preference:** B; A also.

**Options:** same split as mgmt-076; the choice here and there should match.
- **A** (`mgmt-shared-operations`): the Technical party is the providing subdomain of each service. Condition: the contract still names `technical-service-offering` as the source of the service description (`tech-experimentation-innovation`).
- **B** (`tech-experimentation-innovation`): the party is Packaging & dissemination (`tech:subdomain/packaging-dissemination`). Condition: the agreement still names the providing subdomain for each service (`mgmt-shared-operations`).

**Other agents:**
- `mgmt-shared-operations`: A preferred; B acceptable as a single contact point.

**Proposed pick:** B (`tech-experimentation-innovation`), with the agreement naming the providing subdomain for each service. Note: this differs from the owner pick of mgmt-076 (A); the two items split the same way and the Board may want to decide them together.

---

## pt-057

**Question:** Whether supply of contract evidence for a chargeback is its own capability or an operation of Customer contract register (written as an operation `hand-over-chargeback-evidence`).

**Owning agent:** `pt-go-to-market`. **Its preference:** B (its own); A also.

**Options:**
- **A** (`mgmt-finance-investor-relations`): chargeback evidence supply is its own capability, `pt:capability/chargeback-evidence-supply`, `part_of` `pt:subdomain/sales-customer-contracts`, drawing on `pt:capability/customer-contract-register` and used at stage 2 of the card chargeback journey, with `hand-over-chargeback-evidence` as its operation. Conditions: mode, provider and owner are proposed later by `pt-go-to-market`, and the contract register stays the source of the evidence.
- **B** (`pt-go-to-market`): it stays the operation `hand-over-chargeback-evidence` of `pt:capability/customer-contract-register`, with no new capability, and `mgmt:journey/card-chargeback` stage 2 keeps its uses of that capability. Condition: stage 2 still names the hand-over to Revenue collection & billing (`mgmt-finance-investor-relations`).

**Other agents:**
- `mgmt-finance-investor-relations`: A (its own); B also.

**Proposed pick:** B (`pt-go-to-market`), with `mgmt:journey/card-chargeback` stage 2 still naming the hand-over to Revenue collection & billing.

---

## pt-075

**Question:** Last stage of `pt:journey/local-innovation-sharing` (agreed part), and the capability on the Technical journey's report-back stage.

**Owning agent:** `pt-product-evolution`. **Its preference:** B; A causes it no objection.

**Options:** the agreed part stands (`pt-product-evolution`, `tech-experimentation-innovation`): in `pt:journey/local-innovation-sharing` remove stage 6 "Generalization and packaging" and stage 7 "Report of adoption back to the originating team", so the journey ends at the hand-over to the Technical Team with its outcome reworded. On stage 5 "Report to the origin team" of `tech:journey/innovation-generalization-and-validation`, either way one sender of credit back to Local innovation (`pt-product-evolution`):
- **A** (`tech-experimentation-innovation`): it uses `tech:capability/product-team-innovation-intake`, widened to send the origin team the outcome and credit.
- **B** (`pt-product-evolution`): it uses the new capability `tech:capability/innovation-outcome-reporting` (see tech-079), and the adoption report stays with `tech:capability/innovation-adoption-register`. Condition: `innovation-outcome-reporting` is the only sender and `product-team-innovation-intake` stays the receiver, so there is no second reply path (`tech-experimentation-innovation`).

**Other agents:**
- `tech-experimentation-innovation`: A or B; prefers A.

**Proposed pick:** B (`pt-product-evolution`), with `innovation-outcome-reporting` the only sender. Decide together with tech-079. Note: the letters are swapped between the two items (pt-075 B is `innovation-outcome-reporting`; tech-079 A is `innovation-outcome-reporting`), so the two owners' proposed picks point to different capabilities (pt-075 pick: `innovation-outcome-reporting`; tech-079 pick: `product-team-innovation-intake`). The Board must decide them together.

---

## pt-076

**Question:** Whether the harvested ontology goes to `tech:capability/semantic-model-registration` by a `uses` stage in the retirement journey or by a typed edge.

**Owning agent:** `pt-product-evolution`. **Its preference:** A (its own proposal); B acceptable ("Knowledge Engineering's preference may decide").

**Options:**
- **A** (`pt-product-evolution`): a typed edge `pt:capability/innovation-sharing` triggers `tech:capability/semantic-model-registration`, in `pt:journey/product-retirement` at its harvest stage, with no new stage. Condition: the edge is read as an offer and not an obligation, since `triggers` reads as "starting this starts the target" (`tech-knowledge-engineering`).
- **B** (`tech-knowledge-engineering`): a uses stage, `pt:journey/product-retirement` uses `tech:capability/semantic-model-registration` at stage 6 ("Harvest of reusable knowledge and innovations"), with no new typed edge between capabilities.

**Other agents:**
- `tech-knowledge-engineering`: B (its own) only stated; could live with A only if the edge is an offer.

**Proposed pick:** A (`pt-product-evolution`), with the edge read as an offer and not an obligation. Note: `pt-product-evolution` also accepts B and defers to Knowledge Engineering, which prefers B.
