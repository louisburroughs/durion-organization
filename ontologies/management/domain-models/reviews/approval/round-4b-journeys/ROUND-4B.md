# Approval round 4b: journeys (ledger)

Method: [`BRIEF.md`](BRIEF.md) (The Board, 15 December 2026). A journey's approval covers its name, description, home domain, stage order, and the capabilities and roles each stage names; stage gaps stay open.

## Step 1a: owners' review

Each domain agent reviewed the journeys of its home domain (`findings/<agent>.md`): 545 journeys, 2,870 stages. **339 findings on 200 journeys**: 130 gaps already settled by a recorded decision (kind 6), 82 missing roles (3), 60 wrong or missing capabilities (2), 55 contradictions of a recorded decision (4), 12 wording (5), 7 stage order (1).

## The Board: stage roles

A graph-wide check found 506 capability uses on 445 stages whose accountable role is not on the stage; the owners had caught 82. **The Board (15 December 2026): every stage lists the accountable role of each capability it uses**, applied to all of them in this round ([`RULE-ROLES.md`](RULE-ROLES.md)); teams may object to any in the consent round.

## Step 1b: team consent

All 29 domain agents and the 4 support agents answered (round 1), and the open points went to a second round. **No objection is left.**

- **External programme adoption, stage 4** (`bss:journey/external-programme-adoption`): People Enablement objected to adding its training-provider review to a marketing programme (accepted Business Support domain map, line 62). Marketing & Analytics Enablement withdrew its row on that evidence. The stage keeps its gap, reworded: "No capability reviews outside marketing or analytics training providers. Options: a new capability in Marketing methods & training, or widening line 62. Either is a scope change for The Board."
- **Profit-share bonus payout, stage 2** (`mgmt:journey/profit-share-bonus-payout`): Team Management and Strategy & Governance objected to removing the board member and the gap. Human Resources withdrew on the evidence of the accepted Management domain map, line 84 ("with the board's approval"). The board member and the gap stay: the domain map requires approval by the board of directors of the Management Team's own allocation, while Human Resources 13 and K-06 read as no outside approval. **For The Board.**
- **Team vendor review and renewal, stages 3 and 4** (`pt:journey/team-vendor-review-and-renewal`): Product Team Finance proposed a branch at stage 3 under R-37, K-14 and pt4-054. Branch *unchanged terms, within budget and within the limit*: the Team purchasing coordinator renews alone (team vendor management; stage 4 outside-service contracting only). Branch *renegotiate or exit*: consensus, the decision record, negotiation support and signature routing as now. Product Team Management and Procurement Advisory consented.
- **The record of which products use which AI model** (`tech:journey/model-integration-provision` stage 6, `tech:journey/model-change-notice` stage 2): Coaching & Advice 19 and Finance other 18. Coaching & Advice and Product Team Finance give the same reading: the recommendation and adoption register holds the integrations the Technical Team releases and the teams that adopt them; each Product Team records any other model it depends on with its shipped components. The stages stay as they are and both gaps stay open, reworded to that reading. **For The Board to confirm the reading.**
- **Amendment:** on `bss:journey/tmlu-commitment-dispute` stage 6 and `bss:journey/quarterly-tmlu-review` stage 5, the Business Support and Technical consensus capabilities are added beside the Product Team's (Coaching & Advice 12 applies to every team); the consensus runs in the member's own team and never sets a TMLU (K-03 to K-05).
- **Wording:** `tech:journey/openapi-generation-onboarding` names "MCP tool catalog generation", the accepted capability label.
- **Knock-ons agreed:** roles the rule adds lapse where a finding removes their capability or stage (above-limit contract signature stage 1 takes the owner of contract-template maintenance; sanctions screening stage 2 loses the billing role; price-and-plan change stage 4 loses the governance rules steward if delegated-limit setting goes; product retirement stage 9; advancement and transfer reporting stage 4); the person-access-lifecycle roles move with the hand-over to stage 5; where a finding adds a capability, its accountable role is added too.
- **New kind 6:** Product Evolution, on new evidence (pt4-078, C-04), removes the gap on `pt:journey/product-results-and-portfolio-exchange` stage 5.
- **Support agents:** the librarian found no outside legal rule without a source; the reviewer found every id in the graphs; the steward checked 41 settled-gap findings with no failure (one citation corrected to pt4-078). The cartographer found 12 hand-overs that the changed stages add with no context-map row; each needs a coupling pattern from the owning agents ([`HANDOVERS.md`](HANDOVERS.md)).

## Step 2: Governance

All six Management agents agree, for Governance, that the outcome breaks no recorded decision and goes to The Board as accepted, with the gaps open and the two points "For The Board" asked. All six hold the 12 hand-overs as an open list for the owning agents to give coupling patterns (they are leads matched on text; none changes a stage, an owner or an outcome).

## Step 3: The Board

The Board, 15 December 2026:
- **Confirm all**: the 545 journeys are accepted as Step 1b leaves them.
- **Profit-share bonus payout, stage 2: leave open.** The board member and the gap stay; whether the board of directors approves the Management Team's own allocation (domain map line 84) or only the profit rules (Human Resources 13, K-06) is settled in a later round.
- **The AI-model record: reading confirmed.** The recommendation and adoption register holds the integrations the Technical Team releases and the teams that adopt them; each Product Team records any other model it depends on with the components it ships. The two gaps are reworded to say so.
- **Hand-overs: settle now.** The owning agents give the rows for the 12 hand-overs in this round.

## Step 4: apply

- **Journeys:** all 545 are `status: accepted`, with the Management domain map row "Are the journeys approved?" as `props.decision`.
- **Findings:** the agreed findings were applied to 362 journeys: 145 capability uses added and 67 removed (counting stage moves), 118 gaps removed and 19 reworded (557 gaps before, 439 after), stage names, descriptions and labels corrected, and seven journeys' stages reordered (method application help, vendor selection advice, product billing set-up, catalog-first behaviour change, agent action trail tooling release, generator language validation, new team self-management start). *Advancement and transfer reporting* lost its stage 4. The two withdrawn rows (external programme adoption stage 4, profit-share bonus payout stage 2) were not applied.
- **Stage roles:** the rule was applied to the graph as the findings left it: 445 roles on 387 stages. Roles in [`RULE-ROLES.md`](RULE-ROLES.md) lapsed where a finding removed their capability or stage, or a finding had already added them; roles were added where a finding added a capability or moved one to another stage. The abstract journey *Hiring a team member* (`mgmt:journey/common-member-hiring`) is left as it was, as in RULE-ROLES.
- **Branch:** `pt:journey/team-vendor-review-and-renewal` has the branch `renew-unchanged` (stages 3 and 4, omitting the consensus, the decision record, negotiation support and signature routing).
- **Hand-overs:** the rows in [`HANDOVER-ROWS.md`](HANDOVER-ROWS.md), with its consent outcome, are in the four teams' context maps, and the generated diagrams were redrawn.
- **Not applied, for later work:** the description of *Delegated limits publication* ("purchases only"); the round-3 description of *Above-limit contract signature*; Product Team open question 4 is stale; whether stage 2 of *Catalog error correction* uses data-quality management (Product Ontology 13); no role node names who updates the maps and graphs (a Management role question); the Product Team's "Between domains" table lacks Management to Go-to-Market, Finance and Product Ontology patterns (LEFT-OPEN-4); and on *Lead to signed contract* stage 4, whether P-41's team consensus is better shown as a branch.
