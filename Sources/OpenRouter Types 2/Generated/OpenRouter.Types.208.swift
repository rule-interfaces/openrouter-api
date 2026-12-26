public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesContentBlockStopEvent: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public let type: OpenRouter.MessagesContentBlockStopEvent.TypeValue

        public init(index: Int64) {
            self.index = index
            self.type = .contentBlockStop
        }

        private init(index: Int64, type: OpenRouter.MessagesContentBlockStopEvent.TypeValue) {
            self.index = index
            self.type = type
        }
    }
}

extension OpenRouter.MessagesContentBlockStopEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesContentBlockStopEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contentBlockStop = "content_block_stop"
    }
}
