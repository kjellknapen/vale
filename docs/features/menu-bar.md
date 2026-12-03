# Menu bar and app integrations

Vale is a native AppKit menu bar app with a monochrome Vale mark. Its dropdown has Cairn, Rill, Strata, and Cove rows using the vector geometry in `brand-guide/Main.dc.html`. Each app's submenu contains its existing controls. The native menu retains macOS keyboard navigation, disabled states, separators, checkmarks, and nested menus. No web runtime or third-party dependency is used.

## Preserved behavior

| App | Controls |
| --- | --- |
| Cairn | Host status, graceful host restart, search status and start/retry, Open Cairn, reveal host log, hide the helper until sign-in |
| Rill | Open Rill, aggregate speed and active count, the existing eight-download list with progress/details, pause/resume/cancel, reveal completed files, graceful Quit Rill |
| Cove | Attention count, Open Cove board, show/hide notch, Quit Cove |
| Strata | Open Strata; no existing background-service menu to migrate |

Vale does not reinterpret download state, restart the host automatically, inspect conversation content, or own the notch. The app supplies its current native menu and receives the selected native action ID. Existing validation, recovery, error reporting, authentication, and background lifetimes remain in the owning app. Rill and Cove action acknowledgements mean the UI accepted dispatch; operation errors still appear in the app. A failed or uncertain request is never retried automatically.

Cairn's Restart host retains its existing behavior: it interrupts active work and requests SIGTERM through launchd, allowing saved chats and queued prompts to recover. Merely connecting Vale never invokes it. Search start still uses Cairn's lookup helper and preserves its custom-endpoint ownership rules.

## Build and connect

1. In `rill` and `cove`, build and install versions containing `presentation/vale.rs` using their existing packaging tasks. Quit each app through its normal Quit action before replacing the installed bundle, then reopen it. Closing its window only hides it.
2. In `cairn`, run `pnpm host --root . --menu-bar` after its usual TypeScript build. This rebuilds/restarts only the status helper, leaving the host and running chats alone.
3. In Vale, run `task dev` to build and open the app, or `task build` to build without launching. Quit Vale before running `task install`, which builds and copies the bundle to `/Applications/Vale.app` and verifies its signature. Open the installed app from Applications afterward; installation does not launch it. Task v3 delegates to the existing shell scripts; `sh scripts/build.sh` and `open dist/Vale.app` remain available without Task. Launch at login is not configured.

An app without a reachable bridge shows unavailable controls and an Open action. Cairn's fallback opens the installed host's configured HTTPS or numeric-loopback HTTP URL. The other apps are resolved by their existing bundle identifiers. Vale never fabricates service status.

## Lifecycle and protocol

The bridges use `~/Library/Application Support/Vale/{cairn,rill,cove}.sock`. The directory must be owned by the current user with no group/other permissions; sockets have mode 600. App startup rejects an occupied or invalid endpoint. Stale socket files are replaced only after validating their type/owner and checking that no listener accepts connections. Cove's isolated demo never publishes a bridge.

Requests and replies are newline-terminated JSON. A `menu` request supplies `claim` and returns `ok`, a process-specific `session`, a counter `title`, and recursive `items`. Entries carry an optional action `id`, `title`, `enabled`, `separator`, `checked`, and `children`. A `perform` request supplies that session and action ID. Apps reject unknown request fields, expired queued requests, old sessions, disabled actions, and IDs absent from the current menu. Menu rendering and native handler dispatch stay on the owning app's UI thread; socket I/O runs off the UI threads.

Vale refreshes independently for each app once per second, including while its menu is open. A successful claim hides the original app icon for five seconds. The app keeps checking its lease; Vale quitting, crashing, or losing connection restores the original icon on the next app UI tick after expiry. Only the icon is hidden. Downloads, capture, polling, conversations, and the Cove panel continue independently. Explicit Quit Rill, Quit Cove, and Cairn's Hide helper actions retain their original effects.

Transport requests are limited to 1 KiB. Vale bounds replies to 128 KiB, 200 entries, and four submenu levels, and rejects duplicate IDs or invalid session metadata. Socket operations have inactivity timeouts; queued actions expire before dispatch. Endpoints grant the same local account access to controls already available in its native menus. They add no TCP port and transport no tokens, credentials, or transcripts. They do include the labels already visible in those menus, including Rill filenames.

The Rust bridges are self-contained adapters in their respective app repositories so those repositories continue to build independently of Vale. There is no domain-model or service ownership change.

## Checks

`sh scripts/check.sh` checks menu validation, the five brand icons, private socket permissions, fragmented replies, action requests, and the signed app build. Local socket tests require permission to bind a temporary Unix socket. Rill and Cove's Rust suites check bounded requests, UI acknowledgement, disabled/removed action IDs, and their existing application workflows. Cairn's helper self-test and terminal host-status tests cover its existing host/search behavior.

`task check` runs those Vale checks. `task check:integrations` runs the sibling integration script below. Plain `task` lists the available commands.

`sh scripts/check-integrations.sh` builds the sibling apps and runs their real native menus using disposable homes and data, including Foundation's separate home override. It checks snapshots, old/removed/disabled action rejection, claims, Cove's notch toggle, and graceful Quit dispatch. It never requests a host restart, search-service start, real download operation, or real browser/Finder action.

On 2026-12-03, both Vale check scripts, Rill/Cove's Rust tests and Clippy, Rill's extension tests, Cairn typechecking and the affected native status-helper tests passed. The wider Cairn suites still failed in unrelated Rust sandbox and native-host approval fixtures. The system Node version was 25 despite Cairn declaring Node 24. Native UI inspection of the installed apps timed out, so the real dropdown appearance was not visually verified. Integrated release bundles were built without replacing the installed apps.

Later that day, the user confirmed that the installed Rill, Cove, and Cairn integrations worked in Vale. Cairn required rebuilding/relaunching its older installed status helper with `--menu-bar`; its bridge and installed helper self-test passed afterward, and the host process ID remained unchanged.

Lease expiry and restored-icon appearance, live host restart, real download cancellation, Finder/browser launches, and sign-in/reboot behavior require deliberate manual checks. These actions must not be used as automatic smoke tests against real work.
