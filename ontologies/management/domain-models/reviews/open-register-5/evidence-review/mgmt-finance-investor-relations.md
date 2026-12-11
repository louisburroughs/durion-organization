---
id: mgmt:review/open-register-5-evidence-review-mgmt-finance-investor-relations
status: draft
owner: mgmt:subdomain/governance
---

# Evidence review: Finance & Investor Relations (11 December 2026)

Only the unclaimed-property part of P-38 gained a source. The figures The Board set (P-33 to P-38) still have none, so those flags stay. No note contradicts a figure The Board set.

The one new note that applies is `mgmt:rag/research-note-unclaimed-property-which-state-may-claim` (US federal case law and Delaware law). Its finding 1 was read again on 11 December 2026: the state of the owner's last known address has the first claim on unclaimed money. If there is no address, the state where the holder is incorporated may claim it; for Durion that is Delaware. `EVIDENCE-PASS.md` section 6 names no note for P-28 or the parked C20 point.

| File | Flag (P-id) | Result | Note cited / reason |
|---|---|---|---|
| `tools/operations/central-revenue-collection.yaml` (`record-suspense-money-return`) | P-38 | Narrow | Which state may claim: `mgmt:rag/research-note-unclaimed-property-which-state-may-claim`, finding 1. Still missing: a source for the 12 months, each state's own law (E-03), and which kind of unclaimed property suspense money counts as (the note says "not stated"). |
| `knowledge-catalog/contracts/central-revenue-collection.md`, invariant 5 | P-38 | Narrow | Same as above. |
| `knowledge-catalog/capabilities/central-revenue-collection.md`, open question 1 | P-38 | Narrow | Same as above. |
| `knowledge-catalog/specifications/central-revenue-collection.feature`, header | P-38 | Narrow | Same as above. |
| `tools/operations/non-payment-service-stop.yaml`, open note on the resumption incident | P-33 | Keep | No note gives a source for the 4 hours (section 6: the timing figures have no source). |
| `tools/operations/non-payment-service-stop.yaml`, open note on ending a stopped subscription | P-34 | Keep | No source for 90 days or the reminders at 30 and 60 days. |
| `tools/operations/non-payment-service-stop.yaml`, `issue-stopped-subscription-reminder` | P-34 | Keep | Same as above. |
| `knowledge-catalog/contracts/non-payment-service-stop.md`, precondition 4 | P-34 | Keep | Same as above. |
| `knowledge-catalog/contracts/non-payment-service-stop.md`, open question 2 | P-33, P-34 | Keep | Same as the P-33 and P-34 rows above. |
| `knowledge-catalog/capabilities/non-payment-service-stop.md`, outcome | P-34 | Keep | Same as above. |
| `knowledge-catalog/capabilities/non-payment-service-stop.md`, open question 2 | P-34 | Keep | Same as above. |
| `knowledge-catalog/policies/non-payment-stops-service-in-central-billing.md`, points 5 and 6 | P-33, P-34 | Keep | Same as the P-33 and P-34 rows above. |
| `knowledge-catalog/specifications/non-payment-service-stop.feature`, header | P-33, P-34 | Keep | Same as the P-33 and P-34 rows above. |
| `tools/operations/billing-service-configuration.yaml`, `issue-wind-down-notice` | P-35 | Keep | No source for 60 days' notice. The note's Delaware sections on notice to an owner (§§ 1148-1149) cover unclaimed property, not notice that billing ends. |
| `knowledge-catalog/contracts/billing-service-configuration.md`, invariant 11 | P-35 | Keep | Same as above. |
| `knowledge-catalog/specifications/billing-service-configuration.feature`, wind-down notice scenario | P-35 | Keep | Same as above. |
| `knowledge-catalog/contracts/refund-and-credit-issuance.md`, invariant 6 | P-36 | Keep | No source for pro rata refunds within 30 days. |
| `knowledge-catalog/capabilities/refund-and-credit-issuance.md`, refund by rule | P-36 | Keep | Same as above. |
| `knowledge-catalog/specifications/refund-and-credit-issuance.feature`, header | P-36 | Keep | Same as above. |
| `knowledge-catalog/contracts/period-close.md`, invariant 6 | P-37 | Keep | No source for the 90-day window for late items. |
| `knowledge-catalog/capabilities/period-close.md`, product end | P-37 | Keep | Same as above. |
| `knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md`, point 11 | P-28 (fifth register) | Keep | Section 6 lists P-28 among the flags the notes cannot support. Deferred-pay rules are not in the research library. |
| `knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md`, parked C20 | C20 (no P-id) | Keep | No note cites the FASB Codification (the official text of US accounting rules). |

Paths are under `ontologies/management/`. `tools/operations/payment-dispute-handling.yaml` has no flag: "needs evidence" there is ordinary wording ("a recorded chargeback needs evidence for its response").

**Counts:** clear 0, narrow 4, keep 19, conflict 0.

## Notes

- **No conflict.** Delaware treats most unclaimed property as abandoned after 5 years (note, finding 3, § 1133). The 12-month wait in P-38 comes first, and after it P-38 defers to the law, so the two do not contradict each other.
- **For a later review, not changed here.** The operation `record-suspense-money-return` stops an unknown payer's money with `mgmt.undecided.unclaimed-property-state-not-known`. Finding 1 suggests the fallback state is Delaware when Durion holds no address. Whether to change that stop is a design question for the owners, and finding 1 is a paraphrase, so check its wording first.
- Validators: `validate_catalog.py` 0 errors; `validate_tools.py` OK, 83 warnings (unchanged).

## Unknown payer (The Board, 11 December 2026)

**Answer.** The source could not be read again, so finding 1 is not confirmed word for word. Its wording matches the librarian's earlier summary in the repository. On that reading, an unknown payer's money need not stop: Durion holds no address for that payer, so Delaware is the state that may claim it. The **Proposal** below says so in five files and narrows the error code to the cases where no rule yet names the state. **Confirmed by The Board** on 11 December 2026, with `bss-legal`'s addition (`evidence-review/bss-legal.md`, "Unknown payer check"), and applied the same day.

### Check of finding 1 against its source

- **Not read again.** The source is a US Supreme Court opinion, *Delaware v. New York*, 507 U.S. 490 (1993), on `www.law.cornell.edu`. That host is not on this agent's list in `.claude/research-sources.yaml` (it is on `bss-legal`'s). So the page was not fetched.
- **What could be compared.** The librarian's row for mgmt4-076 (`open-register-4/round-1/research-librarian.md`) read the same page and marked it "stated directly". Finding 1 says the same thing in other words:
  1. The state of the owner's last known address, as shown in the holder's records, has the first claim. ("Owner" means the person the money is owed to; "holder" means the business holding it, here Durion.)
  2. If the records show no address, or that state has no unclaimed-property law, the holder's state of incorporation may claim. For Durion that is Delaware.
- **Three gaps, none of them a contradiction:**
  1. Finding 1 was read "through a fetch summary", not as full text, and the note itself asks for a check before a rule relies on it.
  2. Finding 1 adds that the Court rejected the issuer's head-office state. The earlier row does not say this. Nothing in the repository confirms or refutes it, and nothing below depends on it.
  3. The rule comes from an earlier case, *Texas v. New Jersey*, which the earlier row names and finding 1 does not. Neither row says whether Delaware's claim is final, or whether a state that later proves the owner's address there can still claim. Answered by `bss-legal` from both cases: a state that later proves the address takes priority over Delaware (`evidence-review/bss-legal.md`, "Unknown payer check", 2(a)).
- **A translation step the note does not make.** The case speaks of "no address in the holder's records". The operation speaks of a payer who "is not known". Whether the billing service provider's records count as Durion's records is a legal reading. It is not stated in the sources; open for `bss-legal`.

### Proposal (Confirmed by The Board, 11 December 2026)

*Builds on* finding 1 of `mgmt:rag/research-note-unclaimed-property-which-state-may-claim` and P-38 (third open register, draft). *To adopt it*, The Board confirms the outcome, and `bss-legal` confirms the two open readings above (needs agreement from `bss-legal`). No figure is added; the 12 months are P-38's and keep their "needs evidence" flag.

The idea: when Durion holds no address for the payer, the operation names Delaware and holds the money for unclaimed-property handling. It still reports and remits nothing; that waits on Delaware's own rules, which are not researched. It stops only where no rule names a state.

**1. Operation** `tools/operations/central-revenue-collection.yaml`, `record-suspense-money-return`

- `when_not_to_use`, replace the last sentence with: "Where neither Durion's records nor the billing service provider's records for the payment show the payer's address, it holds the money for Delaware, the state where Durion is incorporated. Where an address is shown but no rule yet names the state that may claim, it stops. It never reports or remits money to a state; that waits on the state's own law."
- Output "Money held for unclaimed-property handling", add `note: "With the state that may claim it: the state of the payer's last known address, or Delaware where no address is shown (mgmt:rag/research-note-unclaimed-property-which-state-may-claim, finding 1)."`
- `errors`: keep `mgmt.undecided.unclaimed-property-state-not-known`, with the narrowed meaning in point 5.
- `open_note`, replace "until then an unknown payer's money stops on the proposed code, not yet in errors.md" with: "An unknown payer's money is held for Delaware (The Board, 11 December 2026, if confirmed). The proposed code now stops only money whose payer has an address that no rule yet places with a state. Whether the provider's records count as Durion's, and whether a state that later proves the address may still claim, are open for bss-legal."

**2. Contract** `knowledge-catalog/contracts/central-revenue-collection.md`

- Guarantee 5, after "finding 1)." add: "Where neither Durion's records nor the billing service provider's records for the payment show the payer's address, the money is held for Delaware. Nothing is reported or remitted to a state until that state's own law is researched."
- Error row, line 76, replace the first cell with: "Unmatched money has waited 12 months at a wind-down; the payer's address is shown, but no rule yet places it with a state (an address outside the US, or a state whose unclaimed-property law is not checked)". Replace the fourth cell's opening with: "Stops and raises the open question (open question 1; mgmt4-076). An unknown payer no longer stops here: the money is held for Delaware (guarantee 5)." The retry sentence stays.
- Open question 1, replace "which state's unclaimed-property law applies (it depends on where the payer is; the states are not listed, E-01)" with: "each state's own unclaimed-property law, including Delaware's (E-03), and whether the provider's records count as Durion's (`bss-legal`)".

**3. Capability entry** `knowledge-catalog/capabilities/central-revenue-collection.md`, point 1 under open questions, after "finding 1)." add: "With no address in Durion's records or the provider's, the money is held for Delaware; nothing is reported or remitted until Delaware's own law is researched." The entry in `tools/access-capabilities.yaml` needs no change: its description already says "hold it for handling as unclaimed-property law requires".

**4. Specification** `knowledge-catalog/specifications/central-revenue-collection.feature`

- Header comment, replace lines 12 to 14 ("Not covered: … no operation returns or escheats money yet).") with: "# Not covered: the 12-month wait itself (P-38, third open register, draft; the 12 months \"needs evidence\") and what a state's own law requires once money is held for it (E-03)."
- Add:

```gherkin
  Scenario: Money from an unknown payer is held for Delaware at a wind-down
    Given unmatched money for a wound-down product has waited 12 months in the suspense account
    And neither Durion's records nor the billing service provider's records show the payer's address
    When the suspense money is returned or held
    Then it is held for unclaimed-property handling, for Delaware
    And nothing is reported or remitted to a state
```

**5. Error code** `knowledge-catalog/contracts/errors.md`, `mgmt.undecided.unclaimed-property-state-not-known`

- **Narrow it; don't retire it.** One case still needs a stop: a payer with an address that no rule yet places with a state. That covers an address outside the US (the case binds US states only; Canada is not researched) and an address in a state whose unclaimed-property law is not checked (E-03).
- New meaning: "Unmatched money has waited 12 months at a wind-down. The payer's address is shown, but no rule yet places it with a state: the address is outside the US, or its state's unclaimed-property law is not checked. The money stays in suspense; nothing is reported or remitted by assumption. An unknown payer's money does not stop here: it is held for Delaware."
- Source cell, add: "narrowed for an unknown payer by The Board, 11 December 2026 (if confirmed); finding 1 of `mgmt:rag/research-note-unclaimed-property-which-state-may-claim`".
- The id still fits: in the narrowed case the state is still not known.
- **When it could retire:** once E-03 lists the states and their laws are checked, and the Canadian case is decided. Until then it stays.

### Open questions and knock-on effects

- For `bss-legal`: whether the billing service provider's records count as Durion's records (not found; confirmation from counsel or `mgmt-risk-compliance` still needed).
- Where held money sits in the books is still not decided (operation `open_note`).
- **Applied (11 December 2026).** The five files above, citing "The Board, unknown payer, 11 December 2026". Wherever the money is "held for Delaware", this sentence was added, as `bss-legal` asked: "Delaware's claim yields to any state that later proves the payer's last known address from Durion's or the billing service provider's records (*Texas v. New Jersey*; *Delaware v. New York*)." The scenario's added `And` step says the same. `generate_tools.py` and `generate_catalog_index.py` were run (the specifications index changed); `validate_catalog.py` 0 errors; `validate_tools.py` OK, 83 warnings (unchanged).
