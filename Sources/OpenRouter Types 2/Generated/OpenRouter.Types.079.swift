public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenerationServerToolConfig: Hashable, Sendable, JSON.Coded {
        public var model: String?
        @Rest
        public var additional: [String: OpenRouter.ImageGenerationServerToolConfig.Additional]

        public init(model: String? = nil, additional: [String: OpenRouter.ImageGenerationServerToolConfig.Additional] = [:]) {
            self.model = model
            self.additional = additional
        }
    }
}

extension OpenRouter.ImageGenerationServerToolConfig.Additional {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ImageGenerationServerToolConfig {
    public enum Additional: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([JSON])
        case other(JSON)
    }
}
