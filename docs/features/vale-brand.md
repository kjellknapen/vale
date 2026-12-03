# Vale brand skill

The maintained source is [skills/vale-brand/SKILL.md](../../skills/vale-brand/SKILL.md). Its global Cairn library copy is `library/skills/vale-brand/` in the Cairn repository, retrievable as `skill:vale-brand` from any project. The skill is intentionally kept outside automatic skill-discovery directories; request it through Cairn rather than duplicating it into every app repository.

## Usage

Ask the agent to retrieve `skill:vale-brand` through Cairn and follow the relevant references. Examples:

- **new**: “Use Vale brand new for a local backup manager.” Creates a minimal project, proposes a purpose-based working identity, and makes a first standalone design HTML in the Vale repository's `brand-guide/<Name>.html`.
- **validate**: “Use Vale brand validate on this app and fix violations.” Checks shared rules and applicable app patterns, fixes evidenced issues, and reports remaining findings and inspection limits. Add **report-only** for a review without edits.
- **design**: “Use Vale brand design for Rill's empty queue.” Designs a screen or flow using the existing app's identity, without creating another project.
- **name**: “Use Vale brand name for an API schema comparison tool.” Produces a short naming shortlist and recommendation without changing files.

These are skill modes expressed in natural language, not installed shell commands. A `$vale-brand` invocation requires a separately installed local skill; Cairn retrieval is the supported shared-library path here.

## Source and rule strength

The skill is based on `brand-guide/Main.dc.html` (SPEC 01 / V1.1) and all five app boards: Cairn, Rill, Strata, Cove notch, and Cove board. It covers the shared palette, type roles, grid, chamfers, borders, wordmark square, canonical SVG marks, component patterns, and app-specific compositions. The naming reference explicitly distinguishes inferred landscape conventions from written brand rules.

The source manifest records the six input hashes and review date. The skill separates explicit shared rules, observed app patterns, and recommendations. Validation preserves demonstrated exceptions such as Cove's rounded notch, reversed text on dark surfaces, and compact controls. It preserves behavior and accessibility rather than copying static export markup as production UI.

New sibling names, marks, and colors remain provisional until adopted. Name availability is not checked unless requested or needed. Responsive and interactive behavior cannot be certified from a screenshot or source-only review.

## Maintenance and distribution

Edit the Vale source skill and its references together when the brand guide changes. Recheck the relevant HTML, update the source manifest hashes and review date, validate the skill, then copy the skill directory into Cairn's `library/skills/vale-brand/`. Preserve the existing `sources.json` import provenance when updating an existing import; on first import record the global scope, original source, import date, and entrypoint SHA-256.

Imports are snapshots, not symlinks or automatic synchronization. Cairn's running retrieval service normally refreshes library changes. When it is stopped, run its native CLI `index --root <cairn-repository>`. Verify `search` and `read` for the entrypoint and selected reference IDs after publishing; an on-disk copy alone is not proof of retrieval.

Markdown references are separately retrievable as `resource:vale-brand/references/visual-system.md`, `app-patterns.md`, `naming.md`, and `marks.md` under the same prefix; the source manifest uses `resource:vale-brand/references/source-manifest.json`. Read paginated results to completion. The bundled references carry the working rules and vector geometry, so other projects can use the skill without opening the Vale checkout. Creating a new family design board still needs the actual Vale guide destination.

## Validation

The initial package passed the skill-creator validator, relative-reference checks, six source-hash checks, and exact comparison of the five SVG mark geometries against Main. A disposable Cairn library verified indexing, global/project-scoped discovery, and complete reads of the skill and all five resources. The published copy was compared with the source, and connected Cairn retrieval verified discovery and cross-project reads. No application was generated or audited as part of creating this skill; production behavior and rendered app compliance remain checks for actual uses of its modes.
