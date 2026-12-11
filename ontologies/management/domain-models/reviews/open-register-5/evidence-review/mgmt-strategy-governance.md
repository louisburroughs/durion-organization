---
id: mgmt:review/open-register-5-evidence-review-mgmt-strategy-governance
status: draft
owner: mgmt:subdomain/governance
---

# Evidence review: Strategy & Governance (11 December 2026)

One flag was narrowed and three were kept; there was no conflict and nothing was cleared. The fifth evidence pass added no note on conflicts of interest or on risk appetite, and `EVIDENCE-PASS.md` section 6 lists P-06 and P-27 among the flags its notes cannot support.

| File | Flag (P-id) | Result | Note cited / reason |
|---|---|---|---|
| `ontologies/management/knowledge-catalog/capabilities/corporate-bonus-rule-setting.md` | Seven corporate bonus rules (P-58, open register 3) | Narrow | Rule 4 (paid through Payroll with withholding): `mgmt:rag/research-note-bonus-pay-overtime-and-withholding`, findings 8 to 11 (US federal). Rule 6 (no recovery except as decided): `mgmt:rag/research-note-recovering-wages-and-bonuses-already-paid`, finding 1 [R]: recovering pay may not take pay below the federal minimum wage or the overtime due. This fits P-47, which bars recovery until state law is known. Still flagged: rules 1 to 3, 5 and 7 are Durion's own design choices and no note sources them; the recovery note lists P-58's pro rata pay among its rows, but none of its findings covers rule 3; state and Canadian provincial law are not researched (E-03). Both notes were added to the entry's `sources`. |
| `ontologies/management/knowledge-catalog/capabilities/risk-appetite-setting.md` | Level words averse, cautious, open (P-06, fifth open register; form from P-22) | Keep | No note in the research library covers risk-appetite scales. Section 6 lists P-06 among the flags its notes cannot support. A one-line note was added beside the flag. |
| `ontologies/management/knowledge-catalog/capabilities/conflict-of-interest-rule-setting.md` | A member's own TMLU is a stake (P-27, open register 3) | Keep | No note in the research library covers conflicts of interest, either Delaware law (for example the Delaware General Corporation Law on interested directors) or Canadian law. Section 6 lists P-27 among the flags its notes cannot support. A one-line note was added beside the flag. |
| `ontologies/management/knowledge-catalog/policies/code-of-conduct-and-conflict-of-interest-rule-set-in-governance.md` | Item 10, a member's own TMLU is a stake (P-27) | Keep | Same reason as the row above. A one-line note was added to the open question. |

**Counts:** clear 0, narrow 1, keep 3, conflict 0.

## Notes

- The P-58 flag in the decisions files names `pt-finance` as its owner. Only this capability's copy was changed; the decisions files were not edited.
- What would clear the kept flags: a research note on conflicts of interest under Delaware law (`delcode.delaware.gov` is allow-listed), with how Canada differs; and a note on risk-appetite scales from a standards body.
- `python3 scripts/validate_catalog.py`: 0 errors.
