# Management Team: knowledge catalog log

Structural changes to this catalog, newest first: entries added, moved, retired or renamed, and changes to the layout. One line per change. Changes of wording inside an entry are in version control, not here.

## 2026-12-16

- Approval round 7: this team's 212 tool designs (`tools/operations/`) accepted (`status: accepted`, `version: 1.0.0`, the capability entry's steward and a `decision` field naming the Management domain map row of 16 December 2026), covering only the operations and events a decision settles: 887 of 949 operations and 72 of 252 events carry `proposed: true` and stay proposals, as do mode, provider and realization. `permissions.yaml`, `access-capabilities.yaml` and `lexicon.yaml` were reassembled and follow. Nothing is implemented. Ledger: `ontologies/management/domain-models/reviews/approval/round-7-tool-designs/ROUND-7.md`.
- Approval round 6: this catalog's 297 contracts accepted (`status: accepted`, `version: 1.0.0`, a steward role and a `decision` field naming the Management domain map row of 16 December 2026), covering only the terms a decision settles; 2,277 terms or parts of terms are marked *Proposed* and stay proposals. 591 error codes in `contracts/errors.md` accepted (Status column); `undecided` codes and codes used only by proposed rows stay draft. Ledger: `ontologies/management/domain-models/reviews/approval/round-6-contracts/ROUND-6.md`.

## 2026-12-15

- Approval round 5b: this catalog's 211 capability entries, 5 binding entries and 6 slots accepted (`status: accepted`, `version: 1.0.0`, the capability's accountable role as steward and a `decision` field naming the Management domain map row of 15 December 2026); "How it is done" stays a proposal until the tool designs, and open questions stay open. Ledger: `ontologies/management/domain-models/reviews/approval/round-5b-entries/ROUND-5B.md`.
- Approval round 5c: this catalog's 217 specifications accepted (`# status: accepted`, `# version: 1.0.0`, the capability entry's steward and a `# decision` line naming the Management domain map row of 15 December 2026), covering only the scenarios a decision settles; 139 scenarios are tagged `@proposed` and stay proposals. The B3 corrections took 7 of this catalog's entries to version 1.0.1, and guarantee 12 of the own-deadlock-handling contract is retired (B2). Ledger: `ontologies/management/domain-models/reviews/approval/round-5c-specifications/ROUND-5C.md`.

- Approval round 5a: this catalog's 48 policies and 1 invariant accepted (`status: accepted`, `version: 1.0.0`, a steward role and a `decision` field naming the Management domain map row of 15 December 2026); open questions stay open. Ledger: `ontologies/management/domain-models/reviews/approval/round-5a-rules/ROUND-5A.md`.

## 2026-12-06

- The remaining journeys taken through phases 5 to 8 in fourteen more batches (the seventh to the twentieth; `python3 scripts/journey.py next` gives the order), with the sixth batch's second pass completed: every journey now has every capability written. This catalog now holds 213 capability entries, 208 specifications, 258 contracts (counting the cross-domain ones) and 48 policies, and the team has 202 tool designs. All draft. Each journey's questions for the steward are in its review notes in the teams' `domain-models/reviews/`.

## 2026-12-05

- Thirty-seven further journeys taken through phases 5 to 8 in three more batches (the fourth, fifth and sixth; `python3 scripts/journey.py next` gives the order), and the third batch's second pass completed: entries, specifications, contracts and tool designs added for this team's capabilities in those journeys, all draft. The sixth batch's competency questions and sourcing proposal follow separately. Review notes per journey are in `domain-models/reviews/`.
- Seventeen further journeys taken through phases 5 to 8 in three batches (the batch tooling of `run-journey`; `python3 scripts/journey.py next` lists what is written): this team's capabilities on them each have an entry, a specification, a contract and a tool design; policies, error codes and glossary terms added. All draft. Review notes per journey are in the teams' `domain-models/reviews/`.
- Journey *Hiring a Management Team member* (`mgmt:journey/mgmt-member-hiring`): 7 capabilities added, 5 as binding entries for slots of the common shape and 2 with entry, specification, contract and tool design (*Decision conflict handling*, *Responsibility coverage review*); error codes and glossary terms added. All draft.
- The team's hiring capabilities brought into line with the decisions of 5 December 2026 (no budget confirmation; the budget check binds; one consensus, after it): no entry added or removed; error codes and tool operations for a budget confirmation removed. See [the consolidation note](../../management/domain-models/reviews/hiring-consolidation.md).
- Common journey shape *Hiring a team member* (`mgmt:journey/common-member-hiring`): its six slots (`common-*`) added, each with one entry, specification and contract written for "the team" (25 scenarios); 28 error codes and 7 glossary terms added. No tool design: a slot has no mode. All draft.

## 2026-12-04

- Journey *Employing a person a team has selected* (`mgmt:journey/new-hire-employment`) taken through phases 5 to 8 in one run: 8 capabilities (employee record, payroll, tax withholding, benefits, devices, joiner setup, the team's own hiring and onboarding) and 5 policies, 4 of them external constraints from two new research notes, each capability with entry, specification, contract and tool design; glossary terms and error codes added. All draft.
- Tool design added in [`../tools/`](../tools/README.md) (*Proposed* layout, nothing implemented): 8 operations files for the journey *Hiring a team member*, with the assembled permissions, access capabilities and lexicon. Each capability's contract is the source; no catalog entry changed.
- Indexes added: `index.md` here and in each folder that holds entries, generated by `scripts/generate_catalog_index.py`. This log added.
- Capability *Offer of employment* added (entry, specification, contract) after the decision that the Management Team makes the offer, in Talent acquisition. Whether the offer comes before or after the checks and approval is to be decided.
- `contracts/` added (*Proposed* layout): 8 capability contracts, 3 cross-domain contracts and the error vocabulary `contracts/errors.md`, for the journey *Hiring a team member*.
- Capabilities *Conditions of employment publication*, *Employment eligibility verification* and *Pre-employment background check* added (entries and specifications), after the decision that a hire is approved at intake against published conditions only.
- `capabilities/` added. First entries, for the journey *Hiring a team member*: 4 capability entries and specifications, 3 policies and 1 invariant, all draft.
- Glossary: the hiring slice's terms added as drafts.
