---
id: bss:review/runtime-policies-outcome
status: draft
owner: bss-data-management-security
date: 2026-12-14
---

# Three runtime policies: The Board's answers

The Board answered every choice on 14 December 2026. The draft is [DRAFT.md](DRAFT.md); the seven agents' checks are in [check/](check/). No agent objected to the core of the draft. Where a check asked for a fix that no one opposed, it is listed under "Fixes from the checks" and carried into the policies with the Board's answers.

## The Board's answers

| Choice | Answer |
| --- | --- |
| **A1** Operation and permission nodes in a runtime view | **Yes.** They name a permission, never a person, a role holder or a grant. |
| **A2** Who grants an exception to the access policy | **Security policy & risk**, for a limited time, with a recorded risk assessment. Each granted exception is reported to Enterprise risk on the existing security-risk link. |
| **B1** What may go to a provider with an approved data-handling entry | **Catalog content and minimised customer data; personal data only when masked.** |
| **B2** Catalog content and intellectual property | **Product portfolio management sets the IP terms once per provider**, inside that provider's data-handling approval. It is asked again only when a provider's terms fall short or the catalog's IP owner is undecided. There is no approval per product. |
| **B3** Zero data retention | **Required** for personal or customer data, and only once it is in the contract. |
| **C1** How long AI agent decision logs are kept | **13 months.** The team that runs the runtime deletes by age, pauses deletion for a legal hold and records each disposal. |
| **C2** How long allowed request text is kept | **30 days.** |
| **C3** Security-incident logs | **Their own period**, set by Records management & retention, **never less than 2 years** (Canada requires breach records to be kept 2 years). |
| Who holds a hosted AI model provider's contract | **Procurement holds the shared contract** for a provider several teams use; **a Product Team's own provider stays under the team's contract** until it joins Procurement's shared list. A refused data-handling entry counts as a failed check and returns the vendor to the Technical Team. |
| Personal data in a production agent's action trail | **Record ids only:** never names, contacts or request text. The trail stays under the access policy, the retention periods and de-identification before review. The action-trail specification is reworded to match. |
| Unattended operations (no person behind them) | **A named person normally:** an unattended operation acts for a named accountable person and uses that person's grants. **Noted exceptions** for automated system processes, such as scheduled jobs (cron) or system services (systemd): each one is listed as an exception under A2, with the grants it needs. |
| Where a product's AI model dependency is recorded | **The product's shipped-component record** (Technical decision Architecture & Standards 9), which names the provider's data-handling entry; the policy points there. Business Support's older wording (Coaching & Advice 19) is brought into line. |

## Fixes from the checks (no objection)

1. **Legal drafts** a provider's data terms (a recorded decision); the draft's "reads the terms" is corrected. (Legal, Procurement Advisory)
2. **Contract terms for a provider (policy 2, rule 4a):** the data processing agreement must give the terms California's privacy rules require of a service provider (Cal. Code Regs. tit. 11, §7051, read by Legal), not only "no selling or sharing". US first; other states and Canada are added when the states involved are known (E-02, E-03). (Legal)
3. **IP terms** become condition 4(g) of an entry, set by Product portfolio management (B2). (Strategy & Governance)
4. **TypeSafe reading:** zero data retention is "unknown" until it is in a contract; the reading notes the California arbitration clause, the ban on training competing models on the output, the EU and UK transfer terms, and that TypeSafe's consent is not required to be written. TypeSafe is not approved. (Legal, AI & Agent Engineering)
5. **Who keeps and disposes of logs** in a Product Team sits in **SRE**, not DevOps (catalog: production AI agent oversight). (Product Development)

## What changes, and where

- Business Support catalog: three new policies (access at run time, hosted AI providers, AI agent log retention); the access, retention, security and privacy policies that point to them.
- Product Team: the production AI agent oversight specification (action trail holds record ids only).
- Tool designs: the agent observability design gains delete-by-age, a pause for a legal hold and a disposal record.
- Business Support's decision Coaching & Advice 19 is read with the Technical decision on where model dependencies are recorded.
- Guide 5's pointer to "Business Support's policy" now names the three policies.

## Still open

- The US states and Canadian provinces involved (E-02, E-03, parked), and so Durion's own breach-notification deadlines, which decide whether a provider's incident notice is short enough.
- TypeSafe's sub-processor list (`trust.typesafe.ai`, not on the allow-list) and whether it would sign zero data retention.
- If an exception touches an approved standard, whether Standards also takes part (Risk & Compliance; parked).
- Context-map rows: the retention schedule to SRE and to the Technical Team, and provider approvals (parked by Product Development, Delivery Practices & Tooling and Strategy & Governance).
