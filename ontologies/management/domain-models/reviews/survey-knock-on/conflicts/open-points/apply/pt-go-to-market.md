---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/apply/pt-go-to-market
status: draft
owner: Management Team (Governance)
---

# Open points applied: pt-go-to-market (point 3)

## Changed

| Point | File | What changed |
|---|---|---|
| P3 | `ontologies/product-team/knowledge-catalog/capabilities/billing-service-configuration.md` | Exceptions line and open question 7 now state the decision (no separate cap; approved offering bounds the first fee; start outside it goes to a person; optional cap is one value in `mgmt:capability/billing-service-configuration` with a person confirming above it; exception threshold, not a second pricing limit; no figure). Source line added. |
| P3 | `ontologies/product-team/knowledge-catalog/capabilities/subscription-order-handling.md` | "A cap on amounts is optional; none is set" replaced by the decision. Source line added. |
| P3 | `ontologies/product-team/knowledge-catalog/contracts/subscription-order-handling.md` | Guarantee 10 extended with the decision. Source line added. |
| P3 | `ontologies/product-team/knowledge-catalog/specifications/billing-service-configuration.feature` | Two scenarios added (start outside the offering goes to a person; charge above an optional cap confirmed by a person). Source comment added. |
| P3 | `ontologies/product-team/knowledge-catalog/specifications/subscription-order-handling.feature` | One scenario added (self-service start outside the offering goes to a person). Source comment added. |

No tool design changed: no operation file in my domain mentions a cap.

## Graph changes needed

None.

## Error codes needed

None.

## Context-map links implied

None.

## Domain map

None. The Product Team domain map and `decisions-steward-survey.md` already carry the decision.

## Other domains' files

| Point | Agent | File | What it needs |
|---|---|---|---|
| P3 | mgmt-shared-operations | `ontologies/management/knowledge-catalog/capabilities/billing-service-configuration.md` (and its specification, contract and `tools/operations/billing-service-configuration.yaml`) | State the optional cap as one value in this capability, set by the owner of billing, with a person confirming any charge above it; no figure; an exception threshold, not a second pricing limit. |

## Open points

| Point | Why it could not be carried through |
|---|---|
| P3 | The team pricing limit and any cap figure are not defined; none is recorded, as the decision says. |
