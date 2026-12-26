public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesStopEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.MessagesStopEvent.TypeValue
        public var openrouterMetadata: OpenRouter.OpenRouterMetadata?

        public init(openrouterMetadata: OpenRouter.OpenRouterMetadata? = nil) {
            self.openrouterMetadata = openrouterMetadata
            self.type = .messageStop
        }

        private init(type: OpenRouter.MessagesStopEvent.TypeValue, openrouterMetadata: OpenRouter.OpenRouterMetadata?) {
            self.type = type
            self.openrouterMetadata = openrouterMetadata
        }
    }
}

extension OpenRouter.MessagesStopEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesStopEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case messageStop = "message_stop"
    }
}
