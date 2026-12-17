# Technical Team: knowledge catalog log

Structural changes to this catalog, newest first: entries added, moved, retired or renamed, and changes to the layout. One line per change. Changes of wording inside an entry are in version control, not here.

## 2026-12-16

- Approval round 7: this team's 156 tool designs (`tools/operations/`) accepted (`status: accepted`, `version: 1.0.0`, the capability entry's steward and a `decision` field naming the Management domain map row of 16 December 2026), covering only the operations and events a decision settles: 636 of 677 operations and 45 of 139 events carry `proposed: true` and stay proposals, as do mode, provider and realization. `permissions.yaml`, `access-capabilities.yaml` and `lexicon.yaml` were reassembled and follow. Nothing is implemented. Ledger: `ontologies/management/domain-models/reviews/approval/round-7-tool-designs/ROUND-7.md`.
- Approval round 6: this catalog's 218 contracts accepted (`status: accepted`, `version: 1.0.0`, a steward role and a `decision` field naming the Management domain map row of 16 December 2026), covering only the terms a decision settles; 1,815 terms or parts of terms are marked *Proposed* and stay proposals. 508 error codes in `contracts/errors.md` accepted (Status column); `undecided` codes and codes used only by proposed rows stay draft. Ledger: `ontologies/management/domain-models/reviews/approval/round-6-contracts/ROUND-6.md`.

## 2026-12-15

- Approval round 5b: this catalog's 155 capability entries and 5 binding entries accepted (`status: accepted`, `version: 1.0.0`, the capability's accountable role as steward and a `decision` field naming the Management domain map row of 15 December 2026); "How it is done" stays a proposal until the tool designs, and open questions stay open. Ledger: `ontologies/management/domain-models/reviews/approval/round-5b-entries/ROUND-5B.md`.
- Approval round 5c: this catalog's 155 specifications accepted (`# status: accepted`, `# version: 1.0.0`, the capability entry's steward and a `# decision` line naming the Management domain map row of 15 December 2026), covering only the scenarios a decision settles; 166 scenarios are tagged `@proposed` and stay proposals. Ledger: `ontologies/management/domain-models/reviews/approval/round-5c-specifications/ROUND-5C.md`.

- Approval round 5a: this catalog's 10 policies accepted (`status: accepted`, `version: 1.0.0`, a steward role and a `decision` field naming the Management domain map row of 15 December 2026); open questions stay open. Ledger: `ontologies/management/domain-models/reviews/approval/round-5a-rules/ROUND-5A.md`.

## 2026-12-10

- The Board's confirmations of 10 December 2026 (`ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md`) carried through for this team (step 3, `ontologies/management/domain-models/reviews/open-register-2/confirm-apply/stage3-technical.md`): 71 error codes retired in `contracts/errors.md` (70 `tech.undecided.*` codes whose question a recorded decision answers, confirmed by their owning agents, and `tech.declined.too-few-members-to-select`; rows kept and marked retired), two draft codes added (`tech.declined.tool-or-method-demonstrated-in-adoption-support`, `tech.declined.generator-check-sits-in-mcp-tool-generation`), the meanings or "Raised by" of five codes widened and one narrowed, 75 competency-question lines flagged for retest, the glossary term "Coverage measurement" reworded; the contracts and tool designs of the owning agents' step 2 were changed in the same piece of work.

## 2026-12-06

- The remaining journeys taken through phases 5 to 8 in fourteen more batches (the seventh to the twentieth; `python3 scripts/journey.py next` gives the order), with the sixth batch's second pass completed: every journey now has every capability written. This catalog now holds 158 capability entries, 153 specifications, 194 contracts (counting the cross-domain ones) and 9 policies, and the team has 153 tool designs. All draft. Each journey's questions for the steward are in its review notes in the teams' `domain-models/reviews/`.

## 2026-12-05

- Thirty-seven further journeys taken through phases 5 to 8 in three more batches (the fourth, fifth and sixth; `python3 scripts/journey.py next` gives the order), and the third batch's second pass completed: entries, specifications, contracts and tool designs added for this team's capabilities in those journeys, all draft. The sixth batch's competency questions and sourcing proposal follow separately. Review notes per journey are in `domain-models/reviews/`.
- Seventeen further journeys taken through phases 5 to 8 in three batches (the batch tooling of `run-journey`; `python3 scripts/journey.py next` lists what is written): this team's capabilities on them each have an entry, a specification, a contract and a tool design; policies, error codes and glossary terms added. All draft. Review notes per journey are in the teams' `domain-models/reviews/`.
- Journey *Hiring a Technical Team member* (`tech:journey/member-hiring`): 8 capabilities added, 5 as binding entries for slots of the common shape and 3 with entry, specification, contract and tool design (*Mentor capacity monitoring*, *Responsibility cover planning*, *Conduct and conflict-of-interest application*); error codes and glossary terms added. All draft.
- The team's hiring capabilities brought into line with the decisions of 5 December 2026 (no budget confirmation; the budget check binds; one consensus, after it): no entry added or removed; error codes and tool operations for a budget confirmation removed. See [the consolidation note](../../management/domain-models/reviews/hiring-consolidation.md).

## 2026-12-04

- Journey *Employing a person a team has selected* (`mgmt:journey/new-hire-employment`) taken through phases 5 to 8 in one run: 2 capabilities (hiring within corporate procedures, new-hire onboarding): this catalog's first entries, with `contracts/errors.md`, each capability with entry, specification, contract and tool design; glossary terms and error codes added. All draft.
- Index added: `index.md`, generated by `scripts/generate_catalog_index.py`. This log added. The catalog has no entries yet.
