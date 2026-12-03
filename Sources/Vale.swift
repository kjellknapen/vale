import AppKit

@MainActor final class ValeApp: NSObject, NSApplicationDelegate, NSMenuDelegate {
    private var item: NSStatusItem!
    private var timer: Timer?
    private var checking = Set<String>()
    private var replies: [String: MenuReply] = [:]
    private var rows: [String: NSMenuItem] = [:]
    private var pending = Set<String>()
    private var revisions: [String: Int] = [:]
    private let applications = [("cairn", "Cairn"), ("rill", "Rill"), ("strata", "Strata"), ("cove", "Cove")]

    func applicationDidFinishLaunching(_ notification: Notification) {
        item = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        item.autosaveName = "Vale"
        item.button?.image = BrandIcon.image("vale")
        item.button?.toolTip = "Vale — Cairn, Rill, Strata, Cove"
        item.button?.setAccessibilityLabel("Vale services")
        let menu = NSMenu()
        menu.autoenablesItems = false
        menu.delegate = self
        for (id, name) in applications {
            let row = NSMenuItem(title: name, action: nil, keyEquivalent: "")
            row.image = BrandIcon.image(id)
            rows[id] = row
            menu.addItem(row)
            render(id)
        }
        menu.addItem(.separator())
        let quit = NSMenuItem(title: "Quit Vale", action: #selector(quit), keyEquivalent: "q")
        quit.target = self
        menu.addItem(quit)
        item.menu = menu
        timer = Timer(timeInterval: 1, repeats: true) { [weak self] _ in
            MainActor.assumeIsolated { self?.refresh() }
        }
        RunLoop.main.add(timer!, forMode: .common)
        refresh()
    }

    func menuWillOpen(_ menu: NSMenu) { refresh() }

    private func refresh() {
        for (id, _) in applications where id != "strata" && !checking.contains(id) && !pending.contains(id) {
            checking.insert(id)
            let revision = revisions[id, default: 0]
            DispatchQueue.global(qos: .utility).async { [weak self] in
                let result = try? MenuConnection.request(id, ["request": "menu", "claim": true])
                DispatchQueue.main.async {
                    guard let self else { return }
                    self.checking.remove(id)
                    if !self.pending.contains(id), self.revisions[id, default: 0] == revision {
                        self.replies[id] = result
                        self.render(id)
                    }
                }
            }
        }
    }

    private func render(_ id: String) {
        guard let row = rows[id], let name = applications.first(where: { $0.0 == id })?.1 else { return }
        let menu = row.submenu ?? NSMenu()
        menu.autoenablesItems = false
        row.title = name
        if let reply = replies[id], let entries = reply.items, let session = reply.session {
            if let title = reply.title, !title.isEmpty { row.title += " · \(title)" }
            append(entries, to: menu, app: id, session: session)
        } else {
            menu.removeAllItems()
            let message = NSMenuItem(title: id == "strata" ? "No background services" : "Service controls unavailable", action: nil, keyEquivalent: "")
            message.isEnabled = false
            menu.addItem(message)
            if id != "strata" {
                let detail = NSMenuItem(title: "Rebuild and reopen the app to connect", action: nil, keyEquivalent: "")
                detail.isEnabled = false
                menu.addItem(detail)
            }
            let open = NSMenuItem(title: "Open \(name)", action: #selector(openApp(_:)), keyEquivalent: "")
            open.target = self
            open.representedObject = id
            menu.addItem(open)
        }
        if row.submenu !== menu { row.submenu = menu }
    }

    private func append(_ entries: [MenuEntry], to menu: NSMenu, app: String, session: String) {
        if menu.items.count != entries.count || zip(menu.items, entries).contains(where: { $0.isSeparatorItem != $1.separator }) {
            menu.removeAllItems()
            for entry in entries {
                menu.addItem(entry.separator ? .separator() : NSMenuItem(title: entry.title, action: nil, keyEquivalent: ""))
            }
        }
        for (row, entry) in zip(menu.items, entries) {
            if entry.separator { continue }
            row.title = entry.title
            row.isEnabled = entry.enabled && !pending.contains(app)
            row.state = entry.checked ? .on : .off
            row.action = nil
            row.representedObject = nil
            if !entry.children.isEmpty {
                let children = row.submenu ?? NSMenu()
                children.autoenablesItems = false
                append(entry.children, to: children, app: app, session: session)
                if row.submenu !== children { row.submenu = children }
            } else if let id = entry.id {
                row.submenu = nil
                row.action = #selector(performMenuAction(_:))
                row.target = self
                row.representedObject = [app, session, id]
            } else {
                row.submenu = nil
            }
        }
    }

    @objc private func performMenuAction(_ sender: NSMenuItem) {
        guard let command = sender.representedObject as? [String], command.count == 3,
              !pending.contains(command[0]) else { return }
        let app = command[0]
        revisions[app, default: 0] += 1
        pending.insert(app)
        render(app)
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            let result = Result { try MenuConnection.request(app, ["request": "perform", "session": command[1], "id": command[2]]) }
            DispatchQueue.main.async {
                guard let self else { return }
                self.pending.remove(app)
                if case .failure(let error) = result {
                    let alert = NSAlert()
                    alert.messageText = "Could not perform this action"
                    alert.informativeText = error.localizedDescription + " Check the app before retrying."
                    alert.runModal()
                }
                self.refresh()
            }
        }
    }

    @objc private func openApp(_ sender: NSMenuItem) {
        guard let id = sender.representedObject as? String else { return }
        if id == "cairn" {
            let plist = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent("Library/LaunchAgents/dev.cairn.host.plist")
            if let data = try? Data(contentsOf: plist),
               let config = try? PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any],
               let arguments = config["ProgramArguments"] as? [String] {
                let origin = arguments.firstIndex(of: "--origin").flatMap { arguments.indices.contains($0 + 1) ? arguments[$0 + 1] : nil }
                let port = arguments.firstIndex(of: "--port").flatMap { arguments.indices.contains($0 + 1) ? arguments[$0 + 1] : nil } ?? "4317"
                if let url = URL(string: origin ?? "http://127.0.0.1:\(port)"),
                   url.scheme == "https" || url.scheme == "http" && url.host == "127.0.0.1" {
                    NSWorkspace.shared.open(url)
                } else { showOpenError("The Cairn host URL is invalid.") }
            } else { showOpenError("Install the Cairn menu bar helper first.") }
            return
        }
        let identifiers = ["rill": "dev.thenord.rill", "strata": "dev.thenord.tables.native", "cove": "be.nordapps.cove"]
        guard let identifier = identifiers[id], let url = NSWorkspace.shared.urlForApplication(withBundleIdentifier: identifier) else {
            showOpenError("Install this application before opening it from Vale.")
            return
        }
        NSWorkspace.shared.openApplication(at: url, configuration: NSWorkspace.OpenConfiguration()) { _, error in
            if let error { DispatchQueue.main.async { self.showOpenError(error.localizedDescription) } }
        }
    }

    private func showOpenError(_ message: String) {
        let alert = NSAlert()
        alert.messageText = "Could not open the application"
        alert.informativeText = message
        alert.runModal()
    }

    @objc private func quit() { NSApp.terminate(nil) }
}

@main struct Main {
    @MainActor static func main() {
        let application = NSApplication.shared
        application.setActivationPolicy(.accessory)
        let delegate = ValeApp()
        application.delegate = delegate
        withExtendedLifetime(delegate) { application.run() }
    }
}
