public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextCompactionItem: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ContextCompactionItem.TypeValue
        public var encryptedContent: String?
        public var id: String?
        @Rest
        public var additional: [String: JSON]

        public init(encryptedContent: String? = nil, id: String? = nil, additional: [String: JSON] = [:]) {
            self.encryptedContent = encryptedContent
            self.id = id
            self.additional = additional
            self.type = .contextCompaction
        }

        private init(type: OpenRouter.ContextCompactionItem.TypeValue, encryptedContent: String?, id: String?, additional: [String: JSON]) {
            self.type = type
            self.encryptedContent = encryptedContent
            self.id = id
            self.additional = additional
        }
    }
}

extension OpenRouter.ContextCompactionItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ContextCompactionItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contextCompaction = "context_compaction"
    }
}
