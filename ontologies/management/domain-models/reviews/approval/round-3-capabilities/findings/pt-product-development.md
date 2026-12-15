# pt-product-development: 33 capabilities, 2 flagged

| Id | Kind (1-5) | Source | Proposal |
| --- | --- | --- | --- |
| `pt:capability/post-incident-review` | 5 | Business Support graph has a capability with the same label, "Post-incident review" (`ontologies/business-support/knowledge-graph/graph.yaml`, security incidents in Security operations & incident response). Not a duplicate: this one reviews the product's own incidents in SRE (Product Team domain map, SRE scope). The shared name makes the two hard to tell apart. | Old name: "Post-incident review". New name: "Product post-incident review". Description unchanged. |
| `pt:capability/vendor-data-recovery` | 5 | Description says who acts ("Recovers ... the team is leaving") in a verb form unlike the rest, and does not say where the data goes. Scope: Product Team domain map, DevOps ("recovering data from a vendor the team leaves", Product Development 11). | Old: "Recovers the product's data from a vendor the team is leaving." New: "Recovering the product's data from a vendor that is being left, and bringing it back into the product or its backups." |

No other findings: I consent to the rest.
