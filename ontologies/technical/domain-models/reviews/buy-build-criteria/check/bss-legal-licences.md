# bss-legal on the pre-cleared open-source licence list (DRAFT v0.4.0, criterion 5, X3)

**Position: agree, with three conditions.** (A proposal to adopt; not a Durion decision until recorded.)

Basis: Business Support domain map, Legal section (Intellectual property support records IP; Legal enables and does not gate). Draft criterion 5, X3 and the Records paragraph. Checked only the licence parts. No external licence research done here; licence-specific legal effects below are for Legal's own review of the list, not asserted.

## Who keeps the list
- Intellectual property support (Legal) owns and publishes it, with a version and a review date. It is advice to Product Teams, not a gate.
- Component sourcing (Technical) and Product Teams may propose additions. Legal decides.
- Needs agreement from `bss-procurement-advisory` (originator) and `tech-architecture-standards` (consumer).

## What triggers a review
Legal reviews when:
1. the licence is not on the list;
2. any team asks, on any licence;
3. the project changes its licence;
4. the use changes in a way the list's entry does not cover: Durion or a product distributes the component to customers, modifies it, or offers it as a hosted service;
5. the licence, or a component's licence, is flagged in an advisory.

Reviews are not routine gates; a Product Team may proceed with a listed licence without waiting.

## Licence kinds that always come to Legal
Never pre-cleared, always reviewed:
- strong copyleft and network-copyleft licences (for example GPL, AGPL), where the licence reaches a distributed or hosted product;
- source-available or "fair-code" licences that are not open source by the Open Source Initiative definition;
- licences with unusual terms: field-of-use limits, patent clauses, or no licence stated;
- dual-licensed components where the open-source option is a choice;
- any component Durion would modify and then distribute.

Which specific licence ids sit on the list is for Legal to settle against the SPDX list (spdx.org) and OSI (opensource.org). I name no licence here as cleared.

## Conditions
1. The list is recorded in Business Support's licence clearance record, which the build-or-buy record cites.
2. The draft's wording "pre-cleared" is conditioned on the use cases in trigger 4; a listed licence is cleared only for the use the list states.
3. Legal gives advice only; the team decides what to do with it.

## Open questions
- Who keeps the list on Legal's side (role): park in the Management domain map open question 13 (role items). Candidate: the IP recorder (`bss:role/ip-recorder`).
- Whether Legal's licence advice is given by the third-party expert service (domain map: legal advice is provider: third-party) or in-house for a list of this kind. Changes a capability's provider, not a journey's stages.
- Jurisdiction: US law first; Canada and the EU may treat copyleft and patent terms differently. Not researched here.
