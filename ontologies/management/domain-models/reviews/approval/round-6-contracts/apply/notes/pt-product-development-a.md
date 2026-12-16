# Round 6 apply notes: pt-product-development-a

## Error vocabulary changes

- `pt.provider-unavailable.standard-billing-service-not-reachable` (product-team `contracts/errors.md`, line ~412): the vocabulary row still describes the old meaning (confirming a subscription) and points to a settled open question; the contract (`billing-integration-operation`, Error row 2) now uses it for a stop or resumption of a customer's service. Reword to match Error row 2: open, no recorded wording (source pt-product-development-a:75).
- `pt.undecided.incident-referral-handover-not-agreed`: `incident-response` open question 2 said it retires once the row "SRE | Consensus decisions & escalation" is drawn; the row is drawn (context-map line 114, pt3-047) and the open question is removed (pt-product-development-a:237). If errors.md still lists the code as live, mark it retired (source pt3-047).

## Graph changes

- `customer-integration-building`, Related capabilities (pt-product-development-a:174): the paragraph "Not yet in the graph (Product Development 9)" still holds. Edges not found in the graph: `pt:capability/customer-integration-building` precedes `pt:capability/release-deployment`; `pt:capability/customer-onboarding` requires `pt:capability/release-deployment`; and a release stage in `pt:journey/customer-environment-setup` before the hand-back. For the steward; not changed here.

## Open points left in contract text

- Removed open-question items keep their original numbers on the remaining items (no renumbering), so citations by number stay valid.

- `backup-and-restore-operation`, open question 6 ("Guarantee 5 has no scenario"; pt-product-development-a:65): the row leaves open whether to delete it (guarantee 5 is decided by the accepted entry's Exceptions). Left as written for the steward.

- `customer-data-loss-handling`, new guarantee 8 (pt-product-development-a:101): whether a first report needs the Site reliability engineer's acceptance (guarantee 5) is open; not written into the text.
- `delivery-pipeline-operation`, Inputs "The approval of a pipeline change" and precondition 2 (pt-product-development-a:181, :184): decided only for taking in Technical Team tooling (decided scenario "The team runs the Technical Team's tooling in its own pipeline"); for any other pipeline change proposed. No clause separates the two cases, so the whole term is marked *Proposed.*; the steward may split it.
- `delivery-pipeline-operation`, guarantee 9 (:186): only the clause "as a pipeline change the Delivery engineer approves" is marked; the advice part follows tech4-056.
- `devops-to-contracts-mcp-tool-catalog-mcp-catalog-regeneration` (pt-product-development-a:196): open, no text given; no change. Which DevOps capability starts the regeneration and which reads the result is not recorded; neither DevOps contract carries the link.
- `live-product-maintenance`, Error row `pt.undecided.vulnerability-notice-handover-not-agreed` and open question 5 (pt-product-development-a:241): the row's fix is conditional ("delete unless the steward reads the row 'Single vulnerability notice' as not covering this notice: open"). Left in place and marked *Proposed.*; the Inputs row now names "Single vulnerability notice" (:240), so open question 5's wording conflicts with it until the steward decides. If deleted, the code may be retired in errors.md.
- `live-product-maintenance` (:245): placeholder items deleted; remaining guarantees keep their numbers (6, 7) in the source text, since other files may cite them by number (open).

## Progress

done: pt:catalog/contract/accessibility-design, 5 marked proposed, 5 changes
done: pt:catalog/contract/architecture-and-framework-selection, 6 marked proposed, 7 changes
done: pt:catalog/contract/automated-testing, 10 marked proposed, 7 changes
done: pt:catalog/contract/backup-and-restore-operation, 12 marked proposed, 5 changes
done: pt:catalog/contract/billing-integration-operation, 10 marked proposed, 6 changes
done: pt:catalog/contract/capacity-and-cost-planning, 5 marked proposed, 9 changes
done: pt:catalog/contract/customer-data-loss-handling, 20 marked proposed, 9 changes
done: pt:catalog/contract/customer-environment-and-data-migration, 11 marked proposed, 8 changes
done: pt:catalog/contract/customer-environment-closure, 16 marked proposed, 9 changes
done: pt:catalog/contract/customer-integration-building, 14 marked proposed, 9 changes
done: pt:catalog/contract/delivery-pipeline-operation, 14 marked proposed, 7 changes
done: pt:catalog/contract/devops-to-contracts-mcp-tool-catalog-mcp-catalog-regeneration, 0 marked proposed, 0 changes (row open, noted)
done: pt:catalog/contract/feature-implementation, 9 marked proposed, 7 changes
done: pt:catalog/contract/go-live-readiness-check, 2 marked proposed, 3 changes
done: pt:catalog/contract/imposed-change-assessment, 1 marked proposed, 3 changes
done: pt:catalog/contract/incident-response, 21 marked proposed, 8 changes
done: pt:catalog/contract/live-product-maintenance, 2 marked proposed, 8 changes
done: pt:catalog/contract/on-call-and-operating-procedures, 18 marked proposed, 5 changes
done: pt:catalog/contract/plan-service-level-confirmation, 2 marked proposed, 4 changes
