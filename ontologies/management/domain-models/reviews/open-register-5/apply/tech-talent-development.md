---
id: mgmt:review/open-register-5/apply/tech-talent-development
status: draft
owner: Technical Team, Talent Development
---

# Fifth open register apply, step 1: Talent Development (`tech-talent-development`)

Sources: `BOARD-ANSWERS.md` (R-08, R-09), `FINAL-SET.md` (bss5-056, tech5-041, tech5-042, tech5-043, tech5-045), `ROUND-2-OUTCOME.md` section 5, `README.md` section W (tech5-012, tech5-013, tech5-016, tech5-019, tech5-026, tech5-084). Nothing was committed. No script was run (YAML of the two edited tool designs parses).

## Changed

All paths under `ontologies/technical/`.

- **New contract** `knowledge-catalog/contracts/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over.md` (tech5-045): cross-domain contract on the K-26 row, widened to two-way. It sends the hand-over and the decline to `mgmt:subdomain/membership-hiring`, and the consumer is `mgmt:role/management-membership-steward` (R-03). It requires the Management Team's selection through its own hiring. Same event ids as the Product Team contract. Draft.
- `tools/operations/member-transfer-handover.yaml` (tech5-043, tech5-045):
  - output "That the member has declined the move" added to `mgmt:subdomain/membership-hiring`;
  - three `events` entries added: `member-declined-move` on the Product Team contract, and `hand-over-made-to-receiving-team` and `member-declined-move` on the new Management contract. There is no new Talent pathway steward operation;
  - the K-26 input note now says "the Management Team's selection through its own hiring" instead of "the approval back";
  - `open_note` and `open_questions` updated.
- `knowledge-catalog/contracts/advancement-transfer-pathways-to-membership-hiring-member-hand-over.md`: the decline row names the event (tech5-043). Open question 3 now points to the new Management contract and leaves C50 to Business Support (bss5-022). Decisions line updated.
- `knowledge-catalog/contracts/member-transfer-handover.md`: the related contracts now include the Management one. Open question 2 is closed for the Management row. Open question 3 now says the decline is announced by the event.
- `knowledge-catalog/capabilities/member-transfer-handover.md`: the "Context-map links" paragraph and open question 2 are closed for the Management row (tech5-045, tech5-043).
- `knowledge-catalog/specifications/member-transfer-handover.feature`: the header comment now leaves only C50 open, and one scenario was added: "A member the Management Team selects through its own hiring is handed over the same way".
- `knowledge-catalog/contracts/learning-effectiveness-review.md` and `tools/operations/learning-effectiveness-review.yaml` (bss5-056): the legal-hold input is carried on Business Support's Technical hold-notice row, with Mentoring & skill growth added to its holders. `record-feedback-legal-hold` is its consumer, and the notice is personal data where it names a member. Contract open question 10 is closed.
- R-08 and R-09 are recorded in place of the parked role questions:
  - `capabilities/mentor-capacity-monitoring.md`: Rules bullet and open question 9;
  - `capabilities/advancement-and-transfer-reporting.md`: open question 11;
  - `capabilities/advancement-criteria-definition.md`: open question 9;
  - `capabilities/transfer-candidate-availability.md`: open question 10. Who holds the Capability assessor role stays parked.
- `domain-models/competency-questions.md` (tech5-012, tech5-013):
  - a retest line was added to each of the 13 flagged Talent questions. All 13 are now "partly"; `tech-venture-02` moved from "no" to "partly";
  - retest flags were added to `tech-hiring-04` (retired `mentor-sufficiency-not-defined`) and `tech-transfer-04` (retired `member-does-not-agree-to-hand-over`).
- tech5-041 checked: no Talent Development file keeps a decline record. Nothing changed.

## Graph changes needed (exact ids)

These are for the steward. The Technical graph has all the role nodes, so no new role is needed.

- R-08:
  - `tech:role/talent-pathway-steward` `relates_to` `tech:capability/mentor-capacity-monitoring`, role "Proposal of a member to hold the Mentor role, and check that the member is not in development". The steward already owns the capability; add the edge only if the role props are kept on a separate edge.
  - `tech:role/capability-assessor` `relates_to` `tech:capability/mentor-capacity-monitoring`, role "Evidence that a proposed Mentor is not in development".
  - `tech:role/consensus-facilitator`: the capability on which the consensus to hold the Mentor role is recorded is not named in any source (see Open points).
- R-09:
  - `tech:role/tmlu-steward` `relates_to` `tech:capability/responsibility-allocation`, role "Gives a member the Talent pathway steward role in the member's TMLU after the team's consensus". The capability is my reading: R-09 names no capability (see Open points).
- tech5-045: the new contract's `Document` node `tech:contract/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over`, if contracts are graph nodes for this catalog. It `relates_to` `tech:subdomain/advancement-transfer-pathways` and `mgmt:subdomain/membership-hiring`.

## Error codes needed

- **Widen** the "Raised by" column of these rows in the Technical `errors.md` to add `tech:catalog/contract/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over`:
  - `tech.withdrawn.member-declined-move`;
  - `tech.not-ready.member-not-selected-by-receiving-team`;
  - `tech.not-ready.hand-over-content-not-agreed-by-member`;
  - `tech.not-ready.member-not-taking-part-in-hand-over`;
  - `tech.undecided.hand-over-content-not-defined`.

  Add "tech5-045 (fifth open register, 11 December 2026)" to "Rule or decision".
- **Retire:** none. Codes the retests found still cited, though their flags call them retired:
  - `tech.undecided.development-plan-and-first-tmlu-relation`: still in the `responsibility-allocation` and `tmlu-negotiation` contracts;
  - `tech.undecided.advancement-decision-not-defined`: still in the `tmlu-review` contract and tool design.

  Both are `tech-team-management`'s files. Keep both codes.
- **Add:** none.

## Context-map links implied

- tech5-045: Technical `Advancement & transfer pathways` and Management `Membership & hiring` (Technical Team and Management Team). The K-26 row becomes two-way with the label "the hand-over of a selected, consenting member's skills and remaining development needs, or only that the member declined". Mirror it in both maps.
- tech5-043: no new row. The `member-declined-move` event rides the existing Product Team row (tech4-070) and the K-26 row above.
- bss5-056: Business Support `Records management & retention` and Technical `Mentoring & skill growth` (Business Support Team and Technical Team). Option A: add Mentoring & skill growth to the existing Technical hold-notice row ("one list of holders per team"). The entry is marked personal data where the notice names a member, and the Technical row names `record-feedback-legal-hold` as the consumer.
- tech5-049: Talent Development and Team Management partnership row. This is for the cartographer and `tech-team-management`; I agree with it.

## Other domains' files

- `ontologies/management/tools/operations/new-member-onboarding.yaml`, `read-onboarding-context` (Management agents, `mgmt-team-management`):
  - add `consumes` entries for `tech:event/member-transfer-handover/hand-over-made-to-receiving-team` on the contract `tech:catalog/contract/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over` (tech4-069, tech5-045, tech5-019);
  - update its `open_note`, which says "its event waits for the cross-domain contract".
  - No source names a Management consumer for `member-declined-move`: list it as open.
- `ontologies/product-team/tools/operations/technical-team-member-selection.yaml` (`pt-management`): add a `consumes` entry for `tech:event/member-transfer-handover/member-declined-move` on the Product Team hand-over contract (tech5-043).
- The Management tool design of Product portfolio management (`mgmt-strategy-governance`, or whichever agent owns `mgmt:capability/product-team-rebuilding` and venture establishment): add a `consumes` entry for `tech:event/transfer-candidate-availability/members-available-for-forming-or-rebuilding` (tech5-019). The exact operation is not named in the sources.
- The Business Support C50 hand-over contract and its events are written by `bss-team-management` (bss5-022), with the same event ids. I will add its `events` entries to `member-transfer-handover.yaml` in Stage 2, once the contract id exists.

## W rows

| Row | Done? | Note |
| --- | --- | --- |
| tech5-012 | Done | 13 Talent questions retested, results recorded |
| tech5-013 | Partly | My domain's three retired codes: flags added for lines 106 and 272 (`readiness-review-conduct-not-defined` is cited nowhere). Not flagged by me: 525 and 656 (Team Management codes), 1511, 1809–1810 and 3014–3015 (other Technical domains). Left to `tech-delivery-practices-tooling`, co-owner of the row, or the owning agents |
| tech5-016 | Not done | It fixes `scripts/generate_tools.py`, which is not my domain's file, and this step runs no scripts. For the main session |
| tech5-019 | My side is done | `hand-over-made-to-receiving-team` and `members-available-for-forming-or-rebuilding` are emitted with contracts. The other sides' `consumes` entries are in "Other domains' files" |
| tech5-026 | Not mine | Review by `bss-data-management-security`. The new events' flags (`personal_data: true`) are added to its scope |
| tech5-084 (two-boards sweep) | Done, no change needed | Every "The Board" in my files is a decision citation. None describes a human-team step |
| tech5-078 to tech5-083 | Not mine | Research for `research-librarian` (E-01, E-02) |

## Open points

1. R-08 and R-09 name roles but no capability for "holding a role". The graph edges above for the Consensus facilitator and the TMLU steward need the steward or `tech-team-management` to confirm which capability they attach to. Responsibility allocation is my reading, not a source.
2. Which Management capability records the Management Team's selection of a Technical member (the K-26 input) is not named. The new contract and the tool design name only the subdomain.
3. tech5-042 part 2 (end-of-employment fact from Employment & separation) is in `tech-team-management`'s and `mgmt-human-resources`' files. Nothing in mine.
4. The Business Support hand-over (C50) is still without a contract. The tool design still lists the Business Support output with no event.
5. These personal-data flags are not yet reviewed by Data Management & Security (tech5-026): the new contract's two facts, and the hold notice where it names a member.

## Stage 2

Rows addressed to `tech-talent-development` in other notes: one, from `apply/bss-team-management.md`. Nothing committed.

**Applied**

- `ontologies/technical/tools/operations/member-transfer-handover.yaml` (C50, bss5-022) (applied):
  - two `events` entries added, `hand-over-made-to-receiving-team` and `member-declined-move`, on `bss:catalog/contract/advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over`, counterpart `bss:subdomain/membership-hiring`, from `hand-over-skills-and-development-needs`;
  - output "That the member has declined the move" to `bss:subdomain/membership-hiring` added, so the decline event has its fact;
  - the two "receiving team's selection" input notes, the hand-over `open_note`, the `read-hand-over` `open_note` and the first `open_questions` entry no longer say the Business Support row has no contract.

**Not applied**

- None. Step-1 point 4 (Business Support hand-over without a contract) is closed by this.

**Still needed from others**

- `bss-team-management`: a Business Support operation that consumes the two events. No source names one (that contract's open question 1).
- `steward-technical`: the `documented_by` edge from the Technical sender to the Business Support contract node, once the Business Support graph has it (steward-technical note, line 63).
- Talent Development contracts and the capability `member-transfer-handover.md` still mention C50 as open (`advancement-transfer-pathways-to-membership-hiring-member-hand-over.md` open question 3, `member-transfer-handover.md` contract, `member-transfer-handover.feature` header). No apply row names these changes, so they wait for an exact row.

**Checks:** `validate_tools.py` OK and `validate_catalog.py` 0 errors. My files have one warning left: no tool design consumes `members-available-for-forming-or-rebuilding` (tech5-019). The consumer belongs to Management Product portfolio management, and no source names the operation.
