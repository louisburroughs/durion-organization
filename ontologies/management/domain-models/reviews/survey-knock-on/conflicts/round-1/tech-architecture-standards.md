---
id: mgmt:domain-model/review/survey-knock-on/conflicts/round-1/tech-architecture-standards
status: draft
owner: tech-architecture-standards (round 1, a proposal; only The Board decides)
---

# Round 1: Architecture & Standards (Technical Team)

## Conflict 14

(a) Position: reconciliation, both hold. Proposal. Each team decides by consensus whether and when it switches to the new vendor (A&S 15). The release that carries the switch is a change bound for production, so the Product engineer role approves it and DevOps deploys it through Release deployment (PD 9). The two approvals are different things: a go decision on switching, and a release approval. `release-deployment` should say that a switch-over release needs the team's recorded consensus to switch, plus the usual Product engineer approval. Needs agreement from `pt-product-development`. Technical files stay as they are: `shared-vendor-selection` already says the gates are outside it.

(b) Reasons: A&S 15 is about the team's own say over its switch-over. It does not name who signs off a release. PD 9 is a general rule for any change bound for production. Neither wording excludes the other.

(c) Sources: Technical decisions-steward-survey A&S 15; Product Team decisions-steward-survey PD 9; `survey-knock-on/tech-architecture-standards.md` (A&S 6, 15 row for `pt-product-development`).

(d) Could live with: PD 9 standing alone, with A&S 15 read as the team's go decision. Could not accept: the Technical Team, Procurement or Standards approving a product's release, since that would make a routine gate.

## Conflict 21

(a) Position: SO 1 stands, and A&S 4 is read to fit it. Proposal for wording: "Standards decides every proposal in its one decision; the AI agent and backup and recovery approvals are review steps before it." The `mgmt:journey/technical-standard-approval` graph stays as it is. Technical files already only submit and decide nothing (`standards-proposal-drafting` guarantee 10).

(b) Reasons: A&S 4 is about the route, through Technical standards to Standards. SO 1 is about how Standards works inside. Standards is the Management Team's subdomain, so it settles its own steps. "One approval capability" means one decision, not one step.

(c) Sources: Management decisions-steward-survey SO 1; Technical decisions-steward-survey A&S 4 (amended); tech-architecture-standards.md graph row 42.

(d) Could live with: any step structure Standards chooses, if one decision is recorded with reasons. Could not accept: a Technical subdomain deciding or approving a standard.

## Conflict 22

(a) Position: reconciliation. Proposal. The Technical Team selects the vendor in the sense of a build-or-buy recommendation (SO 7). Procurement signs and holds the contract and the relationship. The domain-map row at line 121 already says this. The older row, and `shared-vendor-selection`, should say "recommends" or "selects (as a recommendation)". If Procurement wants a different vendor, the matter goes back to the Technical Team. Licence records may merge as SO 7 allows. Needs agreement from `mgmt-shared-operations` and `bss-procurement-advisory`.

(b) Reasons: This keeps technical fit with the Technical Team and contract authority with Procurement.

(c) Sources: Management decisions-steward-survey SO 7; Management domain-map line 121; Technical context-map line 211.

(d) Could live with: the word "recommends" throughout. Could not accept: Procurement choosing a vendor the Technical Team has not evaluated.
