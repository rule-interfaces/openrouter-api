public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesPingEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.MessagesPingEvent.TypeValue

        public init() {
            self.type = .ping
        }

        private init(type: OpenRouter.MessagesPingEvent.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.MessagesPingEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesPingEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ping
    }
}
