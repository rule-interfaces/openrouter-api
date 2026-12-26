public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClockCallItem: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var id: String
        public let type: OpenRouter.ClockCallItem.TypeValue

        public init(callId: String, id: String) {
            self.callId = callId
            self.id = id
            self.type = .clockCall
        }

        private init(callId: String, id: String, type: OpenRouter.ClockCallItem.TypeValue) {
            self.callId = callId
            self.id = id
            self.type = type
        }
    }
}

extension OpenRouter.ClockCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ClockCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clockCall = "clock_call"
    }
}
