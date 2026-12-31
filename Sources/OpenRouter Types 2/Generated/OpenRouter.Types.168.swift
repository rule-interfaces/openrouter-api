public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningDetailEncrypted: Hashable, Sendable, JSON.Coded {
        public var data: String
        public let type: OpenRouter.ReasoningDetailEncrypted.TypeValue
        public var format: String?
        public var id: String?
        public var index: Int64?

        public init(data: String, format: String? = nil, id: String? = nil, index: Int64? = nil) {
            self.data = data
            self.format = format
            self.id = id
            self.index = index
            self.type = .reasoningEncrypted
        }

        private init(data: String, type: OpenRouter.ReasoningDetailEncrypted.TypeValue, format: String?, id: String?, index: Int64?) {
            self.data = data
            self.type = type
            self.format = format
            self.id = id
            self.index = index
        }
    }
}

extension OpenRouter.ReasoningDetailEncrypted.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ReasoningDetailEncrypted {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoningEncrypted = "reasoning.encrypted"
    }
}
