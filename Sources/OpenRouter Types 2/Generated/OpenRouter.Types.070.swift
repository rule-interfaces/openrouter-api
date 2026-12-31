public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicImageBlockParam: Hashable, Sendable, JSON.Coded {
        public var source: OpenRouter.AnthropicImageBlockParam.Source
        public let type: OpenRouter.AnthropicImageBlockParam.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?

        public init(source: OpenRouter.AnthropicImageBlockParam.Source, cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil) {
            self.source = source
            self.cacheControl = cacheControl
            self.type = .image
        }

        private init(source: OpenRouter.AnthropicImageBlockParam.Source, type: OpenRouter.AnthropicImageBlockParam.TypeValue, cacheControl: OpenRouter.AnthropicCacheControlDirective?) {
            self.source = source
            self.type = type
            self.cacheControl = cacheControl
        }
    }
}

extension OpenRouter.AnthropicImageBlockParam.Source {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("base64") { return .anthropicBase64ImageSource(try OpenRouter.AnthropicBase64ImageSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("url") { return .anthropicUrlImageSource(try OpenRouter.AnthropicUrlImageSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file") { return .anthropicFileDocumentSource(try OpenRouter.AnthropicFileDocumentSource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicBase64ImageSource(let value): try OpenRouter.AnthropicBase64ImageSource.coder.json(value)
                case .anthropicUrlImageSource(let value): try OpenRouter.AnthropicUrlImageSource.coder.json(value)
                case .anthropicFileDocumentSource(let value): try OpenRouter.AnthropicFileDocumentSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.AnthropicImageBlockParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicImageBlockParam {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case anthropicBase64ImageSource(OpenRouter.AnthropicBase64ImageSource)
        indirect case anthropicUrlImageSource(OpenRouter.AnthropicUrlImageSource)
        indirect case anthropicFileDocumentSource(OpenRouter.AnthropicFileDocumentSource)
        case other(JSON)
    }
}

extension OpenRouter.AnthropicImageBlockParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}
