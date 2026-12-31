public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistentUpdateClockToolDefinition: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.PersistentUpdateClockToolDefinition.TypeValue

        public init() {
            self.type = .clock
        }

        private init(type: OpenRouter.PersistentUpdateClockToolDefinition.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.PersistentUpdateClockToolDefinition.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.PersistentUpdateClockToolDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clock
    }
}
