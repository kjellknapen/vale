# Canonical marks

Copied as vector geometry from `brand-guide/Main.dc.html`. Keep the `0 0 48 48` coordinate system and original path proportions. Use `currentColor` so the same silhouette works in Ink, reversed on Ink, or as the established app signal on a dark icon tile. Inspect at 16px as well as a large size.

Use these existing vectors rather than generating replacement raster logos. For an icon-only control give the control an accessible name; a redundant decorative mark can use `aria-hidden="true"` as below.

## Vale

```html
<svg viewBox="0 0 48 48" width="24" height="24" aria-hidden="true">
  <g fill="currentColor">
    <path d="M4 8H17L24 26L31 8H44V32H4Z"></path>
    <path d="M4 36H44V40H4Z"></path>
  </g>
</svg>
```

## Cairn

```html
<svg viewBox="0 0 48 48" width="24" height="24" aria-hidden="true">
  <g fill="currentColor">
    <path d="M9 34H39L42 37V39L39 42H9L6 39V37Z"></path>
    <path d="M15 23H33L36 26V28L33 31H15L12 28V26Z"></path>
    <path d="M21 12H27L30 15V17L27 20H21L18 17V15Z"></path>
  </g>
</svg>
```

## Rill

```html
<svg viewBox="0 0 48 48" width="24" height="24" aria-hidden="true">
  <path d="M5 12H20L28 20V28L36 36H43" fill="none" stroke="currentColor" stroke-width="6" stroke-linejoin="miter"></path>
</svg>
```

## Strata

```html
<svg viewBox="0 0 48 48" width="24" height="24" aria-hidden="true">
  <g fill="currentColor">
    <rect x="4" y="8" width="26" height="8"></rect>
    <rect x="11" y="20" width="26" height="8"></rect>
    <rect x="18" y="32" width="26" height="8"></rect>
  </g>
</svg>
```

## Cove

```html
<svg viewBox="0 0 48 48" width="24" height="24" aria-hidden="true">
  <path fill="currentColor" fill-rule="evenodd" d="M6 8H17L19 14H29L31 8H42V40H6ZM12 24H36V32H12Z"></path>
</svg>
```

New sibling marks are proposals: prefer a distinct, simple geometric silhouette tied to the name and core job, legible in one color at 16px. Do not mutate an existing sibling's mark to manufacture a new identity.
