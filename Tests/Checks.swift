import AppKit

@main struct Checks {
    static func main() throws {
        if CommandLine.arguments.count == 2 {
            do {
                let folder = URL(fileURLWithPath: CommandLine.arguments[1])
                let reply = try MenuConnection.request("fixture", ["request": "menu", "claim": false], at: folder)
                precondition(reply.items?.first?.title == "Pause")
                let action = try MenuConnection.request("fixture", ["request": "perform", "session": reply.session!, "id": reply.items!.first!.id!], at: folder)
                precondition(action.ok)
            } catch { fputs("\(error)\n", stderr); exit(1) }
            return
        }
        let entry = MenuEntry(id: "pause", title: "Pause", enabled: true)
        let reply = MenuReply(ok: true, session: "session", title: "2", items: [entry])
        let valid = try reply.validated()
        precondition(valid.items == [entry])
        func rejects(_ value: MenuReply) {
            do { _ = try value.validated(); preconditionFailure("Accepted invalid menu") }
            catch { }
        }
        rejects(MenuReply(ok: false, error: "Not available"))
        rejects(MenuReply(ok: true, session: nil, items: [entry]))
        rejects(MenuReply(ok: true, session: "s", items: [entry, entry]))
        rejects(MenuReply(ok: true, session: "s", items: [MenuEntry(title: String(repeating: "x", count: 4097))]))
        var nested = entry
        for _ in 0..<6 { nested = MenuEntry(title: "Child", enabled: true, children: [nested]) }
        rejects(MenuReply(ok: true, session: "s", items: [nested]))
        for app in ["vale", "cairn", "rill", "strata", "cove"] {
            let icon = BrandIcon.image(app)
            precondition(icon.isTemplate && icon.size.width == 18)
            precondition(icon.tiffRepresentation != nil)
        }
        print("Vale menu validation and brand icon checks passed.")
    }
}
