---
id: mgmt:review/open-register-2-confirm-round-2-bss-marketing-analytics-enablement
status: draft
owner: bss-marketing-analytics-enablement
---

# Round 2: bss-marketing-analytics-enablement (Marketing methods & training; Business analytics methods & training)

Items listed for this agent in `ROUND-2.md`: Q-067, Q-097, Q-106. No objection on any of them. Q-099 (B) stays for The Board; my reading stands as given in `../bss-marketing-analytics-enablement.md`, Open points 2.

## Q-067: Business Support edges for the vendor-check move

**Can live with** the candidate wording, including its condition that nothing is applied until Q-100 is agreed.

My side only: in `bss:journey/external-programme-adoption` (`ontologies/business-support/knowledge-graph/graph.yaml` line 4034), stage 2 "Contract with the provider" is where an outside training provider's security check is carried out (the stage already names `bss:role/vendor-security-liaison`). Keeping the existing `uses` edge to `bss:capability/vendor-security-requirements-guidance` and adding a `uses` edge to `bss:capability/vendor-security-requirements` at the same stage, 2, is right for this journey. The check stays before the contract, and stage 1 (search for a provider and programme) needs no check edge.

## Q-097: obligations register for Marketing methods & training

**Can live with** option (a) as the candidate wording states it: a new row Compliance to Marketing methods & training, with the obligations register read directly, and `marketing-compliance-guidance` consuming `mgmt:event/obligations-register-publication/register-version-published`.

On the two wordings: they are the two sides of one link, so I can live with **both, each in its own team's map**: the Business Support wording ("Marketing methods & training | The published obligations register (marketing, advertising, consent and privacy obligations), read directly from Compliance | Into Business Support") in the Business Support context map, and `mgmt-risk-compliance`'s wording in the Management context map. If round 2 must pick one text for both maps, I can live with either one. My earlier note still holds: this answer covers only the Marketing methods & training part of `bss.undecided.obligation-view-handover-message`; narrowing or retiring the code for the other subdomains it names is for their owners.

## Q-106: Marketing & Analytics Enablement 6 and legal awareness training

**Can live with** the candidate wording: no, it is not an extension of Marketing & Analytics Enablement 6. `bss-legal`'s own row for `bss:capability/legal-awareness-training` (a count per team and session, held in Regulatory & compliance advisory, no named participants) is Legal's choice. I have no objection, provided it is recorded as its own decision naming Legal's capability.
