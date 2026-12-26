public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenerationLayerTextRun: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var style: [String: OpenRouter.ImageGenerationLayerTextRun.Style]?

        public init(text: String, style: [String: OpenRouter.ImageGenerationLayerTextRun.Style]? = nil) {
            self.text = text
            self.style = style
        }
    }
}

extension OpenRouter.ImageGenerationLayerTextRun.Style {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ImageGenerationLayerTextRun {
    public enum Style: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        indirect case number(Double)
        case other(JSON)
    }
}
