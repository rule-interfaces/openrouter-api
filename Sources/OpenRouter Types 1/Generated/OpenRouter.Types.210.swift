public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicUrlPdfSource: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.AnthropicUrlPdfSource.TypeValue
        public var url: String

        public init(url: String) {
            self.url = url
            self.type = .url
        }

        private init(type: OpenRouter.AnthropicUrlPdfSource.TypeValue, url: String) {
            self.type = type
            self.url = url
        }
    }
}

extension OpenRouter.AnthropicUrlPdfSource.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicUrlPdfSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}
