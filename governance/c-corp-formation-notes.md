---
id: mgmt:governance/c-corp-formation-notes
status: draft
owner: Management Team (Governance)
---

# Delaware C corporation: formation notes

These notes keep the useful, non-personal points of a draft formation playbook (revision 2, 17 November 2026). The playbook was removed on 6 December 2026 because it held personal data: founders' names and each founder's shares. It was general guidance, not legal or tax advice. **Every point here is a draft** to confirm with corporate counsel and a tax advisor before anything is filed or signed. Figures are planning placeholders.

Where these notes and a recorded decision differ, the decision holds. The playbook used the name "Durion Solutions, Inc."; the company's name is **Durion Software Solutions** (decided 6 December 2026). The playbook assumed Durion would own all of the Positivity IP; **who owns it is not decided** and depends on decisions outside Durion.

## Why a C corporation (US federal)

- **Qualified small business stock (QSBS, Internal Revenue Code section 1202).** Stock issued at original issuance by a domestic C corporation under the gross-asset limit can qualify. On a later sale, part of the gain can be excluded from federal income tax.
- For stock issued after 4 July 2025, the playbook gave: a tiered exclusion (50% after 3 years, 75% after 4, 100% after 5); a per-issuer cap of the greater of $15M (inflation-indexed) or 10 times basis; and a $75M gross-asset ceiling. Confirm the current figures with a tax advisor.
- The holding period starts when founder shares are issued, so issuing them at formation starts the clock. An LLC cannot issue QSBS.
- **Watch item:** QSBS needs an active "qualified trade or business". Some service businesses, such as consulting, are excluded. Durion's mix of product revenue and managed-services and integration revenue needs a tax advisor's review (see founder intention I-6: products preferred, services allowed).

## Capital plan (planning placeholders)

- Founder equity is split **52/48**, with **four-year vesting and a one-year cliff** (decided 6 December 2026, Management domain map).
- An **employee equity pool of 15%** before the round is reserved, not granted. Options are granted only once people join, and only after a **409A valuation**, so the strike price complies with IRC section 409A.
- The plan assumed a **priced seed or Series A round of $3M at a $12M pre-money valuation**, with investors taking preferred stock (20% after the round).
- Other funding the playbook named: SC Research Authority (SCRA) grants and SC Launch, and AWS Activate credits. South Carolina registration alone does not unlock the higher Activate tier; that comes through an Activate Provider such as an affiliated venture firm or accelerator. Check current terms before relying on any amount.
- Managed services, hosting and integration revenue are also a source.

## Formation steps

1. **Incorporate in Delaware, then get the EIN.** File the certificate of incorporation. Authorize **common stock only** at formation (par $0.0001). Preferred stock is defined later in an amended and restated certificate when the priced round closes. Get the federal EIN online from the IRS right after filing; it is needed for the bank account, South Carolina registration and grant applications.
2. **Board consents and bylaws.** Elect the board, appoint officers and **choose a deadlock tie-break before filing**: a third, independent board seat; a chair's casting vote in the bylaws; or a founder-level deadlock procedure in a founders' agreement. A two-person board can deadlock. The holder of a majority of shares can replace directors, so the founder split is itself a control decision. Investors usually ask for a board seat. (Decided 6 December 2026: the C-suite needs tie-breakers, teams have none. The board's size is still open.)
3. **Issue founder stock and bring in founder IP.** Use restricted stock purchase agreements with vesting. A **vesting commencement date** earlier than issuance can credit work already done. Never backdate the issuance or the board consent. Each founder signs a **technology assignment agreement**, which brings pre-incorporation work into the company; a PIIA covers only later work. Each founder also signs a **PIIA** (proprietary information and inventions assignment) with no carve-outs for Durion's business.
4. **Secure any IP held by others before the priced round.** Use a written IP assignment covering code, trademarks with their goodwill (recorded with the USPTO if registered), the owner's warranties and further assurances. If the owner won't assign the IP, the fallback is an exclusive, perpetual, irrevocable, worldwide licence with rights to modify and sublicense. Investors check every repository's chain of title. Any consideration (equity, a warrant, a revenue share) would change the capital plan.
5. **File IRS 83(b) elections within 30 calendar days of issuing restricted stock.** This fixes each holder's tax value at the purchase price, before a priced round sets a higher value. Since July 2025 the IRS accepts them online (Form 15620); certified mail with return receipt is the conservative alternative. Keep proof of filing for due diligence.
6. **Adopt the equity incentive plan.** The board and the stockholders approve it, with the pool reserved and no grants until people join.
7. **Bank account and South Carolina registration.** Open the account with the EIN and deposit the founders' stock purchase funds. Register as a foreign corporation with the South Carolina Secretary of State: a Certificate of Authority application and Form CL-1 ($110 filing fee and $25 licence fee), with a Delaware certificate of good standing. Then apply to SCRA.

## Delaware franchise tax

The tax differs a great deal between the **authorized shares method** and the **assumed par value capital method**. With many authorized shares, the first can run to tens of thousands of dollars or more. With low gross assets, the second is near the statutory minimum (the playbook gave $400 a year). The playbook advised choosing the assumed par value capital method each year when filing the report, due 1 March, using gross assets from the federal return. Confirm with a tax advisor.

## Open items carried over

- Officer titles for the founder roles (CEO and CTO are the founder roles, decided 6 December 2026).
- The vesting commencement date.
- Who owns the Positivity IP, and on what terms (not decided).
- The chain of title for each repository, including third-party and open-source code to disclose.
- The board's size and its tie-break mechanism.
- How the first capital is raised: a lead investor for a priced round, or earlier pre-seed money such as grants or SAFEs.
- Whether the planned revenue mix keeps Durion a qualified trade or business for QSBS.
