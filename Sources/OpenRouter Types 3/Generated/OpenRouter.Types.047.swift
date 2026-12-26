public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamespaceTool: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String
        public var tools: [OpenRouter.NamespaceTool.Tools]
        public let type: OpenRouter.NamespaceTool.TypeValue

        public init(description: String, name: String, tools: [OpenRouter.NamespaceTool.Tools]) {
            self.description = description
            self.name = name
            self.tools = tools
            self.type = .namespace
        }

        private init(description: String, name: String, tools: [OpenRouter.NamespaceTool.Tools], type: OpenRouter.NamespaceTool.TypeValue) {
            self.description = description
            self.name = name
            self.tools = tools
            self.type = type
        }
    }
}

extension OpenRouter.NamespaceTool.Tools {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .namespaceFunctionTool(try OpenRouter.NamespaceFunctionTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .customTool(try OpenRouter.CustomTool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .namespaceFunctionTool(let value): try OpenRouter.NamespaceFunctionTool.coder.json(value)
                case .customTool(let value): try OpenRouter.CustomTool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.NamespaceTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.NamespaceTool {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case namespaceFunctionTool(OpenRouter.NamespaceFunctionTool)
        indirect case customTool(OpenRouter.CustomTool)
        case other(JSON)
    }
}

extension OpenRouter.NamespaceTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case namespace
    }
}
