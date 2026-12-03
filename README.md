# Vale

Vale is the shared macOS menu bar home for Cairn, Strata, Rill, and Cove.

## Scope

- Provide one native Swift/AppKit menu bar app with per-app actions and status.
- Keep each app in its own repository, with its own services, configuration, and authentication.
- Keep background work running when Vale quits.
- Maintain the family brand guide, visual assets, and Vale-specific agent skills here.
- Make shared skills retrievable through Cairn rather than duplicating them across app repositories.

## Status

The native Swift/AppKit menu bar app displays the family icons and mirrors Cairn, Rill, and Cove's existing menu controls through private local sockets. Actions run in the owning app. Strata has an Open action because it does not currently have a menu bar service.

```sh
task check
task dev
```

Requires macOS 13 or later and Xcode Command Line Tools. The current build is locally ad hoc signed. No package dependencies, login service, or network listener are added to Vale.

Task v3 provides these shortcuts. Run `task` to list them, `task build` to build without launching, and `task check:integrations` to check the sibling apps using disposable data. The shell scripts remain available without Task.

Run `task install` to build and copy Vale to `/Applications/Vale.app`, then verify its signature. Quit Vale before replacing an installed copy. Installation does not launch the app; open it from Applications afterward.

Rebuild and reopen the integrated app versions before using their controls. Their original icons hide while Vale is connected and return after its five-second lease expires. Quitting Vale does not quit apps or stop background work.

See [menu bar behavior and setup](docs/features/menu-bar.md), [the shared Vale brand skill](docs/features/vale-brand.md), [documentation](docs/README.md), and the [brand guide](brand-guide/README.md).
