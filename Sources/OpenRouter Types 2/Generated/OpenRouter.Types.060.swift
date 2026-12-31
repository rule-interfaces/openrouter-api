public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NativeTools: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceSupport: Hashable, Sendable, JSON.Coded {
        public var auto: Bool
        public var function: Bool
        public var none: Bool
        public var required: Bool

        public init(auto: Bool, function: Bool, none: Bool, required: Bool) {
            self.auto = auto
            self.function = function
            self.none = none
            self.required = required
        }
    }
}
