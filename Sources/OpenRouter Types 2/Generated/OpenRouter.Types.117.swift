public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceCustom: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenRouter.ToolChoiceCustom.TypeValue

        public init(name: String) {
            self.name = name
            self.type = .custom
        }

        private init(name: String, type: OpenRouter.ToolChoiceCustom.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension OpenRouter.ToolChoiceCustom.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ToolChoiceCustom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
