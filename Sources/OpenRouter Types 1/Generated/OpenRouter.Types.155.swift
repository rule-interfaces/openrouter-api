public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompactionItem: Hashable, Sendable, JSON.Coded {
        public var encryptedContent: String
        public let type: OpenRouter.CompactionItem.TypeValue
        public var id: String?
        @Rest
        public var additional: [String: JSON]

        public init(encryptedContent: String, id: String? = nil, additional: [String: JSON] = [:]) {
            self.encryptedContent = encryptedContent
            self.id = id
            self.additional = additional
            self.type = .compaction
        }

        private init(encryptedContent: String, type: OpenRouter.CompactionItem.TypeValue, id: String?, additional: [String: JSON]) {
            self.encryptedContent = encryptedContent
            self.type = type
            self.id = id
            self.additional = additional
        }
    }
}

extension OpenRouter.CompactionItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.CompactionItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case compaction
    }
}
