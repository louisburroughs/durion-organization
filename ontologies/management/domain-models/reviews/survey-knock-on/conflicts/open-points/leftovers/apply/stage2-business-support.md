---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/apply/stage2-business-support
status: draft
owner: knowledge-steward (Business Support)
---

# Stage 2, Business Support: leftovers (L1 to L5) applied

Notes files read: `bss-legal.md` (L5) and `bss-procurement-advisory.md` (L4). The other nine are other teams' notes and carry no Business Support graph, error-code, domain-map or file row. No generator was run and nothing was committed. No Decisions from review row was changed.

| Notes file | Conflict | Section | Row (short) | Applied / already done / not applied: reason |
| --- | --- | --- | --- | --- |
| bss-legal | L5 | Changed | No Legal file edited | Already done: the entry, contract (guarantee 9) and specification of outside counsel engagement say that counsel for a financing is not instructed here; the error code `bss.declined.financing-counsel-instructed-from-finance-investor-relations` is already defined in `ontologies/business-support/knowledge-catalog/contracts/errors.md` and used in `contracts/outside-counsel-engagement.md`. |
| bss-legal | L5 | Graph changes needed | Management journey `mgmt:journey/capital-raise` stage 5: roles and gap | Not applied: the graph is the Management Team's (Management steward). The Business Support graph row says none. |
| bss-legal | L5 | Graph changes needed | Business Support | Nothing to apply (no node or edge added or removed). |
| bss-legal | L5 | Error codes needed | None | Nothing to apply. |
| bss-legal | L5 | Context-map links implied | None for Business Support; Legal's row to Finance & Investor Relations already exists | Nothing to apply here; the new two-way links are in the Management map (cartographer). |
| bss-legal | L5 | Domain map | None | Nothing to apply. The open question on whether Contract support drafts financing documents is not closed by L5 and stays open (`bss.undecided.transaction-contract-support-scope`). The domain map states "no open questions left from review", so there is no open question to close. |
| bss-legal | L5 | Other domains' files | Rows for `mgmt-finance-investor-relations` and `mgmt-shared-operations` | Not mine: Management folder. |
| bss-legal | L5 | Open points | Contract support and financing documents; widening `legal-constraint-explanation`; instructing role for Capital planning and Existing investor relations; widening `outside-counsel-instruction`; state securities rules and signatory | Not applied: stay open, as OUTCOME L5 says; no exact change named. |
| bss-procurement-advisory | L4 | Changed | Guarantee 6 of `contracts/vendor-dependency-advice.md` and the exception in `capabilities/vendor-dependency-advice.md` | Already done: both files carry the pointer to `tech:catalog/contract/shared-vendor-selection` and the OUTCOME.md (L4) source line (checked by search). |
| bss-procurement-advisory | L4 | Graph changes needed | None | Nothing to apply. |
| bss-procurement-advisory | L4 | Error codes needed | None | Nothing to apply. |
| bss-procurement-advisory | L4 | Context-map links implied | Strike "or a different vendor Procurement wants" in the Management and Technical maps | Not mine: the cartographer applies it. Neither is a Business Support row. |
| bss-procurement-advisory | L4 | Domain map | None; the Business Support domain map already records L4 for this team | Nothing to apply. |
| bss-procurement-advisory | L4 | Other domains' files | `shared-vendor-selection` contract and specification (Technical); the Management supplier-risk contract and hand-over | Not mine: other teams' folders. |
| bss-procurement-advisory | L4 | Open points | Vendor that passes the checks but will not sign on acceptable terms | Not applied: it is parked in the Management domain map, not Business Support's. |

Also checked: the earlier Business Support catalog and tool files still contain `bss:role/contract-counsel` only as the asker of competency questions, which the decision does not touch, and none says "a different vendor Procurement wants".

## Check errors left in Business Support files

None. `python3 scripts/validate_graphs.py` reports 0 errors and 0 warnings. `validate_catalog.py` and `validate_tools.py` report no error in a Business Support file; their errors are in Technical Team files (undefined `tech.not-ready.*` codes in the admission and shared-vendor contracts, and permissions for `placed-person-admission` missing from the assembled files, which the generator pass will handle). Business Support has only warnings that existed before (TODO descriptions in the assembled access capabilities and permissions, events no tool design consumes).

## Left for others

- `tools/operations/outside-counsel-engagement.yaml` (add "or counsel for a financing" to `when_not_to_use`, list the new code) is not a Stage 2 section and needs the generators; it is left for the generator pass, as noted in the earlier Stage 2.
- Competency question `bss-vendor-exit-02` was not updated (not a Stage 2 target).
