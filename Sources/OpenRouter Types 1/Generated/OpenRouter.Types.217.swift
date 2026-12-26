public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicCompactionBlock: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.AnthropicCompactionBlock.TypeValue
        public var content: String?
        public var encryptedContent: String?
        public var signature: String?

        public init(content: String? = nil, encryptedContent: String? = nil, signature: String? = nil) {
            self.content = content
            self.encryptedContent = encryptedContent
            self.signature = signature
            self.type = .compaction
        }

        private init(type: OpenRouter.AnthropicCompactionBlock.TypeValue, content: String?, encryptedContent: String?, signature: String?) {
            self.type = type
            self.content = content
            self.encryptedContent = encryptedContent
            self.signature = signature
        }
    }
}

extension OpenRouter.AnthropicCompactionBlock.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicCompactionBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case compaction
    }
}
