# Round 6 apply notes: tech-architecture-standards-b

## Progress

done: tech:catalog/contract/recommendation-and-adoption-register, 7 marked proposed, 1 changes
done: tech:catalog/contract/recommended-component-watch, 12 marked proposed, 3 changes
done: tech:catalog/contract/reference-architecture-publication, 8 marked proposed, 2 changes
done: tech:catalog/contract/reference-architectures-patterns-to-product-engineering-reference-architectures, 6 marked proposed, 6 changes (open questions renumbered after deleting old 2: old 3 -> 2, old 4 -> 3; Required row reference updated)
done: tech:catalog/contract/reference-architectures-patterns-to-reliability-observability-practices-observability-patterns, 2 marked proposed, 8 changes (tech-architecture-standards-b:52 and tech-delivery-practices-tooling-b:178 ask for the same missing Exposed row; one row added, in :52's wording, which covers both)
done: tech:catalog/contract/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration, 8 marked proposed, 5 changes (open question 1 deleted, the rest renumbered 2->1 to 6->5, with the Owner, Required and Permitted references updated; pt-product-development-b:205 gave no text and was not applied, see below)
done: tech:catalog/contract/security-policy-incorporation, 8 marked proposed, 6 changes
done: tech:catalog/contract/shared-vendor-selection, 13 marked proposed, 3 changes
done: tech:catalog/contract/standard-billing-integration, 7 marked proposed, 2 changes
done: tech:catalog/contract/standards-check-definition, 10 marked proposed, 4 changes
done: tech:catalog/contract/standards-exception-advice, 12 marked proposed, 8 changes
done: tech:catalog/contract/standards-proposal-drafting, 9 marked proposed, 2 changes
done: tech:catalog/contract/standards-publication-and-guidance, 10 marked proposed, 1 changes
done: tech:catalog/contract/technical-risk-reporting, 16 marked proposed, 1 changes
done: tech:catalog/contract/technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks, 5 marked proposed, 3 changes (tech-architecture-standards-b:171 and tech-delivery-practices-tooling-b:181 give the same Links fix; applied once)
done: tech:catalog/contract/technical-standards-to-product-engineering-technical-standards, 4 marked proposed, 4 changes (pt-product-development-b:206/:207 and tech-architecture-standards-b:172/:173 give the same fixes; open question 1 takes both rows' wording, merged)
done: tech:catalog/contract/technical-standards-to-reliability-observability-practices-backup-and-recovery-check-definitions, 3 marked proposed, 1 changes
done: tech:catalog/contract/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements, 9 marked proposed, 9 changes (mgmt-shared-operations-b:200-203 and tech-architecture-standards-b:182-189, 199 overlap; Owner takes mgmt-shared-operations-b:200's wording with links)
done: tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards, 6 marked proposed, 9 changes (mgmt-shared-operations-b:204-208 and tech-architecture-standards-b:190-198 overlap; open question 5 removed as mgmt-shared-operations-b:205 asks, it was the last; open questions 1 and 3 merge both sides' wording)
done: tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice, 9 marked proposed, 6 changes (mgmt-shared-operations-b:212 marked Exposed row 3's "When" cell Open; tech-architecture-standards-b:200 replaced that cell with drafting guarantee 1, which is decided, so the cell was replaced and only the content clause is marked, per :202)
done: tech:catalog/contract/vendor-and-licence-assessment, 14 marked proposed, 1 changes

## Context-map rows

- pt-product-development-b:205 (`reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration`, open question now numbered 1): Product engineering and DevOps are in one domain, so a release received in Product engineering reaches DevOps without a new row. Whether the Technical and Product Team maps should still name DevOps on the row "frameworks, standard billing integration" is for the cartographer. The row gave no text; the contract's open question stands unchanged. Needs agreement from `tech-architecture-standards`.

## Another team's files

- pt-product-development-b:207: `ontologies/product-team/knowledge-catalog/contracts/architecture-and-framework-selection.md`, Inputs ("Reference architectures, technical standards proposed, frameworks"), may need "guidance to meet an approved standard" added, now that the row is settled as carrying guidance and advice (Architecture & Standards 5; tech3-047). For `pt-product-development` at its next edit of that contract.

## Error codes

- None to add, retire or reword. `tech.not-ready.vendor-selection-returned-terms-not-agreed` is already defined (Technical `errors.md`, line 1204; tech-architecture-standards-b:99); only the contract's "(code needed, meaning below)" note was removed.

## Graph edges

- None.

## Glossary terms

- None. Shared-meaning rows now cite the terms already in the Technical glossary (Reference architecture, Standards check definition, Proposed standard, Proposed backup and recovery requirements, Exception advice, Proposal to retire a standard, Standard billing integration, Release); all stay marked proposed while the terms are draft, except Standard billing integration, which no row marked.

## Left open (not invented)

- Engineering principles: added to sources (and to Rules enforced as a bullet) for reference-architecture-publication, security-policy-incorporation, shared-vendor-selection, standard-billing-integration, standards-check-definition, standards-exception-advice and standards-proposal-drafting. Which term each principle enforces is open in every case, as the rows say.
- CHANGES.md's item on "The terms a risk is to be put in" (gives way to mgmt-risk-compliance-b:243, delete the Required row) concerns the cross-domain contract `architecture-decision-practice-adrs-to-enterprise-risk-technical-risk`, which is not on this worklist; not applied here.
