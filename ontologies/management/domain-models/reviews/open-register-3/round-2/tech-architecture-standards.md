---
id: mgmt:review/open-register-3-round-2/tech-architecture-standards
status: draft
owner: Technical Team
---

# Round 2: tech-architecture-standards

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt3-035 | Can live with | A, B or C (B preferred) | I prefer B because the generator test should name the published version of the standard it ran against. A also works: precondition 4 of `mcp-tool-catalog-generation` and `tech.not-ready.permission-mapping-standard-not-approved` already state the dependency (Q-119 option B), so I will not block on an optional edge. Both candidates are Management capabilities, as the collation says. |
| mgmt3-063 | Not a team question (agree with the kind) | Standards decision: Management Team consensus with the CTO's agreement, after Business Support's security check and Compliance's check | I agree it is neither P, R, W nor E, and it is not a Technical design choice (Management domain map open question 9, decided 9 December 2026; `mgmt2-053`). As the proposer, I still ask that the three be put as drafted, as three separate proposals through `tech:capability/standards-proposal-drafting`, with the `props` conventions kept out of (3). |
| pt3-043 | Can live with | candidate (per-code answers) | I have a stake only in pt3-043.11 (answered below). I stand aside on the other codes, which belong to `pt-product-ontology`, `tech-knowledge-engineering`, `tech-delivery-practices-tooling` and `bss-data-management-security`. None of them contradicts an approved standard or this domain's practice. |
| pt3-045 | Can live with | candidate (per-code answers) | My stake is in open question 6 (templates half). The wording is right: the ADR practice reaches Product engineering on the "technical standards" and "reference architectures" rows (Product Team `context-map.md` lines 372 and 373), not on the templates row. I stand aside on the other open questions. |
| tech3-025 | Can live with | B preferred; can also live with A | Both sides agree that `tech:role/standards-proposer` leaves stage 3. B names what the test runs against (AI & Agent Engineering 3; C-30), but the stage's capabilities already say so, so the name alone is not worth blocking over. Either name keeps "security policy", as `bss-data-management-security` asked (Q-119). |
| tech3-026 | Can live with | candidate | This is my round-1 answer. Q-123 put the one intake in `standards-proposal-drafting`, and both stage-1 gaps describe that missing intake. |
| tech3-032 | Can live with | candidate | This is my round-1 answer. It widens the three existing standards rows (Product Team, Business Support, Management) so they carry requests into the one intake (Q-123). Both sides of each row must be updated, and `context-map-cartographer` draws them. |
| tech3-043 | Can live with | candidate (B, narrow) | The narrowed meaning keeps "the replacement vendor is to come from Component sourcing" as open until a row carries it, which is accurate for my side. The evidence correction (the two-way row with Shared services management) matches the context map. |
| tech3-046 | Can live with | candidate; kind stays T | A returned proposal goes back through the same route, through `standards-proposal-drafting`, and must answer each of Standards' recorded reasons. That fits Architecture & Standards practice and adds no gate on teams. I agree it is T, not P: it sets a route, not a figure, period or binding rule. |
| tech3-047 | Can live with | candidate; kind stays T | This is my round-1 answer. It decides when this domain shows its own advice. Showing a proposal binds nobody (guarantee 3 of `standards-publication-and-guidance`), so it is T. If The Board reads it as P, the same wording stands as a **Proposal**. |
| tech3-048 | Can live with | candidate (A, keep the mode) | This is my round-1 answer. Recording a request can mean declining it (`tech.declined.innovation-not-a-proven-pattern`), so a person should confirm that before it takes effect. |
| pt3-043.11 | Can live with | candidate (keep the code until Standards approves a convention) | Only an approved standard binds (Technical domain map), so the code should stay until then. The three-part **Proposal** (major.minor.patch, with a major step for a change of meaning) is a sound basis. The convention's content belongs to `tech-knowledge-engineering` (Shared semantic model registry), and I would carry it to Standards through `standards-proposal-drafting`. |
| Conflict A2 (mgmt3-035, tech3-031) | Can live with | either side: no edge (`mgmt-shared-operations`) or `requires` `mgmt:capability/standards-publication-and-versioning` | I accept the correction. `mgmt-shared-operations`' own answer is "(c) no edge"; my round-1 note that it preferred `technical-standards-approval` came from its apply-2 notes. I agree the register's "Technical" label for `standards-publication-and-versioning` is wrong and the kind is unchanged. The conflict changes one optional typed edge and no stage, owner or outcome, so it need not go to The Board. |

## Cross-team conflicts

None new. A2 is settled from this side, since I can live with either side.
