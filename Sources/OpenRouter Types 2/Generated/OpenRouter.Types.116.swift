public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceMcp: Hashable, Sendable, JSON.Coded {
        public var serverLabel: String
        public let type: OpenRouter.ToolChoiceMcp.TypeValue
        public var name: String?

        public init(serverLabel: String, name: String? = nil) {
            self.serverLabel = serverLabel
            self.name = name
            self.type = .mcp
        }

        private init(serverLabel: String, type: OpenRouter.ToolChoiceMcp.TypeValue, name: String?) {
            self.serverLabel = serverLabel
            self.type = type
            self.name = name
        }
    }
}

extension OpenRouter.ToolChoiceMcp.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ToolChoiceMcp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcp
    }
}
