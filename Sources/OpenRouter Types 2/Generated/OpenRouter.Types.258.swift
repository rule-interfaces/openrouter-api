public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputItemCompaction: Hashable, Sendable, JSON.Coded {
        public var encryptedContent: String
        public var id: String
        public let type: OpenRouter.OutputItemCompaction.TypeValue
        public var createdBy: String?

        public init(encryptedContent: String, id: String, createdBy: String? = nil) {
            self.encryptedContent = encryptedContent
            self.id = id
            self.createdBy = createdBy
            self.type = .compaction
        }

        private init(encryptedContent: String, id: String, type: OpenRouter.OutputItemCompaction.TypeValue, createdBy: String?) {
            self.encryptedContent = encryptedContent
            self.id = id
            self.type = type
            self.createdBy = createdBy
        }
    }
}

extension OpenRouter.OutputItemCompaction.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputItemCompaction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case compaction
    }
}
