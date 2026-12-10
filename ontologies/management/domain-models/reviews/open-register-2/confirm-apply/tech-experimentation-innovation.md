---
id: tech:domain-model/review/open-register-2/confirm-apply/tech-experimentation-innovation
status: draft
owner: Technical Team (Experimentation & Innovation domain agent)
---

# Step 2 notes: `tech-experimentation-innovation`

10 December 2026. Step 2 of [`BRIEF.md`](BRIEF.md), for the Experimentation & Innovation domain only (Technology research & experiments, Generalization & validation, Packaging & dissemination, Technology portability & migration methods, Tools-development sandboxes). Read with [`../CONFIRMATIONS.md`](../CONFIRMATIONS.md), [`../LEFT-OPEN.md`](../LEFT-OPEN.md) and the four `lists-*.md`. No check was run by this agent (no shell in this pass); the main session runs the generators and the eight checks.

Confirmation points 1, 2, 3, 5, 9, 10, 13, 14, 19 and 20 touch no file of this domain: nothing to apply. Point 12 (removal of the stage 4 gap of `tech:journey/migration-method-development`) is this domain's and was confirmed by The Board; the capability entry that still said the gap stood was corrected (below).

## Changed

| File | Change | Basis |
| --- | --- | --- |
| `ontologies/technical/knowledge-catalog/capabilities/migration-method-development.md` | Open question 2: the citation of the retired `tech.undecided.ontology-preservation-measure-not-defined` replaced by `tech.not-ready.ontology-check-missing`; the sentence saying the stage 4 gap still stands replaced by its removal | Point 15 (replacement named in the retired row and in tech2-010); point 12 |
| `ontologies/technical/knowledge-catalog/contracts/reuse-readiness-assessment.md` | Output "The outcome for the origin team" now goes to Product Team innovation intake, the one sender (`hand-over-outcome-and-credit`); error row for `tech.undecided.readiness-outcome-to-origin-team-not-defined` replaced by a request to send it from here, declined with the existing `tech.declined.outside-reuse-readiness-assessment`; "Not promised" and open question 4 updated | Point 16; tech-079 (with pt-075), Experimentation & Innovation 2 |
| `ontologies/technical/tools/operations/reuse-readiness-assessment.yaml` | `record-readiness-judgement`: code removed from `errors`, output "The outcome for the origin team" to `tech:subdomain/technology-research-experiments` added, `open_note` and the open question updated | Same |
| `ontologies/technical/knowledge-catalog/capabilities/reuse-readiness-assessment.md` | "Not settled" bullet removed; open question 4 marked settled | Same |
| `ontologies/technical/knowledge-catalog/contracts/research-partnership-coordination.md` | Input "Alignment with strategic partnerships" replaced by "The Management Team's agreement to the partnership" (needed before anything is shared); research agreement needed before sharing; precondition 3 rewritten; error row for `tech.undecided.research-partnership-strategic-alignment` replaced by the existing `tech.not-ready.research-partnership-not-agreed`; open question 2 settled in part; source added | Point 16; Talent Development 11 |
| `ontologies/technical/tools/operations/research-partnership-coordination.yaml` | `record-research-partnership`: open input and code removed; `record-partner-exchange`: research agreement now `required: always`, input "The Management Team's agreement to the partnership" added, `tech.not-ready.research-partnership-not-agreed` added to `errors`; notes and open question updated | Same |
| `ontologies/technical/knowledge-catalog/capabilities/research-partnership-coordination.md` | New settled bullet "Nothing is shared before the partnership is agreed"; "Not settled" bullets and open questions 2 and 3 narrowed | Same |
| `ontologies/technical/knowledge-catalog/specifications/research-partnership-coordination.feature` | Scenario added: "Nothing is shared before the partnership is agreed"; header sources and "Not covered" narrowed | Same |
| `ontologies/technical/knowledge-catalog/contracts/technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change.md` | Error row for `tech.undecided.migration-method-binding-on-teams` replaced by the existing `tech.declined.migration-method-offered-not-required`; open question 4 settled | Point 16; Experimentation & Innovation 8, Architecture & Standards 14 |
| `ontologies/technical/knowledge-catalog/contracts/technology-portability-migration-methods-to-product-engineering-technology-transfer-support.md` | Open question 3: the binding half settled (code no longer cited); the team-scope half (`mgmt.undecided.mandatory-change-team-scope`) left open | Same |
| `ontologies/technical/knowledge-catalog/contracts/sandbox-provisioning.md` | Open question 2: the two lab-access codes are now defined (draft names); `tech.undecided.sandbox-access-for-a-person` is no longer raised here | Point 16; Talent Development other 14; point 17 |
| `ontologies/technical/tools/operations/product-team-innovation-intake.yaml` | `events`: consumes `pt:event/innovation-sharing/innovation-shared` (contract `pt:catalog/contract/local-innovation-to-technology-research-experiments-innovations-discovered-locally`, counterpart `pt:subdomain/local-innovation`, operation `record-innovation-received`); first open question rewritten | Point 23 (warning on `innovation-sharing.yaml` in `lists-product-team.md`) |
| `ontologies/technical/knowledge-catalog/contracts/product-team-innovation-intake.md` | Links: the Product Team cross-domain contract named; open question 1 settled | Same |

## Graph changes needed

- `tech:journey/research-partnership`, stage 2 gap: narrow to "which Management subdomain agrees to a research partnership, and on which context-map row" (Talent Development 11 settles that agreement is needed). For the Technical steward.
- None else. (Stage 4 gap of `tech:journey/migration-method-development`: already removed, point 12.)

## Error codes needed

Point 16, confirmed matches (owning agent `tech-experimentation-innovation`):

- retire `tech.undecided.research-partnership-strategic-alignment` (Talent Development 11). Replaced in this domain's files by `tech.not-ready.research-partnership-not-agreed`.
- retire `tech.undecided.migration-method-binding-on-teams` (Experimentation & Innovation 8; Architecture & Standards 14). Replaced by `tech.declined.migration-method-offered-not-required`.
- retire `tech.undecided.readiness-outcome-to-origin-team-not-defined` (tech-079; Experimentation & Innovation 2). No replacement code; the outcome goes to Product Team innovation intake.
- retire `tech.undecided.pattern-generalization-before-approval` (Experimentation & Innovation 10). Cited only in record files.
- retire `tech.undecided.adopter-fault-security-referral` (Experimentation & Innovation 5). Cited only in record files.
- retire `tech.undecided.adopter-fault-warning-and-component-advisory-overlap` (Experimentation & Innovation 3). Cited only in record files.
- retire `tech.undecided.sandbox-access-for-a-person` (Talent Development other 14), **once** `tech-talent-development` has replaced its citations in `experiment-based-learning` (see Other domains' files).

Change to an existing row:

- `tech.not-ready.research-partnership-not-agreed`: add `tech:catalog/contract/research-partnership-coordination` to "raised by", and widen the meaning from "Feedback on graduates is to go to a research partner" to "Something is to be shared with a research partner (including feedback on graduates) without the Management Team's agreement and a research agreement; nothing is shared." Source: Talent Development 11.
- `tech.declined.migration-method-offered-not-required`: add `tech:catalog/contract/technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change` to "raised by".
- `tech.declined.outside-reuse-readiness-assessment`: meaning to include "or to send the outcome to the origin team itself" (tech-079).

Point 16, matches **rejected** (kept open, moved to doubtful):

- `tech.undecided.trial-licence-terms-not-defined`. AI & Agent Engineering 9 (as amended) states the rule for "a sandbox trial of an agent framework" only. The code is raised by Practical experimentation for any technology trial. Applying the agent-framework rule to every trial would extend the decision, so the code stays. If The Board or the Technical Team extends the rule, the replacement would be the existing `tech.not-ready.trial-awaits-licence-clearance` (with `tech.declined.customer-data-in-early-trial`), cited in `practical-experimentation` and in the entry `technology-transfer-experiments`.

Point 16, doubtful codes this agent owns: all kept open, steward's reading confirmed:

- `sandbox-data-rules-not-stated` (what Business Support's policy allows is Business Support's)
- `research-agreement-terms-not-defined` (narrowed: an agreement is needed before sharing, but what it settles is open)
- `topic-selection-outside-agreed-agenda` (size of the reserved share, policy content)
- `sandbox-upkeep-limits-not-set` (limits unset)
- `experiment-findings-handover-not-agreed` (context-map hand-over not said)
- `validation-contexts-not-defined` (number is policy content)
- `validation-in-product-team-sandbox` (Experimentation & Innovation 14 covers a local trial, not validation)
- `migration-method-development-for-mandatory-change` (which of two capabilities drafts the method)
- Management's `mgmt.undecided.mandatory-change-team-scope` (listed with this agent as a co-owner): kept. Shared Operations 4 and conflict 13 answer only in part.

Point 15: `tech.undecided.ontology-preservation-measure-not-defined` (row already retired) is no longer cited by any file of this domain outside record files.

No new code is proposed.

## Context-map links implied

- Experimentation & Innovation (Technology research & experiments) to the Management Team: the request for, and the agreement to, a research partnership (Talent Development 11). The decision names no Management subdomain, so the row is not drawn. Needs agreement from `mgmt-strategy-governance`, for the cartographer once a subdomain is named.
- Technology research & experiments to Contract support (Business Support): the research agreement needed before sharing. This was already open and is still not drawn.

## Domain map

Nothing to change.

## Other domains' files

| Owner | File | What is needed | Basis |
| --- | --- | --- | --- |
| `tech-talent-development` | `technical/knowledge-catalog/capabilities/experiment-based-learning.md` (line 80), `technical/knowledge-catalog/contracts/experiment-based-learning.md` (line 92), `technical/tools/operations/experiment-based-learning.yaml` (line 119) | Replace `tech.undecided.sandbox-access-for-a-person`: the member's access is asked for through Sandbox provisioning's lab-access request and granted in Identity & access management. The suggested code is `tech.not-ready.lab-access-not-granted` (defined, raised by `sandbox-provisioning`); confirming it is that agent's call. | Talent Development other 14; point 16 |
| `pt-product-development` | Product engineering tool designs (no receiving capability named; candidates per the contracts: Feature implementation, Shipped component inventory) | Consume `tech:event/adoption-support/adoption-help-given` (contract `packaging-dissemination-to-product-engineering-packaged-reusable-assets`, open question 3) and `tech:event/technology-transfer-support/transfer-guidance-given` (contract `technology-portability-migration-methods-to-product-engineering-technology-transfer-support`, open question 2; candidates Feature implementation, Customer environment and data migration, Release planning and rollback). Both contracts leave the receiving capability open, so if none is meant, record "none meant". | Point 23 |
| `mgmt-shared-operations` | `management/tools/operations/mandatory-cross-team-change-coordination.yaml` | Nothing to do: it already consumes `tech:event/cross-team-migration-method/method-for-mandatory-change-supplied` at `record-method-and-tooling` (lines 238–244, seen in this pass). The warning in `lists-technical.md` should clear on the next `validate_tools.py` run. If it does not, the steward checks the ids. | Point 23 |
| `tech-architecture-standards` | `technical/tools/operations/component-intake.yaml` (and, for a recommendation, `recommendation-and-adoption-register.yaml`) | Consume `tech:event/innovation-packaging/packaged-innovation-handed-over` (contract `packaging-dissemination-to-reusable-frameworks-components-reusable-components` names Component intake as receiver, with the register for a recommendation; which applies is that contract's open questions 1 and 2), likely at `propose-component-intake` | Point 23 |
| `tech-architecture-standards` | `technical/tools/operations/pattern-catalog-curation.yaml` | Consume `tech:event/portability-pattern-capture/portability-pattern-approved` (contract `technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns` names Pattern catalog curation on the receiving side), likely at `propose-catalog-pattern` | Point 23 |
| `pt-product-evolution` | `product-team/tools/operations/innovation-sharing.yaml` | Nothing for the warning: Product Team innovation intake now consumes `pt:event/innovation-sharing/innovation-shared`. Still open on that side: no event carries the outcome, findings or meaning query back for a Product Team operation to consume (tech2-044). | Point 23 |

## Open points

- `tech.undecided.trial-licence-terms-not-defined`: whether AI & Agent Engineering 9's trial rule applies to every technology trial in Practical experimentation, not only agent frameworks. This is a question for the Technical Team or The Board.
- `migration-method-development` entry, open question 3 ("Tried before supplied") still reads as open, though Experimentation & Innovation 8 says the method "is supplied only after a trial". This is outside the points applied here. Close it in a later pass of this domain.
- The receiving capability for the two Product engineering events (adoption help, transfer guidance) is not named in any contract. Until `pt-product-development` names one, both warnings stand.
- Earlier open points of this domain stand unchanged: `tech2-041` (no row carries the ontology check result into Technology portability & migration methods), `tech2-044` (no event for the three hand-overs back to Local innovation), `tech2-045` (role).
- Checks were not run by this agent. `validate_tools.py` should be run to confirm the new `consumes` event in `product-team-innovation-intake.yaml` and the new output in `reuse-readiness-assessment.yaml` pass. `validate_catalog.py` should be run for the new link in `product-team-innovation-intake.md`.

## Proposals for The Board

None. Points 8 and 21 are not this agent's.
