# Vale

Vale is the shared macOS menu bar home for Cairn, Strata, Rill, and Cove.

## Scope

- Provide one native Swift/AppKit menu bar app with per-app actions and status.
- Keep each app in its own repository, with its own services, configuration, and authentication.
- Keep background work running when Vale quits.
- Maintain the family brand guide, visual assets, and Vale-specific agent skills here.
- Make shared skills retrievable through Cairn rather than duplicating them across app repositories.

## Status

Repository initialized. The menu bar app and integrations are not implemented yet.

Start with Open actions, then integrate Cairn, Rill, and Cove individually. Replace each existing menu icon only after its controls and background behavior are preserved. Add Strata controls as needed.
