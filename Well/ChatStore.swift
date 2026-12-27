import Foundation

final class ChatStore {
    static let shared = ChatStore()
    private let chatsKey = "well.moments.v1"
    private(set) var chats: [ChatRecord] = []

    private init() {
        if let data = UserDefaults.standard.data(forKey: chatsKey),
           let saved = try? JSONDecoder().decode([ChatRecord].self, from: data) {
            chats = saved.sorted { $0.updatedAt > $1.updatedAt }
        }
    }

    private func persist() {
        if let data = try? JSONEncoder().encode(chats) { UserDefaults.standard.set(data, forKey: chatsKey) }
    }

    func chat(withID id: String) -> ChatRecord? { chats.first { $0.id == id } }

    @discardableResult func createChat() -> ChatRecord {
        let chat = ChatRecord()
        chats.insert(chat, at: 0)
        persist()
        return chat
    }

    func append(_ message: ChatMessage, to id: String) {
        guard let index = chats.firstIndex(where: { $0.id == id }) else { return }
        chats[index].messages.append(message)
        chats[index].updatedAt = Date()
        if chats[index].title == "new moment", message.role == "user" {
            let text = message.content.trimmingCharacters(in: .whitespacesAndNewlines)
            if !text.isEmpty { chats[index].title = String(text.prefix(36)).lowercased() }
        }
        chats.sort { $0.updatedAt > $1.updatedAt }
        persist()
    }

    func rename(_ id: String, to title: String) {
        guard let index = chats.firstIndex(where: { $0.id == id }) else { return }
        let value = title.trimmingCharacters(in: .whitespacesAndNewlines)
        chats[index].title = value.isEmpty ? "new moment" : value.lowercased()
        chats[index].updatedAt = Date()
        chats.sort { $0.updatedAt > $1.updatedAt }
        persist()
    }
}
