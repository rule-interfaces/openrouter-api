public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClockCallOutputItem: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var id: String
        public var output: String
        public let type: OpenRouter.ClockCallOutputItem.TypeValue

        public init(callId: String, id: String, output: String) {
            self.callId = callId
            self.id = id
            self.output = output
            self.type = .clockCallOutput
        }

        private init(callId: String, id: String, output: String, type: OpenRouter.ClockCallOutputItem.TypeValue) {
            self.callId = callId
            self.id = id
            self.output = output
            self.type = type
        }
    }
}

extension OpenRouter.ClockCallOutputItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ClockCallOutputItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clockCallOutput = "clock_call_output"
    }
}
