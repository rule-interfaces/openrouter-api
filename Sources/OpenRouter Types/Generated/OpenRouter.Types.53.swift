public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    public enum MessagesStreamEvents: Hashable, Sendable, JSON.Coded {
        indirect case messagesStartEvent(OpenRouter.MessagesStartEvent)
        indirect case messagesDeltaEvent(OpenRouter.MessagesDeltaEvent)
        indirect case messagesStopEvent(OpenRouter.MessagesStopEvent)
        indirect case messagesContentBlockStartEvent(OpenRouter.MessagesContentBlockStartEvent)
        indirect case messagesContentBlockDeltaEvent(OpenRouter.MessagesContentBlockDeltaEvent)
        indirect case messagesContentBlockStopEvent(OpenRouter.MessagesContentBlockStopEvent)
        indirect case messagesPingEvent(OpenRouter.MessagesPingEvent)
        indirect case messagesErrorEvent(OpenRouter.MessagesErrorEvent)
        case other(JSON)
    }
}

extension OpenRouter.MessagesStreamEvents {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("message_delta") { return .messagesDeltaEvent(try OpenRouter.MessagesDeltaEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("content_block_start") { return .messagesContentBlockStartEvent(try OpenRouter.MessagesContentBlockStartEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("content_block_delta") { return .messagesContentBlockDeltaEvent(try OpenRouter.MessagesContentBlockDeltaEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("message_start") { return .messagesStartEvent(try OpenRouter.MessagesStartEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("content_block_stop") { return .messagesContentBlockStopEvent(try OpenRouter.MessagesContentBlockStopEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("error") { return .messagesErrorEvent(try OpenRouter.MessagesErrorEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("message_stop") { return .messagesStopEvent(try OpenRouter.MessagesStopEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ping") { return .messagesPingEvent(try OpenRouter.MessagesPingEvent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .messagesStartEvent(let value): try OpenRouter.MessagesStartEvent.coder.json(value)
                case .messagesDeltaEvent(let value): try OpenRouter.MessagesDeltaEvent.coder.json(value)
                case .messagesStopEvent(let value): try OpenRouter.MessagesStopEvent.coder.json(value)
                case .messagesContentBlockStartEvent(let value): try OpenRouter.MessagesContentBlockStartEvent.coder.json(value)
                case .messagesContentBlockDeltaEvent(let value): try OpenRouter.MessagesContentBlockDeltaEvent.coder.json(value)
                case .messagesContentBlockStopEvent(let value): try OpenRouter.MessagesContentBlockStopEvent.coder.json(value)
                case .messagesPingEvent(let value): try OpenRouter.MessagesPingEvent.coder.json(value)
                case .messagesErrorEvent(let value): try OpenRouter.MessagesErrorEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
