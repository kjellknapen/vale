import Foundation
import Darwin

struct MenuEntry: Codable, Equatable {
    var id: String?
    var title: String = ""
    var enabled: Bool = false
    var separator: Bool = false
    var checked: Bool = false
    var children: [MenuEntry] = []
}

struct MenuReply: Codable {
    var ok: Bool
    var session: String?
    var title: String?
    var items: [MenuEntry]?
    var error: String?

    func validated() throws -> MenuReply {
        guard ok else { throw BridgeError.message(error ?? "The app rejected this request.") }
        if let items {
            guard let session, !session.isEmpty, session.utf8.count <= 100,
                  (title?.utf8.count ?? 0) <= 256 else { throw BridgeError.invalidReply }
            var count = 0
            var ids = Set<String>()
            func check(_ entries: [MenuEntry], depth: Int) throws {
                guard depth <= 4 else { throw BridgeError.invalidReply }
                for entry in entries {
                    count += 1
                    guard count <= 200, entry.title.utf8.count <= 4096 else { throw BridgeError.invalidReply }
                    if let id = entry.id {
                        guard !id.isEmpty, id.utf8.count <= 100, ids.insert(id).inserted else { throw BridgeError.invalidReply }
                    }
                    try check(entry.children, depth: depth + 1)
                }
            }
            try check(items, depth: 0)
        }
        return self
    }
}

enum BridgeError: LocalizedError {
    case unavailable, invalidReply, message(String)

    var errorDescription: String? {
        switch self {
        case .unavailable: return "The app's Vale bridge is unavailable. Rebuild and reopen the app."
        case .invalidReply: return "The app returned an invalid menu."
        case .message(let value): return value
        }
    }
}

enum MenuConnection {
    static var directory: URL {
        FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent("Library/Application Support/Vale")
    }

    static func address(_ path: String) throws -> sockaddr_un {
        var address = sockaddr_un()
        address.sun_family = sa_family_t(AF_UNIX)
        let bytes = Array(path.utf8) + [0]
        guard bytes.count <= MemoryLayout.size(ofValue: address.sun_path) else { throw BridgeError.unavailable }
        withUnsafeMutableBytes(of: &address.sun_path) { $0.copyBytes(from: bytes) }
        address.sun_len = UInt8(MemoryLayout<sockaddr_un>.size)
        return address
    }

    static func request(_ app: String, _ payload: [String: Any], at directory: URL = directory) throws -> MenuReply {
        let path = directory.appendingPathComponent("\(app).sock").path
        var metadata = stat()
        guard lstat(directory.path, &metadata) == 0, metadata.st_mode & S_IFMT == S_IFDIR,
              metadata.st_uid == getuid(), metadata.st_mode & 0o077 == 0,
              lstat(path, &metadata) == 0, metadata.st_mode & S_IFMT == S_IFSOCK,
              metadata.st_uid == getuid(), metadata.st_mode & 0o077 == 0 else { throw BridgeError.unavailable }
        let descriptor = socket(AF_UNIX, SOCK_STREAM, 0)
        guard descriptor >= 0 else { throw BridgeError.unavailable }
        defer { close(descriptor) }
        var timeout = timeval(tv_sec: 2, tv_usec: 0)
        var noSignal: Int32 = 1
        setsockopt(descriptor, SOL_SOCKET, SO_RCVTIMEO, &timeout, socklen_t(MemoryLayout.size(ofValue: timeout)))
        setsockopt(descriptor, SOL_SOCKET, SO_SNDTIMEO, &timeout, socklen_t(MemoryLayout.size(ofValue: timeout)))
        setsockopt(descriptor, SOL_SOCKET, SO_NOSIGPIPE, &noSignal, socklen_t(MemoryLayout.size(ofValue: noSignal)))
        var address = try address(path)
        guard fcntl(descriptor, F_SETFL, O_NONBLOCK) == 0 else { throw BridgeError.unavailable }
        let connected = withUnsafePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { connect(descriptor, $0, socklen_t(MemoryLayout<sockaddr_un>.size)) }
        }
        if connected != 0 {
            guard errno == EINPROGRESS else { throw BridgeError.unavailable }
            var status = pollfd(fd: descriptor, events: Int16(POLLOUT), revents: 0)
            var socketError: Int32 = 0
            var length = socklen_t(MemoryLayout.size(ofValue: socketError))
            guard poll(&status, 1, 2000) > 0,
                  getsockopt(descriptor, SOL_SOCKET, SO_ERROR, &socketError, &length) == 0,
                  socketError == 0 else { throw BridgeError.unavailable }
        }
        guard fcntl(descriptor, F_SETFL, 0) == 0 else { throw BridgeError.unavailable }
        let deadline = ProcessInfo.processInfo.systemUptime + 2
        let data = try JSONSerialization.data(withJSONObject: payload) + Data([10])
        try data.withUnsafeBytes { bytes in
            var sent = 0
            while sent < bytes.count {
                guard ProcessInfo.processInfo.systemUptime < deadline else { throw BridgeError.unavailable }
                let result = write(descriptor, bytes.baseAddress!.advanced(by: sent), bytes.count - sent)
                guard result > 0 else { throw BridgeError.unavailable }
                sent += result
            }
        }
        var response = Data()
        var buffer = [UInt8](repeating: 0, count: 4096)
        while response.count <= 131_072 {
            guard ProcessInfo.processInfo.systemUptime < deadline else { throw BridgeError.unavailable }
            let count = read(descriptor, &buffer, buffer.count)
            guard count > 0 else { throw BridgeError.unavailable }
            response.append(contentsOf: buffer.prefix(count))
            if let end = response.firstIndex(of: 10) {
                guard end <= 131_072 else { throw BridgeError.invalidReply }
                let reply = try JSONDecoder().decode(MenuReply.self, from: response.prefix(upTo: end)).validated()
                guard payload["request"] as? String != "menu" || reply.items != nil else { throw BridgeError.invalidReply }
                return reply
            }
        }
        throw BridgeError.invalidReply
    }
}
