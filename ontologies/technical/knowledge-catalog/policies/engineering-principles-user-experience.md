---
id: tech:catalog/policy/engineering-principles-user-experience
status: accepted
steward: tech:domain/architecture-standards
version: 1.0.0
supersedes:
graph_nodes:
- tech:policy/ep-ux-01
- tech:subdomain/design-systems-ux-practices
- tech:capability/accessibility-practice-guidance
- pt:subdomain/product-design-ux
- pt:capability/accessibility-design
- tech:policy/ep-ux-02
- tech:capability/design-system-maintenance
- pt:capability/user-experience-design
- tech:policy/ep-ux-03
- pt:capability/product-design-system-upkeep
- tech:policy/ep-ux-04
- tech:capability/standards-check-definition
- pt:capability/automated-testing
- pt:capability/usability-testing
- tech:policy/ep-ux-05
- tech:capability/design-method-guidance
- pt:capability/user-guide-and-help-content-authoring
- tech:policy/ep-ux-06
- tech:policy/ep-ux-07
- tech:capability/pattern-catalog-curation
- tech:policy/ep-ux-08
- tech:capability/reference-architecture-publication
- pt:subdomain/product-engineering
- tech:policy/ep-ux-09
- tech:policy/ep-ux-10
- tech:policy/ep-ux-11
- tech:policy/ep-ux-12
- tech:capability/security-policy-incorporation
- tech:policy/ep-ux-13
- tech:policy/ep-ux-14
- tech:policy/ep-ux-15
rule_kind: application-policy
sources:
- ontologies/management/domain-models/domain-map.md
- ontologies/technical/domain-models/domain-map.md
- ontologies/technical/domain-models/reviews/engineering-principles/principles-user-experience.md
- ontologies/technical/domain-models/reviews/engineering-principles/standards-review/OUTCOME.md
---

# Engineering principles: user experience and front ends

Approved standard, version 1 (The Board, 15 December 2026). Each rule below is one engineering principle, with its graph node `tech:policy/ep-ux-<nn>`.

These principles say how a product's screens, apps and messages should behave for the people who use them, whatever technology builds them. They are approved standards, drafted by the Design systems & UX practices subdomain (The Board, 15 December 2026; Management domain map, Decisions from review), and bind under the conditions recorded with that decision.

A few terms used below. A **screen** is any view a person uses, on a computer or a phone. A **read** is a request that fetches data to show; a **command** is a request that changes data. **Assistive technology** means tools such as screen readers and switch controls. A **design token** is a named value (a colour, a size, a spacing) kept once in a design system and used everywhere instead of a raw value. A **customer** is one organization a product serves, whose data is kept apart from every other customer's.

## Statement

**General clause.** Legal obligations, legal holds, Business Support's security and privacy policies, and Durion's own accounting policies for its books and financial statements prevail over these rules. No rule allows a risk above the risk appetite the board of directors has approved, and each exception that leaves a risk is reported to Enterprise risk.

**Start date and transition.**
- The outcome a rule states binds from the start date, 15 December 2026, and a team meets it its own way.
- Where a rule asks a team to use a Technical Team deliverable that is not yet published, that use binds from the deliverable's publication.
- The transition never excuses a gap in a legal duty or a Business Support policy duty.
- Parts already built when the rules were approved are brought into line by a dated plan in the team's own backlog. A gap the plan lists is not a breach before the plan's date. Standards is told of the plan and does not approve it.

**Publication.** This set is published as version 1 through standards publication and versioning. A change to one rule makes a new version.

## The rules

### EP-UX-01 Meet one published accessibility level, everywhere

**Principle.** Every screen a person can use meets the Web Content Accessibility Guidelines (WCAG) 2.2 at level AA, and a change never makes an existing screen less accessible than it was.
**Why.** Without one target, each team reads "accessible" differently, screens behave inconsistently for disabled users, and the gaps surface late, when they are expensive to fix and may be legal exposure.
**Technical Team.** Keep the approved level current: when WCAG is revised, propose the new version to Standards, which approves it before it binds. Publish reusable patterns that already meet it. Which US and Canadian accessibility laws apply stays a legal question.
**Product Teams.** Build every new and changed screen to the level, including shared parts such as navigation and menus, and fix shared components rather than patching one page.
**Applies to.** `tech:subdomain/design-systems-ux-practices`, `tech:capability/accessibility-practice-guidance`, `pt:subdomain/product-design-ux`, `pt:capability/accessibility-design`.

### EP-UX-02 Everyone can operate every screen

**Principle.** Every action works by keyboard alone and without dragging; focus is always visible, never trapped, and moved on purpose when the control that had it disappears; and no information is carried only by colour, only by a hover hint, or only by a gesture.
**Why.** People who cannot use a mouse, or who use assistive technology, are otherwise locked out of whole tasks, and a lost or invisible focus leaves them with no idea where they are.
**Technical Team.** Prefer the platform's own controls and publish patterns for the hard cases (dialogs, tabs, lists of actions, drag and drop with a keyboard route, live status messages), with how each one names itself to assistive technology.
**Product Teams.** Use native controls before custom ones; give every control a name that starts with its visible label and names its target; decide where focus goes after each action that removes, replaces or disables a control.
**Applies to.** `tech:capability/accessibility-practice-guidance`, `tech:capability/design-system-maintenance`, `pt:capability/accessibility-design`, `pt:capability/user-experience-design`.

### EP-UX-03 Meaningful text is readable in every theme and state, through checked design tokens

**Principle.** Any text that carries meaning meets the approved contrast minimum in every theme and every state (normal, hover, focus, disabled, error), and its colours come from the product's design-token pairs, each checked for contrast, never from values invented on one screen.
**Why.** Low contrast makes status, errors and labels unreadable for people with low vision or in bright light, and colours picked one screen at a time drift away from what was checked.
**Technical Team.** Keep a shared design system's tokens in one machine-readable source with foreground and background pairs already checked, offer it for products to adopt, and offer a check that fails when a token pair falls below the contrast minimum or a product's adopted copy drifts from its source.
**Product Teams.** Take colours from the product's design-system tokens, with each foreground and background pair checked for contrast. Include the token pairs in design hand-over, use the tokens in code, and show contrast evidence for new or changed text before a story is done. Offer useful new pairs back to the Technical Team's shared source.
**Applies to.** `tech:capability/design-system-maintenance`, `pt:capability/product-design-system-upkeep`, `pt:capability/accessibility-design`.

### EP-UX-04 Accessibility is proven before a change is done

**Principle.** A change to a screen is not done until automated scans pass, a keyboard-only pass has been made, and the behaviour scanners cannot see (where focus lands, what each control is called, what is announced) is proven by automated tests; a manual check is recorded as done only by the person who did it.
**Why.** Scanners miss most focus and naming faults, and a release gate that trusts unrun manual checks gives false confidence.
**Technical Team.** Provide the scanning tooling, test helpers that compute accessible names and focus the way assistive technology does, and a review checklist. Work with Delivery Practices & Tooling on where the checks sit in pipelines.
**Product Teams.** Put accessibility acceptance criteria in each story, run the gates, and block a release on an unresolved critical accessibility defect.
**Applies to.** `tech:capability/accessibility-practice-guidance`, `tech:capability/standards-check-definition`, `pt:capability/automated-testing`, `pt:capability/usability-testing`.

### EP-UX-05 Words live outside the code and are written for every language

**Principle.** All text a person sees comes from translation resources under stable, named keys; sentences are built from whole messages with placeholders and plural rules, never by joining fragments; language is chosen in a fixed order (the person's choice, then the device's, then the product default); and layouts are made to work in right-to-left scripts before a product ships its first right-to-left language.
**Why.** Text written into code cannot be translated, joined fragments are ungrammatical in most languages, and a missing translation shows people raw keys.
**Technical Team.** Publish the key-naming convention, message format and fallback order, and tooling that finds missing keys and runs pseudo-translation to expose overflow and truncation.
**Product Teams.** Keep the source language complete before merging, treat a key as part of the product's contract (renaming one needs coordination), and ship only languages with no missing text.
**Applies to.** `tech:subdomain/design-systems-ux-practices`, `tech:capability/design-method-guidance`, `pt:capability/user-experience-design`, `pt:capability/user-guide-and-help-content-authoring`.

### EP-UX-06 Dates, times and numbers follow the person's locale and calendar

**Principle.** Show dates, times, numbers and money with the locale's own formatting rules; store and send moments in one canonical form; treat a date with no time as a calendar day, never as a moment; do day arithmetic by the calendar, not by subtracting fixed hours; and refresh "today" while a screen stays open.
**Why.** Hand-made formats are wrong in other locales, and treating a calendar day as a moment shows or checks the wrong day for everyone in another time zone or across a daylight-saving change.
**Technical Team.** Provide formatting helpers and a pattern for calendar-day values, and a test helper that derives "today" from an injected clock.
**Product Teams.** Use the helpers, never compare a calendar day with a moment, and write tests that never depend on today's real date, so they do not expire.
**Applies to.** `tech:capability/design-method-guidance`, `pt:capability/user-experience-design`, `pt:capability/automated-testing`.

### EP-UX-07 A failure is always shown, announced and recoverable

**Principle.** A failed read or command is never swallowed: a failure that leaves nothing valid to show replaces the content with an error state, and a command refused while the shown data stays valid is reported in one status area that assistive technology announces, after re-reading the data so the screen never shows what the server has contradicted. Messages use the product's own words, never raw technical detail, and offer a way on (try again, cancel, or proceed with a warning).
**Why.** A failure the screen does not show leaves people believing their change was saved, and an error message that appears only visually is lost to screen-reader users.
**Technical Team.** Publish one page-state pattern (loading, empty, ready, error) and one command-outcome pattern, with the tests each needs.
**Product Teams.** Use one of the two patterns for every command, test each failure path for the message and the resulting state, and stop polling a resource that refuses permission until a later load succeeds.
**Applies to.** `tech:capability/pattern-catalog-curation`, `tech:capability/design-method-guidance`, `pt:capability/user-experience-design`, `pt:capability/automated-testing`.

### EP-UX-08 A screen applies only the answer to the question it still asks

**Principle.** Each answer is tied to the request that asked for it; a screen discards an answer that a newer request has replaced, never lets controls act on data for a different selection than the one on screen, settles every promise a change made (a pending lock, an undo offer, where focus goes) whichever read finishes, and clears everything when the signed-in person or customer changes.
**Why.** Slow answers arriving out of order paint wrong data, let a person act on the wrong record, or leave a control locked for good.
**Technical Team.** Publish a reference pattern for request ordering and for settling obligations, and a test technique that resolves requests out of order to prove each guard.
**Product Teams.** Apply the pattern wherever a screen loads more than once or has more than one source, and prove each guard with a test that fails without it (EP-OPS-08).
**Applies to.** `tech:capability/pattern-catalog-curation`, `tech:capability/reference-architecture-publication`, `pt:subdomain/product-engineering`, `pt:capability/automated-testing`.

### EP-UX-09 A screen says only what it knows

**Principle.** A read that can fail reports its outcome with its data, so a screen can tell "not loaded yet", "failed", "answered empty" and "withheld from you" apart; a failed re-read keeps the last good data but never uses it to allow a change; each message names only a cause that is true; an unknown value is shown as unknown, never as zero; and internal identifiers never appear as labels.
**Why.** When an outage looks like an empty answer, screens tell people false things ("nobody is available", "nothing to do") and they act on them.
**Technical Team.** Include outcome-carrying reads and truthful placeholder copy in the page patterns, and a test approach that checks what each message claims in the real language files.
**Product Teams.** Give every placeholder one true cause, re-read its wording whenever a new cause can reach it, and test one case per outcome. This is the screen's layer; the server's is EP-ARC-12 and the answer code for "not here yet" is EP-OPS-03.
**Applies to.** `tech:capability/pattern-catalog-curation`, `pt:capability/user-experience-design`, `pt:capability/user-guide-and-help-content-authoring`.

### EP-UX-10 Navigation is predictable and keeps people's work

**Principle.** Every record and view has a stable address a person can bookmark and share; moving within a product never reloads it or loses what the person typed; back returns where they came from; links go somewhere and buttons do something; after creating a record the person lands on it with a confirmation; and leaving unsaved changes asks first.
**Why.** Ad hoc navigation makes products feel unreliable, breaks the back button and sharing, and throws away people's unsaved work.
**Technical Team.** Publish navigation patterns (address shapes, trails showing where you are, back behaviour, the after-create flow, the unsaved-changes warning) in the design system.
**Product Teams.** Follow the patterns and choose a link or a button by what it does; open links to other sites in a way that cannot control the product's page.
**Applies to.** `tech:capability/design-system-maintenance`, `tech:capability/design-method-guidance`, `pt:capability/user-experience-design`.

### EP-UX-11 When the product suspects a mistake, it explains and lets the person decide

**Principle.** When a product finds a likely mistake, such as a record that may already exist, it shows the candidates and why they match, lets the person choose (combine, go ahead anyway, or go back with their input kept), asks for confirmation before anything permanent, records the choice and its reason, and never combines or discards records on its own. Linking a record to a match under a published tiered rule (EP-DOM-11) is not combining; merging or discarding records always needs a person.
**Why.** Silent automatic action removes people's control and leaves no trail; a check people can ignore lets the mistakes through.
**Technical Team.** Offer the decision pattern (candidates, reasons, choices, confirmation) and its behaviour when the check is slow or unavailable: the person may go on, with a warning.
**Product Teams.** Run the check before the change is final, keep a queue of suspected mistakes found later for a person to decide, and keep a record of every decision.
**Applies to.** `tech:capability/design-method-guidance`, `pt:capability/user-experience-design`.

### EP-UX-12 Treat what a product shows, and what it keeps on a device, as untrusted

**Principle.** Content from an AI model, another system or another user is never turned into page markup; every web address in it passes one shared check (cleaned first, then allowed only if safe) or is shown as plain text; files built from it are made safe for spreadsheets; and data kept on a person's device is filed under both the customer and the person, checked field by field when read, and kept within a size limit. Data kept on a device never includes a revealed value or a value in the most sensitive class (EP-SEC-13), and is unreachable after sign-out.
**Why.** Untrusted content can carry attacks into the page or into a downloaded file, and device storage keyed to the person alone leaks one customer's data to another.
**Technical Team.** Provide one rendering approach and one address check that every product reuses, and tests for each rejected kind of address. Business Support's security and privacy policies bind as they are.
**Product Teams.** Use the shared checks, or the team's own checks if they pass the same tests, and test that switching customer or person makes earlier data unreachable.
**Applies to.** `tech:capability/security-policy-incorporation`, `tech:capability/pattern-catalog-curation`, `bss:subdomain/security-policy-risk`, `bss:subdomain/privacy-data-protection`, `pt:subdomain/product-engineering`.

### EP-UX-13 Design for where and how people work, from one design system

**Principle.** When people use a product in a different setting (on a phone, one-handed, outdoors), give them an experience built for that setting rather than a squeezed desktop, built on the product's own one design system with a documented addition for the new setting and the same conventions; and when a device reads something for the person (text, a code, speech), show the result for them to confirm or correct before it is used, and keep no more than the result.
**Why.** A desktop layout shrunk onto a phone is hard to use where the work happens, a second design language splits the product, and unchecked machine readings put wrong data into records.
**Technical Team.** Keep the shared design system one source with addenda for settings such as mobile, for products to adopt, and publish patterns for device input with confirmation.
**Product Teams.** Start from the person's real setting in design and research, ship only the screens that setting needs, and prefer processing on the device when it keeps personal data off the network. Build every setting on the product's one design system, with a documented addition for the new setting. An unconfirmed machine reading is not yet a fact (EP-DOM-10).
**Applies to.** `tech:capability/design-system-maintenance`, `tech:capability/design-method-guidance`, `pt:capability/user-experience-design`, `pt:capability/product-design-system-upkeep`, `pt:capability/usability-testing`.

### EP-UX-14 Core work carries on without a connection and is never silently lost

**Principle.** Where people must keep working without a connection, the product says which tasks work offline, keeps each change on the device with when it happened and a one-time key, sends the changes in order when the connection returns so that none is applied twice, and tells the person about any change the server refused, keeping what they entered. Tasks that need the server's answer say so plainly and offer to try again.
**Why.** Work done out of coverage is otherwise lost or doubled, and people stop trusting the product.
**Technical Team.** Publish an offline-queue reference pattern built on the agreed rule for safely repeating a request, and its tests.
**Product Teams.** Decide with their users which tasks must work offline, show what is still waiting to send, and agree with their server side how long it accepts late changes.
**Applies to.** `tech:capability/reference-architecture-publication`, `tech:capability/pattern-catalog-curation`, `pt:capability/user-experience-design`, `pt:subdomain/product-engineering`.

### EP-UX-15 Notifications reveal nothing to a bystander and lose nothing if missed

**Principle.** A notification sent to a device carries only its kind and the references needed to open the right screen; its visible words come from the app in the person's language and say nothing personal; it goes only to the person signed in on that device, stays quiet outside their working time unless it is essential, and is best effort, because the app refreshes when opened.
**Why.** Notification text shows on locked screens and passes through outside delivery services, so personal details in it leak; and a design that depends on every notification arriving fails when one does not.
**Technical Team.** Publish a notification pattern: what a notification may contain, how a device address is registered and removed at sign-out, and how a missed notification is recovered.
**Product Teams.** Treat a device's notification address as personal data, in the class Business Support's data classification gives it (until the classification policy is written, as personal data), remove it on sign-out or when the delivery service says it is no longer valid, and never let one device address reach two people.
**Applies to.** `tech:capability/design-method-guidance`, `pt:capability/user-experience-design`, `bss:subdomain/privacy-data-protection`.

## Where it comes from

The principles were drawn from architecture decision records of a product Durion's founders built, kept as general lessons without naming any technology (Technical domain map, "How do Positivity's architecture decision records (ADRs) become part of this ontology?"). The Management agents agreed them as standards in three consent rounds, with the changes listed in [`OUTCOME.md`](../../domain-models/reviews/engineering-principles/standards-review/OUTCOME.md); the CTO agent agreed; The Board approved them on 15 December 2026 (Management domain map, "Are the engineering principles approved as standards?"). The working file is [`principles-user-experience.md`](../../domain-models/reviews/engineering-principles/principles-user-experience.md).

## Standing of this entry

Accepted: an approved standard Durion chose for itself (an application policy, not an external constraint). It binds the Technical Team and Product Teams under the conditions above. A capability, subdomain or domain named in a rule's "Applies to" is `governed_by` that rule in the graph, except Business Support's own nodes, whose security and privacy policies prevail and which are named in the text only.

## Not settled by this rule


1. **Data classification.** Settled (The Board, 15 December 2026): the classes are Public, Internal, Confidential and Restricted, with card data outside the scale. Until Data Management & Security publishes them in its data classification policy, the fallback each principle states applies (EP-UX-12 and EP-UX-15).
2. **Shared design tokens as a standard.** EP-UX-03 now asks each product for checked token pairs from its own design system. If Standards later approves shared tokens as a standard, the Product Teams line can require taking colours from the shared source (Product Development's condition in its check). Park this in the Technical domain map's open questions.
