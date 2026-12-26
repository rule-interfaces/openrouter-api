public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningDetailText: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ReasoningDetailText.TypeValue
        public var format: String?
        public var id: String?
        public var index: Int64?
        public var signature: String?
        public var text: String?

        public init(format: String? = nil, id: String? = nil, index: Int64? = nil, signature: String? = nil, text: String? = nil) {
            self.format = format
            self.id = id
            self.index = index
            self.signature = signature
            self.text = text
            self.type = .reasoningText
        }

        private init(type: OpenRouter.ReasoningDetailText.TypeValue, format: String?, id: String?, index: Int64?, signature: String?, text: String?) {
            self.type = type
            self.format = format
            self.id = id
            self.index = index
            self.signature = signature
            self.text = text
        }
    }
}

extension OpenRouter.ReasoningDetailText.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ReasoningDetailText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoningText = "reasoning.text"
    }
}
