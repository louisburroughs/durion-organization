# bss-procurement-advisory: 4 roles, 2 flagged

| Id | Kind (1-5) | Source | Proposal |
| --- | --- | --- | --- |
| `bss:role/procurement-guidance-curator` | 2 | `ontologies/business-support/domain-models/decisions-steward-survey.md` line 555 (P-15: the quote-comparison template is "published by the Procurement guidance curator"). The role has no capability links at all, so the decision's publisher does not show in the graph. | Add a contributor link: `bss:role/procurement-guidance-curator` `relates_to` Quote comparison (`bss:capability/quote-comparison`). Accountable role unchanged (Sourcing advisor). Name and description unchanged. |
| `bss:role/vendor-relationship-advisor` | 5 | Domain map, Procurement Advisory, Vendor management advice ("renewals and exit (including exit and data-return terms)"); `decisions-steward-survey.md` line 88 (Legal 8: Renewal and exit advice stays with Vendor management advice) and line 269 (bss-086: it also covers a vendor already failing). The description says only "preparing renewals", while the role is accountable for Renewal and exit advice and Vendor dependency advice. | Old: "Responsibility for guidance to Product Teams on choosing vendors, reviewing vendor performance and preparing renewals of the vendors each team manages itself." New: "Responsibility for guidance to Product Teams on choosing vendors, reviewing vendor performance, dependence on a vendor, and renewing or exiting (including a failing vendor and data-return terms) the vendors each team manages itself." |

No other findings: I consent to the rest.
