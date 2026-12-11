---
id: mgmt:review/open-register-5-round-2/tech-talent-development
status: draft
owner: Technical Team
---

# Round 2: tech-talent-development

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| bss5-056 | Can live with | Yes, draw it; either form (A or B; see X5) | Both agents agree the row is needed: without it P-28 cannot stop `dispose-raw-feedback`, and `record-feedback-legal-hold` already names `bss:subdomain/records-management-retention` as its source. The form is settled under X5. |
| tech5-041 | Can live with | A | Team Management keeps the decline record in `tech:capability/placed-person-admission`; `tech-team-management` and I gave the same answer in round 1. The decline happens before the person is a member, so Talent Development has no record to keep. |
| tech5-042 | Can live with | B (A also acceptable) | The design sits in `tech-team-management`'s file, so its version should win where the two differ. B's part (2) sends the end-of-employment date only to teams that declined the person, which spreads less personal data than my row from Employment & separation; the event id stays `mgmt-human-resources`'s to name. |
| tech5-043 | Can live with | A, the event part only | My round-1 answer: the decline notice crosses a team boundary, so it needs its own `events` entry (bss4-044), and a separate "send notice" operation could carry more than "the member has declined" (tech4-071). I would change my mind only if `pt-management` says its Membership & hiring cannot consume the event on the existing hand-over contract. |
| tech5-045 | Can live with | A | My round-1 answer: K-26 lets a Technical member move into the Management Team through its own hiring, and the hand-over output already names the Management membership steward (R-03), but no row or contract carries it. It matches the Product Team row (tech4-070) and C50 for Business Support (tech5-027). The Management side's consumer and selection rule remain for `mgmt-team-management` to confirm. |
| tech5-049 | Can live with | A | The two domains depend on each other both ways: admission and first-TMLU inputs come in; readiness findings go out, and advancement is decided by the team's consensus. That is the round-3 wording, and it matches the Talent pathway steward's existing part in Membership & hiring. |
| X5 | Can live with | A (Business Support's preferred form); B also acceptable | The existing row (Business Support context map line 313: "Notice to suspend disposal and the hold check at disposal ... one list of holders per team") already carries what Mentoring & skill growth needs. One condition: the Mentoring & skill growth entry is marked as personal data where the notice names a member, and the matching Technical context-map row names `record-feedback-legal-hold` as the consumer. |

## Cross-team conflicts

None.
