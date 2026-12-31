public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicPlainTextSource: Hashable, Sendable, JSON.Coded {
        public var data: String
        public let mediaType: OpenRouter.AnthropicPlainTextSource.MediaType
        public let type: OpenRouter.AnthropicPlainTextSource.TypeValue

        public init(data: String) {
            self.data = data
            self.mediaType = .textPlain
            self.type = .text
        }

        private init(data: String, mediaType: OpenRouter.AnthropicPlainTextSource.MediaType, type: OpenRouter.AnthropicPlainTextSource.TypeValue) {
            self.data = data
            self.mediaType = mediaType
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicPlainTextSource.MediaType {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicPlainTextSource.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicPlainTextSource {
    public enum MediaType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textPlain = "text/plain"
    }
}

extension OpenRouter.AnthropicPlainTextSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
