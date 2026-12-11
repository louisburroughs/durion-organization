---
id: mgmt:review/open-register-4-round-2/bss-data-management-security
status: draft
owner: Business Support Team
---

# Round 2: bss-data-management-security

The rows below are the T items and conflicts in `ROUND-2.md` that name this agent. P rows (bss4-072 to bss4-075 and others) are not in this round. Any wording added here is a **Proposal** from Data Management & Security.

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt4-047 | Can live with | (a), as worded | This is this domain's own round-1 answer. Engagement and exit feedback are at least as sensitive as usage counts, so P-15's small-group rule has to cover them too. |
| mgmt4-059 | Can live with (agree it is not a team question) | Standards decision by Management Team consensus with the CTO's agreement | Approving standards is reserved to the Management Team. This domain gives a security and privacy check as input and decides nothing. Its two conditions stand as input: error text and tool messages never carry a person's data, and no graph node or `props` field holds personal data. |
| bss4-052 | Can live with | B (keep both `parallel_with` edges) | Privacy requirements are needed only when a marketing practice touches personal data. `requires` would say they are always needed first, which is not true. |
| bss4-053 | Can live with | A | A read-only query of an archived method changes nothing in records management. How long the archive keeps an item is policy content (C10), so it stays parked for The Board and is not settled here. |
| bss4-054 | Can live with | As worded (this domain emits the event) | The event carries only the partner organisation, the result and the date, with no assessment detail. Wording I need: if the partner is a sole trader, the event names the firm's trading name only, so `personal_data: false` stays true. |
| bss4-055 | Can live with | A | `vendor-security-requirements` is this domain's contract and can be read as it stands. A second contract would split one assessment result across two agreements. |
| bss4-057 | Can live with, with a wording change | As worded, plus: "The line is published only when it covers two or more teams with fewer than 5 members. Otherwise it is merged into the next period's line." (Proposal) | If only one small team exists, a total for "all such teams" points to that team. That breaks the confidentiality the service promises, even though the line names no team. With the added sentence I can live with it. Without it, I object (privacy requirements point 10; P-15's purpose). |
| bss4-063 | Can live with | Option (b), including the Proposal that a pattern shown in a walk with other teams counts as leaving Business Support | P-16 keeps the re-identification check before a pattern leaves Business Support. The stricter reading of the walks protects people more and costs little. Which capability holds the check stays open (contract open question 3). |
| tech4-052 | Can live with | (a) | This domain adds the `consumes` entry on `vulnerability-tracking.yaml`. P-14's test ("when in doubt, it is sent") matches how Security operations & incident response wants findings. |
| tech4-057 | Can live with | Draw the edge, as worded | The edge records what tech3-035 already makes the tool design do. "Once" and "recommended tooling" keep out a run-time monitoring route, which was this domain's condition for tech3-028. |
| tech4-061 | Can live with | As worded | Each finding comes once, from the capability that supplies the tooling. That meets this domain's tech3-035 condition and leaves no gap while the split is open. |
| tech4-064 | Can live with | (b) | For now P-69 stays in `reverse-engineer-existing-product`, and the privacy policy only points to it. This domain's preference for masking before hand-over waits on evidence row tech4-090. If that row shows masking is required, the privacy policy takes the rule as its own. |
| pt4-059 | Can live with | A or B (no preference) | Either way, the holder carries out P-53 and the retention rule (domain map, Records management & retention). Wording I need under either option: the disposal record names the legal-hold check against Records management's holds. `bss:capability/records-disposal` stays the place the rule comes from, not the act of deletion. |
| pt4-060 | Can live with | As worded | Identity & access management covers access by Durion's people. A customer's own user accounts in the product are product function, built under Business Support's security policy. |
| pt4-065 | Can live with | A or B (slight preference for B) | Each period is stated where the material is held and cited, not set, so the retention schedule stays the source. B also covers recordings and masked notes in the restricted research store, which A leaves implicit. |
| C3 | Can live with the disposition | To the steward with evidence row tech4-090 (as C42) | P-69 (ontology drafting) and bss4-075 (a sandbox copy) cover different uses. Whether they conflict depends on that evidence and on The Board's P answer to bss4-075. |
| C4 | Can live with the disposition | Park in the Business Support domain map's open questions if bss4-074 (b) is not chosen | No conflict exists unless teams set different TMLU periods. |
| C19 | Can live with the disposition | Park in the Business Support domain map's open questions | A security risk is reported either way. Only the heading differs, and no journey, owner or outcome changes. |
| C42 | Can live with the disposition | To the steward with evidence row tech4-090 | Same as C3. |
| C44 | Can live with the disposition | Leave open in all three files, for The Board | Which consent-record period governs (P-12 or P-52) is policy content. It is not a team choice. |
| C47 | Can live with the disposition | No conflict now | `tech-architecture-standards`' reading (no customer or personal data; only for the time the work needs) fits option (a) of bss4-075. |

## Cross-team conflicts

None new. bss4-057's added sentence needs agreement from `bss-service-management` (it publishes the line) and `bss-coaching-advice` (it gives the confidential service). It changes the outcome of a specification (`team-usage-reporting`: when the total is published), not a journey's stages or a capability's owner.
