public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchSource: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.WebSearchSource.TypeValue
        public var url: String

        public init(url: String) {
            self.url = url
            self.type = .url
        }

        private init(type: OpenRouter.WebSearchSource.TypeValue, url: String) {
            self.type = type
            self.url = url
        }
    }
}

extension OpenRouter.WebSearchSource.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.WebSearchSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}
