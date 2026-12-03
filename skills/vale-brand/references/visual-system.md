# Shared visual system

Source: `brand-guide/Main.dc.html`, SPEC 01 / V1.1, checked 2026-12-03. App-specific observations are in [app patterns](app-patterns.md). The board's phrase is **“Quiet precision for technical work.”**

## Explicit family rules

- **Chamfer 10 · Hairline 1 · Grid 8 · Ink on signal, always.** Use a 10px lower-right cut on standard chamfered buttons, 1px structural borders, and an 8px base layout rhythm.
- Ink and Concrete carry the grid. **One signal per app. Text on every signal is Ink. Vale itself stays Ink.** The umbrella board can show every sibling's swatch without becoming a multicolor app theme.
- Chakra Petch for wordmarks and display numerals, 700, uppercase. Inter for interface and body copy. JetBrains Mono for technical labels, metadata, commands, and controls.
- Marks must work in monochrome and at 16px. Reuse the canonical geometry in [marks](marks.md).

## Palette

| Token | Value | Role |
| --- | --- | --- |
| Ink | `#151515` | Main text, outlines, dark surfaces; Vale identity |
| Concrete | `#E4E3E0` | Canvas and grid ground |
| Bone | `#F4F3F0` | Cells, inputs, light surfaces |
| Steel | `#7A7F7B` | Neutral segments and secondary graphics |
| Signal | `#FF6A2B` | Cairn |
| Hazard | `#FFD43B` | Rill |
| Mint | `#B8D8C2` | Strata |
| Bay | `#9CC9FF` | Cove |

Observed supporting neutrals: `#4A4E4B` for secondary text on light surfaces; `#C9C8C4` for quiet separators and inactive progress; white for text on Ink. Cove's dark notch adds `#262626` cards, `#3A3A3A` secondary buttons, and `#A8ADA9` secondary text. These are supporting surface values, not extra brand signals. Steel is not a default small-text color: verify actual contrast rather than assuming a swatch is accessible everywhere.

## Type and wordmarks

| Role | Board treatment |
| --- | --- |
| Body | Inter 400/500/600; base 14px, line-height 1.5 |
| Technical metadata | JetBrains Mono 400/500; typically 12px, tracking `.02em`, uppercase |
| Small tags | JetBrains Mono 500, 10px in the board; 1px Ink border, 2px 6px padding |
| Buttons | JetBrains Mono 500, 12px, uppercase, tracking `.04em` |
| Wordmark/display | Chakra Petch 700, uppercase, line-height `.95`; wordmarks track `.02em` |

Wordmarks end in a **square**, not a round dot: `.17em` wide/high, with `.07em` left margin. Normally use the app signal square beside Ink letters on a neutral surface. Use Ink for the square on the app's signal ground, as Rill demonstrates; use light letters and the signal square on Ink, as Cove demonstrates. Keep accessible text and document titles as the ordinary product name, without decorative punctuation.

The boards use 96px page titles, 190–230px hero metrics, and smaller 22–28px app-header marks. These illustrate hierarchy, not required production sizes. Scale for content and viewport; do not uppercase long prose, SQL, file paths, or identifiers. Strata explicitly keeps SQL and data values in their natural case. Tiny board labels should be enlarged when needed for readability.

## Geometry and composition

- Structural surfaces are flat, square, and bordered. Align columns, table edges, and adjoining cells; avoid doubling shared borders.
- The visible background grid is **80px**, with 1px Ink lines at 14% opacity. It is a ten-unit expression of the 8px layout grid, not an 80px spacing requirement. Keep it behind content rather than across text-heavy cells.
- Use 8/16/24/32px as a layout starting point. The boards also contain 6/10/12/14/18/20/28/40px optical/component spacing: not every measured value must be divisible by eight.
- A standard button/input is 44px high. Buttons have 22px horizontal padding; inputs 14px. Default buttons are Ink with white text, or the app signal with Ink text. Inputs have Bone fill, 1px Ink border, and 14px Mono text.
- A 10px lower-right button chamfer uses `polygon(0 0,100% 0,100% calc(100% - 10px),calc(100% - 10px) 100%,0 100%)`. Keep focus indicators visible outside clipped surfaces, for example on an unclipped wrapper.
- Observed scale variations: 12px cuts on 64px icon containers, 16px cuts on Cairn checkpoint panels. Use the standard 10px for ordinary controls, scaling larger branded surfaces deliberately.
- Progress uses rectangular segmented bars with 2px gaps, usually 8px high, or a bordered hatched track. Hatching is 45°, 1px Ink line every 5px. Registration crosses and corner brackets support technical framing sparingly.
- Numbered steps are small Ink circles with light Mono numerals, 24px in the shared kit. This is a demonstrated exception to square geometry, not permission to round all controls.

## Adaptation guidance

The following are recommendations derived from the boards, not additional quoted brand laws:

- Avoid introducing decorative gradients, glossy shadows, pill-shaped default controls, unrelated typefaces, or multiple competing accent colors. They weaken the flat technical system shown throughout the guide.
- Keep hierarchy job-centered: task, actionable information, progress, next action. Use large numerals only for a meaningful primary metric; do not turn every field into a display headline.
- Preserve native window and hardware-shaped shells. Strata's window interior has 16px outer rounding; Cove's notch has 24px lower corners. Do not “fix” these into chamfers. Inner content remains disciplined and flat.
- On dark surfaces, light text and signal-colored marks/links are demonstrated. **Ink-on-signal applies to text on a signal-filled surface**, not every instance of colored text on Ink. Semantic warning/error colors can remain when needed to communicate meaning; make them distinguishable from identity and pair them with text or icons.
- Use actual buttons, links, inputs, tables, and accessible progress semantics in working software. The static boards contain visual spans and fixed sizes that are not production interaction rules. Reflow columns and metadata on narrow screens; keep necessary table scrolling local. Do not copy their fixed-height clipping into an app.

## Portable token starting point

Map these values into existing project tokens instead of creating a parallel theme. Select `--vale-accent` for the owning app; use Ink for Vale itself. This is a starting point, not a required token naming API.

```css
:root {
  --vale-ink: #151515;
  --vale-concrete: #E4E3E0;
  --vale-bone: #F4F3F0;
  --vale-steel: #7A7F7B;
  --vale-muted: #4A4E4B;
  --vale-divider: #C9C8C4;
  --vale-accent: var(--vale-ink);
  --vale-space: 8px;
  --vale-hairline: 1px;
  --vale-chamfer: 10px;
  --vale-body: Inter, sans-serif;
  --vale-display: "Chakra Petch", sans-serif;
  --vale-mono: "JetBrains Mono", monospace;
}
```

The HTML exports request Chakra Petch 600/700, Inter 400/500/600, and JetBrains Mono 400/500 through Google Fonts. Reuse the project's font delivery; local bundling and offline operation are valid. Font fallbacks do not count as verifying the intended typography: inspect the loaded fonts where possible.
