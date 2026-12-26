public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceAllowed: Hashable, Sendable, JSON.Coded {
        public var mode: OpenRouter.ToolChoiceAllowed.Mode
        public var tools: [JSON]
        public let type: OpenRouter.ToolChoiceAllowed.TypeValue

        public init(mode: OpenRouter.ToolChoiceAllowed.Mode, tools: [JSON]) {
            self.mode = mode
            self.tools = tools
            self.type = .allowedTools
        }

        private init(mode: OpenRouter.ToolChoiceAllowed.Mode, tools: [JSON], type: OpenRouter.ToolChoiceAllowed.TypeValue) {
            self.mode = mode
            self.tools = tools
            self.type = type
        }
    }
}

extension OpenRouter.ToolChoiceAllowed.Mode {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                if json.isString && [.string("required")].contains(json) { return .required(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .required(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ToolChoiceAllowed.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ToolChoiceAllowed {
    public enum Mode: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case required(String)
        case other(JSON)
    }
}

extension OpenRouter.ToolChoiceAllowed {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowedTools = "allowed_tools"
    }
}
