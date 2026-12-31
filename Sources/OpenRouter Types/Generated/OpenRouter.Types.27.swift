public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesStreamingResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.MessagesStreamEvents
        public var event: String

        public init(data: OpenRouter.MessagesStreamEvents, event: String) {
            self.data = data
            self.event = event
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.Model

        @inline(never)
        public init(data: OpenRouter.Model) {
            self.data = data
        }
    }
}
