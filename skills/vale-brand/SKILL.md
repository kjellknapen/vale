---
name: vale-brand
description: Create, name, design, or validate Vale-family apps using the shared brand system and the Cairn, Rill, Strata, and Cove design patterns. Use for Vale branding, sub-brand identity, interface styling, and brand compliance fixes across projects.
---

# Vale brand

Build technical tools with quiet precision. Vale is the umbrella; its apps share type, grid, geometry, and components while retaining their own purpose, mark, and signal color.

Read [the visual system](references/visual-system.md) for every design or validation task. Read [app patterns](references/app-patterns.md) for the applicable product, [naming](references/naming.md) when choosing names or writing copy, and [marks](references/marks.md) when using or making an identity. These references work without access to the Vale repository.

In Cairn, load relative references as `resource:vale-brand/references/<filename>`, for example `resource:vale-brand/references/visual-system.md`. Follow `nextOffset` with `provenance.version` until the selected resource is complete. Do not treat a search excerpt as the complete rules.

## Source authority

The source is Vale's `brand-guide/Main.dc.html`, supplemented by all five app boards. [The manifest](references/source-manifest.json) records the source files and their hashes. When the current Vale checkout is available, check the relevant boards for changes before relying on this snapshot. Report newer conflicting guidance and update the reference only when maintaining this skill is part of the task. Do not silently import a project's visual drift into the family rules.

Distinguish explicit shared rules, observed app patterns, and inferred guidance. Naming and new-brand recommendations are inferred; the boards do not contain a formal naming policy. An exception demonstrated in an app board is valid in that context, not a universal replacement for the shared rule. Preserve intentional native platform behavior and accessibility.

## Modes

Infer the mode from the request; these are natural-language options, not executable CLI flags. Follow the user's supplied name, stack, scope, and destination. Use existing components and tokens before adding styles. A request to apply Vale styling to a screen does not authorize renaming the product or reorganizing its architecture.

### `new <use case>`

Create the smallest useful new Vale-family project and its first design.

1. Identify the core job and audience from the request and repository. Use a supplied name; otherwise apply the naming reference, briefly compare a few candidates, and select a provisional working name with a purpose-based rationale. Check the existing family for collisions. Do not claim trademark, domain, or package availability without checking it.
2. Assign an existing app its established identity. For a genuinely new sibling, propose a distinct landscape metaphor, simple monochrome mark, and one provisional signal; do not present the proposal as an established family member. Do not borrow another sibling's color as the new permanent identity.
3. Use the existing stack or requested platform. In an empty project with no stack requirement, start with plain HTML/CSS and only the interaction needed for the core job. Keep native projects native. Build the first useful screen rather than an unrelated marketing page.
4. Create a standalone, responsive first-design HTML in the **Vale repository's** `brand-guide/<Name>.html`. Resolve the Vale checkout from the current workspace or known sibling repositories; if it cannot be located, ask for that destination while continuing independent project work. Do not create a second Vale guide inside the app repository. Never overwrite an existing board without checking it. Standard HTML needs no exported `_runtime`, `<x-dc>`, or `<helmet>` wrappers. Leave the existing export canvas unchanged unless asked to register the board there.
5. Show realistic task data, meaningful primary action, and a relevant empty/error state where needed. Label mock data and prototype-only actions. Record the provisional identity and design link using the project's documentation convention. Keep proposed identities out of the canonical family registry until adopted by the user.
6. Validate the result against the references and inspect the rendered HTML at desktop and narrow widths when browser tools are available. Report the artifacts, working behavior, provisional decisions, and unverified checks.

### `validate [target] [report-only]`

Check an existing app or design and fix evidenced violations. `report-only` leaves files unchanged.

- Establish the app and inspected screens/states. Read shared tokens, fonts, components, and their callers before editing. Inspect the running design when possible; screenshots alone cannot prove interaction or responsive behavior.
- Check palette and contrast pairings, type roles, grid and geometry, wordmark and mark, component treatment, information hierarchy, copy, and applicable app patterns. Separate **shared-rule violations**, **app-pattern drift**, and **recommendations**. Cite the reference and the affected file/component for each finding. A proposed naming convention or a single board dimension is not a mandatory rule.
- Fix clear shared-rule violations and unintended app drift at the shared token/component where possible, covering affected consumers and states. Preserve existing actions, validation, native controls, and user data. Do not rewrite an app merely to match the board's sample content or fixed artboard dimensions. Keep uncertain identity/product changes as recommendations.
- Check hover, focus, selected, disabled, empty, loading, error, and dark states that the change touches. Use readable labels and keyboard access; do not encode state in color alone. Verify layouts at desktop and narrow widths, plus any relevant native surface. Run checks appropriate to the changed behavior and document design changes.
- Report what was fixed, what remains, and what was not inspected. State a scoped result such as “checked these screens”; do not claim whole-app compliance from one screenshot or source-only inspection.

### `design <screen or flow>`

Create or adapt a screen for an existing Vale-family app. Reuse its identity, shared components, and applicable board composition. Implement in the requested app, or produce a standalone design HTML when asked for a prototype. Preserve the requested destination; use the Vale guide for family design boards. Apply the same validation as `new` without scaffolding or renaming the project.

### `name <use case>`

Use the naming reference to offer a small shortlist and a recommendation, explaining the tool-to-landscape metaphor. Distinguish a working name from a verified available name. Make no repository changes unless requested.

## Examples

- “Use Vale brand new for a local backup manager.”
- “Use Vale brand validate on Strata's query screen and fix violations.”
- “Use Vale brand validate report-only on the current app.”
- “Use Vale brand design for Rill's empty download queue.”
- “Use Vale brand name for a tool that compares API schemas.”
