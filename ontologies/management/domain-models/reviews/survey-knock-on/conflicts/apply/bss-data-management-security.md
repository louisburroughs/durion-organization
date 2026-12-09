---
id: mgmt:domain-model/review/survey-knock-on/conflicts/apply/bss-data-management-security
status: draft
owner: Management Team (Governance)
---

# Conflicts 1, 2, 24 and 25: Data Management & Security (Business Support Team)

## Changed

| Conflict | File | What changed |
|---|---|---|
| 1 | `ontologies/business-support/knowledge-catalog/capabilities/access-revocation.md` | "Starts when": Joiner and leaver setup is the one sender to Identity & access management; no direct Human Resources row or edge; identity-before-accounts kept |
| 1 | `ontologies/business-support/knowledge-catalog/contracts/access-revocation.md` | Precondition 1 names Joiner and leaver setup as the one sender |
| 1 | `ontologies/business-support/knowledge-catalog/specifications/access-revocation.feature` | New scenario "Identity & access management receives the signal from one sender" |
| 2 | `ontologies/business-support/knowledge-catalog/capabilities/access-revocation.md` | "Starts when" and "Exceptions": access revoked when the departure takes effect; handover planned first, continues from preserved records and break-glass custody |
| 2 | `ontologies/business-support/knowledge-catalog/contracts/access-revocation.md` | Input, precondition 4, guarantee 8 and the `bss.not-ready.handover-not-done` row read "unless the departure is already effective" |
| 2 | `ontologies/business-support/knowledge-catalog/specifications/access-revocation.feature` | "The team's handover comes before revocation" narrowed; new scenario "A departure that is already effective is not held back by an unfinished handover" |
| 2 | `ontologies/business-support/tools/operations/access-revocation.yaml` | `withdraw-access` when_to_use and when_not_to_use state the same |
| 24 | `ontologies/business-support/knowledge-catalog/capabilities/retention-schedule-management.md` | Usability material kept in one place, the product research repository held by Product design & UX; retention under the schedule; never a shared, central, sandbox or Technical Team store |
| 24 | `ontologies/business-support/knowledge-catalog/capabilities/security-policy-and-standards.md` | Research-repository exception line names the one repository and its safeguards |
| 25 | `ontologies/business-support/knowledge-catalog/capabilities/retention-schedule-management.md` | Every disposal stage re-checks holds when it takes effect; none before the hold check or preservation |
| 25 | `ontologies/business-support/knowledge-catalog/capabilities/legal-hold-handling.md` | Open question 4 states the decision, middle stages in order A (preservation, then hold check) |
| 25 | `ontologies/business-support/knowledge-catalog/specifications/legal-hold-handling.feature` | New scenario "Each disposal stage re-checks holds when it takes effect" |

## Graph changes needed

| Conflict | Team graph | Change |
|---|---|---|
| 1 | Management (`mgmt`) | Do not draw `mgmt:capability/offboarding` (or a Human Resources capability) `triggers` `bss:capability/access-revocation`; the trigger is `mgmt:capability/joiner-and-leaver-setup` `triggers` `bss:capability/access-revocation`, which exists per the contract |
| 1 | Business Support (`bss`) | `bss:capability/access-revocation` has one trigger source, `mgmt:capability/joiner-and-leaver-setup`; its `relates_to` to Employment & separation as "source of leaver signals" is to be reworded |

## Error codes needed

None.

## Context-map links implied

| Conflict | From | To | Message or service | Pattern |
|---|---|---|---|---|
| 1 | Management, Workplace technology & support (Joiner and leaver setup) | Business Support, Identity & access management | The one joiner, leaver, move and hire-not-going-ahead signal | Existing row "the joiner signal and the accounts created" stays; it names only the joiner side, so it is to be widened to the leaver and move signal. No Human Resources to Identity & access management row is drawn |

## Domain map

None.

## Other domains' files

| Conflict | Agent | File | What it needs |
|---|---|---|---|
| 1 | `mgmt-human-resources` | Offboarding and Talent acquisition entries and the Human Resources domain map | The fact is published to Joiner and leaver setup; "triggers access revocation" reads "through Joiner and leaver setup" |
| 2 | `mgmt-shared-operations` | Joiner and leaver setup, break-glass custody entries | Revocation at the effective time, not delayed by handover or hold check; custody first for a sole-held account |
| 2 | `bss-team-management` | Member departure handover entry | Handover is planned to finish before the departure takes effect and continues from preserved records and custody if unfinished |
| 24 | `pt-product-ontology`, `pt-go-to-market`, `pt-product-development` | `research-privacy-safeguards` entry, Go-to-Market 19 and Product Development 15 wording, domain maps | Name the product research repository, held by Product design & UX, once; confirm Go-to-Market's store and Product Development's are one |
| 25 | `mgmt-shared-operations` | Account closure, licence release and device wipe entries, specifications and contracts; leaver journey stage order | Add the hold re-check at effect; order revocation, preservation, hold check, custody, then disposals |
| 25 | `mgmt-human-resources` | Leaver journey stages | Every disposal re-checks holds |

## Open points

| Conflict | Why it could not be carried through |
|---|---|
| 1 | Whether Human Resources also reaches Identity & access management directly stays with Management; no row drawn |
| 2 | No period is recorded for "promptly", and the signal row's wording is still open (contract open question 1) |
| 24 | `bss:catalog/capability/research-privacy-safeguards` does not exist in the Business Support catalog (only the graph and the decisions name it), so there was no entry to change; the retention length of the repository is not recorded; no Data governance data catalog entry for the store exists to edit |
| 25 | The Records management & retention entries for closure, licence release and wipe are Management's capabilities, not mine; only the hold-handling and schedule entries were changed. The stage order is the cartographer's and Management's |
