---
id: mgmt:domain-model/review/open-register/apply/bss-service-management
status: draft
owner: Management Team (Governance)
---

# Open register: apply notes, bss-service-management

Items read: bss-016, bss-040, mgmt-075, pt-022 (FINAL-SET.md), and W rows bss-099 and bss-100 (register-business-support.md). Also named but not mine first: mgmt-076/tech-081 (Technical party; owner mgmt-shared-operations). I checked every capability entry in my two subdomains for text stating the old or open position; none states one that these items change (the entries already carry Service Management 1, 2, 5 and 6).

## Changed

None. (bss-016: the row exists already, Business Support context map line 59, so nothing to add. bss-040 and bss-099/100 change journey stages, which sit in the graph. pt-022 adds a capability in Management; my agreement is given below.)

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| bss-040 | business-support | In `bss:journey/capacity-shortfall-response`, stage 4 "Purchase of outside help": add to the stage text "spend confirmed in `bss:capability/operating-budget-management`" (the stage already names `bss:role/bss-budget-steward`). Add no edge that makes the budget capability place orders; the order is placed by the capability that owns the affected service. |
| bss-100 | business-support | In `bss:journey/capacity-shortfall-response`: the purchase stage (4) stays before the engagement stage (5, "Reallocation or outside help"); add a gap or note on stage 5: a provider that does not deliver returns the matter to stage 3 "Choice of remedy". Stage ids are not named by the decision, so no stage is renamed or added. |
| bss-100 | business-support | In `bss:journey/service-change-or-retirement`, stage 2 "Business Support's decision on the change": state that when the agreement owner does not accept the change, the current agreement stays in force and the disagreement goes to escalation (Governance), which returns it to the two sides; stage 3 "Update of the service agreements" follows only after the matter is settled. The existing gap on stage 2 already covers the steward-first rule. |
| bss-099 | business-support | In `bss:journey/new-service-introduction`: the order already has stage 5 "Check of the service against the service standards" before stage 6 "Agreement of the service in the service agreements"; no change to order. The "stage split" the row mentions is not named by the decision, so none is made (see Open points). |

## Error codes needed

None.

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| mgmt-075 | Management, Shared services management (`mgmt:subdomain/shared-services-management`) | Business Support, Service catalog & service levels (`bss:subdomain/service-catalog-service-levels`) | Service review reports and proposed improvements out; adoption or decline back (recorded for follow-up) | Two-way. The row is missing from the Business Support context map (the Management map has it at lines 336 and 370 without the subdomain named); add it to both maps with the subdomains named. Cartographer. |
| bss-016 | Business Support, Service catalog & service levels | Business Support, Contract support | The published delegated signature limit | Already in the Business Support context map (line 59); no new row. |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| bss-016 | business-support | Close any open question on whether a row carries the published limits to Contract support: the row exists (line 59). |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| pt-022 | mgmt-strategy-governance | Management graph and catalog | New candidate capability `mgmt:capability/above-limit-price-decision` in `mgmt:subdomain/governance`; needs agreement from me. Agreed: the capability is not in my subdomains and it does not change `bss:capability/delegated-limits-publication`, which still publishes a changed team pricing limit after it is set by `mgmt:capability/delegated-limit-setting`. Condition: an exception granted for one price is not published as a limit. |
| mgmt-075 | context-map-cartographer | Both context maps and `context-map.dot` | Row above. |
| bss-040 | bss-team-management | `bss:capability/operating-budget-management` entry | Condition recorded: the budget capability confirms the spend and must not place orders. |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| bss-099 | The row says "stage split" but the decision names no stage to split; order (check before agreement) is already in place. |
| bss-100 | Stage ids are not named, so the graph rows above are wording changes for the knowledge steward to apply to the existing stages. |
| bss-013, bss-015, bss-042, bss-043, bss-104 | Not in the final set as answered items (S, P or R rows); left open as the brief says. |
| mgmt-076 | Which Technical subdomain is the party is Technical's and Management's to carry; I add only that the Business Support side names `bss:subdomain/service-catalog-service-levels`. |
