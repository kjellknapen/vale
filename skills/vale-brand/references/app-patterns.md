# App patterns and contextual exceptions

Observed in all app HTML boards on 2026-12-03. Use these to preserve each app's character when implementing a comparable screen. They are stronger evidence for those surfaces than generic design preferences, but they do not require every future screen to copy the same layout or functionality.

## Vale — umbrella

Main shows Vale in Ink, with a valley-shaped mark above a baseline. Its job is the common ground: type, grid, color, and components. The family board can display the four app signals together; Vale's own identity remains Ink. Avoid assigning the umbrella Cairn orange just because Cairn appears first.

## Cairn — agent harness

`Cairn.dc.html`: orange `#FF6A2B`, stacked chamfered slabs.

- A narrow Ink navigation rail, an orange task/progress panel, and a Concrete-grid technical log form three clear zones.
- The task panel pairs an Inter/Mono context label and Chakra task heading with an oversized current step, total steps/run identifier, and budget bar. Large numerals encode real progress.
- Bone, hairline-bordered log rows carry a circular step number, readable action, and quiet Mono tool/result metadata. Orange distinguishes the active step.
- An orange checkpoint panel has a 16px lower-right cut and an explicit approval action. A message input and Send button sit at the bottom of the work area.

Preserve the hierarchy between task, progress, event log, and checkpoint. A design of an approval state should identify the pending action clearly; do not make a branded button execute approval automatically.

## Rill — download manager

`Rill.dc.html`: yellow `#FFD43B`, one angular channel mark.

- A yellow grid canvas carries the header and large transfer-rate display, with a compact throughput line graphic.
- Three adjoining Bone metric cells show Active, Queued, and ETA. A URL input sits beside Add download.
- Download rows align the natural-case filename and hatched progress track with file size, current rate, and an individual row action. Rows use Bone, Ink borders, and quiet Mono measurements.
- The Rill wordmark's terminal square is **Ink on the yellow ground**; it must not disappear as yellow-on-yellow.

Preserve per-download progress and measurement alignment. Do not replace the core download list with generic marketing cards or alter the case of filenames.

## Strata — database manager

`Strata.dc.html`: mint `#B8D8C2`, three offset horizontal layers.

- A dark outer frame surrounds a 16px-rounded window interior. A Bone top bar aligns identity, Tables/Query/Schema/Backups, environment context, and Run query.
- A mint grid ground supports a large context heading, compact object navigator, Bone SQL editor and result table, then adjoining query-stat cells.
- SQL keywords use mint highlighting; query source and result values keep natural case. Quiet `#C9C8C4` row separators reduce table noise while structural borders stay Ink.
- Rows, Scanned, and Latency remain secondary metrics with units, aligned below the query results.

Preserve the dense workspace and environment context. Use real table semantics and readable code; do not turn data tables into oversized cards or style identifiers into uppercase.

## Cove — notch and board, one identity

Both `Cove.dc.html` and `CoveBoard.dc.html`: bay `#9CC9FF`, a notched screen and ticket-slot mark. The board is a second surface of Cove, not another sub-brand.

### Notch

- An Ink shell attaches to the screen top, with 24px lower corner radii. Dark `#262626` cards carry individual requests; this hardware-shaped shell is an intentional geometry exception.
- Header identity and waiting count lead into source harness, run/ID and age, task title, explanation, inline actions, and a jump back to the originating harness.
- Primary signal-filled buttons have Ink text. Neutral secondary buttons are `#3A3A3A` with light text. Signal-colored metadata and links on dark surfaces are demonstrated and valid.
- Compact buttons are 36px in the board, rather than the shared 44px. Keep real hit targets accessible for the platform instead of treating 36px as a required maximum.
- Chat remains in the originating harness. Cove surfaces the request, inline choices, and return link rather than duplicating the chat UI.

### Board

- Ink masthead with a light wordmark, bay icon/square, Board/Inbox/Harnesses navigation, and a Local only badge.
- Concrete grid, large Board_ heading, source filters, and Waiting/Running/Done columns.
- Column counts and flat Bone tickets show source tags, identifiers, task titles, segmented progress, and Open in the originating harness links.
- Bay identifies Waiting, Ink Running, and Steel Done. These neutral status treatments do not violate the one-signal rule.

Preserve request provenance, meaningful distinct actions, and the return path on comparable Cove flows. The sample “Local only” badge describes that design; do not claim a new implementation is local-only without checking its actual data flow.
