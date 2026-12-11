---
id: mgmt:review/open-register-4-round-2/tech-knowledge-engineering
status: draft
owner: Technical Team
---

# Round 2: tech-knowledge-engineering

This file answers only the T items and conflicts in `ROUND-2.md` that name this agent. tech4-078 and tech4-082 are P rows and go to The Board, so they are not answered here. Nothing below is a decision.

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt4-057 | Can live with | (b), drawn either way | A single team-level row follows bss-064. I can live with the generator drawing it to the Management Team node, or with listing it as "team-level, not drawn". If the generator changes, the change should cover every team-level row, so that pt4-067 (Product Team line 361) is handled the same way. |
| mgmt4-059 | Can live with | Agree it is not a team question | It is a Standards decision, taken by Management Team consensus with `durion-cto`'s agreement, after the security check and Compliance's check (mgmt3-063; Management domain map open question 9). This is my round-1 answer. I accept the security conditions from `bss-data-management-security`: no personal data in error text, graph nodes or `props`. They fit the error scheme and the graph types as drafted. |
| mgmt4-060 | Can live with | (a) It counts (already settled) | C-13 A was recorded on 10 December 2026, and `validate_graphs.py` already does this. Only the wording of Management open question 14 is left, for `mgmt-strategy-governance`. |
| bss4-044 | Can live with | A | One `events` entry per contract, each with the same event id and its own contract and counterpart, fits the tool-design format. `validate_tools.py` checks each entry's contract and does not reject a repeated event id. It also matches mgmt3-050: the operations files say who emits an event. |
| tech4-053 | Can live with | B preferred; A also acceptable | `contract-compatibility-checking` compares versions of a product's API contract, so the repository rule fits better in the template comment (tech4-054) and in `validate_tools.py`. I can also live with A, as long as the template comment from tech4-054 stays. The deciding agent is `tech-delivery-practices-tooling`. |
| tech4-054 | Can live with | (a) as worded | This is my round-1 answer. The comment states only what mgmt3-050 decided, and the template stays a Technical Team proposal. |
| tech4-063 | Can live with | (a) as worded | This is my round-1 answer. It reuses the adopter fan-out that `shared-model-fault-notification` already has. Comments that come back are advice and nothing waits on them (pt3-043.9). It needs agreement from `pt-product-ontology` on the `consumes` entry. |
| tech4-064 | Can live with | (b); (a) also acceptable | This is my round-1 answer. Keeping the rule in one place avoids two texts for one rule while evidence row tech4-090 is open. If `bss-data-management-security`, which decides here, wants the pointer written into the privacy policy, I can live with (a), provided it does not restate P-69. |
| tech4-065 | Can live with | Split the cases, as worded | This is my round-1 answer. Stewardship is a role, so it gets a role id. A verification records that a person checked the entry, and guide 8 needs a `human:` actor for the *human-reviewed* level of trust. Guide 8 is not edited until Standards (`mgmt-shared-operations`) approves the tech4-027 submission. |
| pt4-064 | Can live with | Label A or B | Both labels say the same thing: the team checks the prefix and records it, and the registry approves nothing (pt3-045 oq 6). I am content with `pt-product-ontology`'s label A. The Technical operation to receive and list a prefix entry is follow-up work. |
| C3 | Can live with | Disposition: to the steward with evidence row tech4-090 and P row bss4-075 | The sandbox question belongs to `bss-data-management-security` and `tech-experimentation-innovation` (policy content: P, so not a team question). On my side, P-69 limits only ontology tooling that reads a product's artifacts. There is no conflict as long as a sandbox copy is never used to get round P-69 when drafting a product's ontology. |
| C42 | Can live with | To the steward with tech4-090, not parked | This is my round-1 disposition. If the evidence shows masking before hand-over is required, precondition 3, guarantee 8 and the two P-69 scenarios of `reverse-engineer-existing-product` change. |
| C43 | Can live with | Park for the `mgmt-strategy-governance` wording sweep | It changes wording only: no journey stage, owner or specification outcome. |

## Cross-team conflicts

None beyond C3, C42 and C43 above.
