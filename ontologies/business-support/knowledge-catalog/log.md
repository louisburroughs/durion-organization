# Business Support Team: knowledge catalog log

Structural changes to this catalog, newest first: entries added, moved, retired or renamed, and changes to the layout. One line per change. Changes of wording inside an entry are in version control, not here.

## 2026-12-16

- Approval round 7: this team's 147 tool designs (`tools/operations/`) accepted (`status: accepted`, `version: 1.0.0`, the capability entry's steward and a `decision` field naming the Management domain map row of 16 December 2026), covering only the operations and events a decision settles: 548 of 597 operations and 47 of 160 events carry `proposed: true` and stay proposals, as do mode, provider and realization. `permissions.yaml`, `access-capabilities.yaml` and `lexicon.yaml` were reassembled and follow. Nothing is implemented. Ledger: `ontologies/management/domain-models/reviews/approval/round-7-tool-designs/ROUND-7.md`.
- Approval round 6: this catalog's 211 contracts accepted (`status: accepted`, `version: 1.0.0`, a steward role and a `decision` field naming the Management domain map row of 16 December 2026), covering only the terms a decision settles; 1,470 terms or parts of terms are marked *Proposed* and stay proposals. 350 error codes in `contracts/errors.md` accepted (Status column); `undecided` codes and codes used only by proposed rows stay draft. Ledger: `ontologies/management/domain-models/reviews/approval/round-6-contracts/ROUND-6.md`.

## 2026-12-15

- Approval round 5b: this catalog's 147 capability entries accepted (`status: accepted`, `version: 1.0.0`, the capability's accountable role as steward and a `decision` field naming the Management domain map row of 15 December 2026); "How it is done" stays a proposal until the tool designs, and open questions stay open. Ledger: `ontologies/management/domain-models/reviews/approval/round-5b-entries/ROUND-5B.md`.
- Approval round 5c: this catalog's 147 specifications accepted (`# status: accepted`, `# version: 1.0.0`, the capability entry's steward and a `# decision` line naming the Management domain map row of 15 December 2026), covering only the scenarios a decision settles; 105 scenarios are tagged `@proposed` and stay proposals. The B3 corrections took 2 of this catalog's entries to version 1.0.1. Ledger: `ontologies/management/domain-models/reviews/approval/round-5c-specifications/ROUND-5C.md`.

- Approval round 5a: this catalog's 28 policies accepted (`status: accepted`, `version: 1.0.0`, a steward role and a `decision` field naming the Management domain map row of 15 December 2026); open questions stay open. Ledger: `ontologies/management/domain-models/reviews/approval/round-5a-rules/ROUND-5A.md`.

## 2026-12-10

- Second confirmation cycle carried through (`ontologies/management/domain-models/reviews/open-register-2/confirm-apply/APPLY-2.md`): one cross-domain contract added (`product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation`, Profit participation to the Technical Team); the check operations and one event left `vendor-security-requirements-guidance` (now AI-autonomous); 11 error codes retired, 7 narrowed or reworded, 2 widened, 2 added; no entry added or removed. See `apply-2/steward-business-support.md` in that folder.

## 2026-12-06

- The remaining journeys taken through phases 5 to 8 in fourteen more batches (the seventh to the twentieth; `python3 scripts/journey.py next` gives the order), with the sixth batch's second pass completed: every journey now has every capability written. This catalog now holds 145 capability entries, 145 specifications, 184 contracts (counting the cross-domain ones) and 22 policies, and the team has 145 tool designs. All draft. Each journey's questions for the steward are in its review notes in the teams' `domain-models/reviews/`.

## 2026-12-05

- Thirty-seven further journeys taken through phases 5 to 8 in three more batches (the fourth, fifth and sixth; `python3 scripts/journey.py next` gives the order), and the third batch's second pass completed: entries, specifications, contracts and tool designs added for this team's capabilities in those journeys, all draft. The sixth batch's competency questions and sourcing proposal follow separately. Review notes per journey are in `domain-models/reviews/`.
- Seventeen further journeys taken through phases 5 to 8 in three batches (the batch tooling of `run-journey`; `python3 scripts/journey.py next` lists what is written): this team's capabilities on them each have an entry, a specification, a contract and a tool design; policies, error codes and glossary terms added. All draft. Review notes per journey are in the teams' `domain-models/reviews/`.
- The team's hiring capabilities brought into line with the decisions of 5 December 2026 (no budget confirmation; the budget check binds; one consensus, after it): no entry added or removed; error codes and tool operations for a budget confirmation removed. See [the consolidation note](../../management/domain-models/reviews/hiring-consolidation.md).

## 2026-12-04

- *Screened shortlist handover* removed (entry, specification, contract, tool design): folded into *Preliminary candidate screening* by the decision of 4 December 2026 in the domain map. Error code `screening-not-completed` removed with it.
- Journey *Hiring a Business Support Team member* (`bss:journey/member-hiring`) taken through phases 5 to 8 in one run: 12 capabilities (stages 1 to 8) and 1 policy, each capability with entry, specification, contract and tool design; 25 glossary terms and 60 error codes added. All draft.
- Journey *Employing a person a team has selected* (`mgmt:journey/new-hire-employment`) taken through phases 5 to 8 in one run: 3 capabilities (access provisioning, the team's own hiring and onboarding) and 2 policies, each capability with entry, specification, contract and tool design; glossary terms and error codes added. All draft.
- Tool design added in [`../tools/`](../tools/README.md) (*Proposed* layout, nothing implemented): 7 operations files for the journey *Hiring a team member*, with the assembled permissions, access capabilities and lexicon. Each capability's contract is the source; no catalog entry changed.
- Indexes added: `index.md` here and in each folder that holds entries, generated by `scripts/generate_catalog_index.py`. This log added.
- `contracts/` added (*Proposed* layout): 7 capability contracts, 3 cross-domain contracts and the error vocabulary `contracts/errors.md`, for the journey *Hiring a team member*.
- `capabilities/` added. First entries, for the journey *Hiring a team member*: 7 capability entries and specifications and 3 policies, all draft.
- Glossary: the hiring slice's terms added as drafts.
