# Security changelog

## 2026-12-03 — Private local menu integration

- Type: Config
- Severity: Low
- What changed: Added a native menu client for same-user Unix sockets, with private endpoint checks, bounded JSON, process-session/action validation, asynchronous I/O, and no automatic action retry.
- Why: Preserve each app's existing control and validation boundaries while consolidating its menu into Vale. Background services remain owned by their apps.
- Affected files: `Sources/MenuProtocol.swift`, `Sources/Vale.swift`, and the Cairn/Rill/Cove menu bridge adapters in their own repositories.
- Action required: Rebuild/reopen the app integrations and Vale. No credentials, permissions prompts, TCP listener, or data migration are added.
- Reference: [Menu bar protocol and lifecycle](../features/menu-bar.md).
