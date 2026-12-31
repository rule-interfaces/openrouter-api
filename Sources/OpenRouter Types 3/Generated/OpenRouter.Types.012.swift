public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prediction: Hashable, Sendable, JSON.Coded {
        public var content: OpenRouter.Prediction.Content
        public let type: OpenRouter.Prediction.TypeValue

        public init(content: OpenRouter.Prediction.Content) {
            self.content = content
            self.type = .content
        }

        private init(content: OpenRouter.Prediction.Content, type: OpenRouter.Prediction.TypeValue) {
            self.content = content
            self.type = type
        }
    }
}

extension OpenRouter.Prediction.Content {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenRouter.PredictionContentText.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenRouter.PredictionContentText.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.Prediction.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.Prediction {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenRouter.PredictionContentText])
        case other(JSON)
    }
}

extension OpenRouter.Prediction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case content
    }
}
