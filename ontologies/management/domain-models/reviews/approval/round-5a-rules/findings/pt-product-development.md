# pt-product-development: round 5a findings

## Stewards

| Rule id | Steward role |
| --- | --- |
| pt:catalog/policy/team-designs-its-own-product | pt:role/product-designer |
| pt:catalog/policy/team-handles-customer-data-loss-without-a-breach | pt:role/site-reliability-engineer |
| pt:catalog/policy/team-keeps-its-own-product-development-sandboxes | pt:role/site-reliability-engineer |
| pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent | pt:role/site-reliability-engineer |
| pt:catalog/policy/team-records-the-components-its-product-ships | pt:role/product-engineer |

## Findings

| Rule id | Kind (1-6) | Source | Proposal |
| --- | --- | --- | --- |
| pt:catalog/policy/team-designs-its-own-product | 2 | Statement 1 ("keeping the product's own design system"); accepted capability `pt:capability/product-design-system-upkeep` in Product design & UX (`capability-map.md` line 37) | Proposal: add `pt:capability/product-design-system-upkeep` to `graph_nodes` and a link to `../capabilities/product-design-system-upkeep.md` under "Governs". |
| pt:catalog/policy/team-designs-its-own-product | 4 | Statement 3 uses context-mapping jargon | Proposal. Old: "they reach the team as an open host service, adopted by demonstrated value, not as an approval the team must obtain." New: "they are offered to the team as a published service, which the team adopts for its demonstrated value; the team needs no approval to use them or not." |
| pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent | 5 | `decisions-steward-survey.md` R-35 (pt3-075): the Product engineer agrees an agent's return after a halt; Product Development 5: a halted agent returns to full service only after its rule is corrected and the tools released, and may run restricted meanwhile | Proposal. Old: "When the agent is halted automatically, and who agrees that it may return to service after a halt (gap, `pt:journey/ai-agent-misbehaviour`, stage 5)." New: "When the agent is halted automatically (gap, `pt:journey/ai-agent-misbehaviour`, stage 5). Its return after a halt is settled elsewhere (Product Team decisions, Product Development 5 and R-35)." |
| pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent | 5 | `decisions-steward-survey.md` R-26 (mgmt3-103): the Work coordinator sends the AI-agent risk report, with SRE contributing | Proposal. Old: "What an agent risk report contains, how often it is made, and which role makes it." New: "What an agent risk report contains and how often it is made (the role that sends it is settled by R-26)." |
| pt:catalog/policy/team-keeps-its-own-product-development-sandboxes | 5 | `decisions-steward-survey.md` Product Development 15: SRE's sandboxes receive synthetic or masked data only; anything else needs an exception in Security policy & risk | Proposal. Old: "Which data may enter a sandbox, in particular production or customer data. The journey map records the gap (...); those rules would come from Business Support's security and privacy policies, and none is stated." New: "How data is masked or made synthetic. That only synthetic or masked data enters a sandbox, and that anything else needs an exception from Business Support's Security policy & risk, is settled (Product Team decisions, Product Development 15)." |
| pt:catalog/policy/team-keeps-its-own-product-development-sandboxes | 5 | `decisions-steward-survey.md` pt3-034: a Technical Team validation run may use the team's sandbox at the team's own choice, with no gate (guarantee 7 of `sandbox-environment-provisioning`) | Proposal: remove the bullet "Who may use a team's sandbox from outside the team, for example a Technical Team validation (open in the Technical Team's policy)." or replace it with "A Technical Team validation may use the team's sandbox at the team's choice (pt3-034); any other use from outside the team is not covered." |
| pt:catalog/policy/team-records-the-components-its-product-ships | 5 | `decisions-steward-survey.md` pt3-047 (retired: both rows drawn); Product Team `context-map.md` line 347, "Product engineering \| Dependency-watch findings and shipped-component inventory \| Out to the Business Support Team" | Proposal. Old: "Who outside the team may read the record: the graph has Security operations & incident response use it to find products affected by a vulnerability, and no context-map row carries it there." New: "Who outside the team may read the record beyond the two context-map rows that carry it out to Business Support and to the Technical Team." |
| pt:catalog/policy/team-records-the-components-its-product-ships | 4 | `decisions-steward-survey.md` Finance other 18: each Product Team records the AI models its product depends on with the components it ships | Proposal. Add to Statement 1, after "ships": " , including the AI models it depends on (Finance other 18)." Needs no new decision; it brings the wording in line with the recorded one. |

No other findings: I consent to the rest.
