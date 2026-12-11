---
id: mgmt:review/open-register-3-round-2/tech-ai-agent-engineering
status: draft
owner: Technical Team (AI & Agent Engineering)
---

# Round 2: tech-ai-agent-engineering

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt3-035 | Can live with | B preferred; can also live with A and C | B makes the test name the published, versioned standard (AI & Agent Engineering 3). I can live with A (no edge) because precondition 4 and `tech.not-ready.permission-mapping-standard-not-approved` already hold the dependency. With A or C, the generator's contract must still record which standard version a release was tested against. Both capabilities are Management ones, as the register's correction says. |
| mgmt3-050 | Can live with | candidate (a): ids never change; one id for a fact however many capabilities emit or consume it | MCP tool generation reads the operations files by event id, so one stable id per fact is what the generator needs. The id-format method rule is `tech-knowledge-engineering`'s, and I have no objection to it. |
| pt3-043 | Can live with | candidate (the per-code answers) | My stake is in pt3-043.13 (answered below) and pt3-043.8 (the pipeline row for regenerating the MCP tool catalog), and both fit AI & Agent Engineering 3 and 4. I stand aside on the other codes, which are Product Ontology and Knowledge Engineering matters. |
| tech3-025 | Can live with | A preferred; can also live with B | Both options agree that `tech:role/standards-proposer` leaves stage 3. B's longer name is accurate too, because the stage tests against the approved permission-mapping standard (AI & Agent Engineering 3). The roles change, so The Board confirms. |
| tech3-035 | Can live with | A or B | Both add Agent action observability, which is enough for agent tooling. Whether Observability pattern adoption also sends findings is for `tech-delivery-practices-tooling` and `bss-data-management-security` to settle. I ask only that any finding use the shape of tech3-039: sent once, with no personal data, under the bss3-061 test. |
| tech3-039 | Can live with | candidate (A), with `bss-data-management-security`'s addition that `bss:operation/vulnerability-tracking/record-advisory` consumes the event | The event id and the contract id are this agent's Proposal. Business Support has agreed and named the operation that consumes the event, so both sides of the referral are covered and the tool check has a pair to match. |
| tech3-042 | Can live with | candidate (A): narrow the code to stale permission entries | Q-006 settles stale documentation only. A stale permission entry can grant more than intended (AI & Agent Engineering 3), so that case stays visible. `tech-delivery-practices-tooling` is informed of the pipeline step. |
| pt3-043.13 | Can live with | candidate: replace with a rule in `agent-tool-exposure`, then retire | It fits AI & Agent Engineering 3 and my tech3-062 Proposal: a tool with `approval: true` cannot take effect without the approver's confirmation, and personal data is carried into the tool's description. Business Support's security and privacy policies bind the rule as they stand. |
| Conflict A2 (mgmt3-035, tech3-031) | Can live with | either side; `standards-publication-and-versioning` preferred | This is the same point as mgmt3-035. It changes only one optional typed edge, so I will not block. I can live with "no edge" as long as the generator still records the standard version it was tested against. The register's "(Technical)" label should be corrected either way. |
| Conflict A6 (tech3-061 (option B)) | Can live with | the `bss-data-management-security` side governs; I recommend option A (synthetic data only) | The sandbox data rule is Business Support's privacy policy, which teams accept as it stands (AI & Agent Engineering 12). The policy content itself is a P item for The Board. Business Support's own tech3-054 Proposal assumes no personal data in a sandbox, which matches option A. |

## Cross-team conflicts

None. Two points to watch, neither a contradiction:

- **tech3-035 and tech3-039.** Whatever Reliability & observability practices sends on the Q-085 row should take the same shape as the tech3-039 referral (one event, sent once, no personal data). If it does not, the outcome of `agent-tooling-fault-notification` and of the observability capabilities' findings would differ. Park this in the Technical domain map's open questions if it arises.
- **Conflict A6.** If The Board chooses option B for tech3-061, the de-identification rule rests on US state law (states not known) and, in Canada, on PIPEDA and provincial law. Evidence would be needed first. This would change a specification's outcome (the sandbox trials and `agent-tooling-fault-notification`).
