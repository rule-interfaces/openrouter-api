public import JSON
public import OpenRouter_Types_1

extension OpenRouter {
    public enum ImageStreamEvent: Hashable, Sendable, JSON.Coded {
        indirect case imageGenPartialImageEvent(OpenRouter.ImageGenPartialImageEvent)
        indirect case imageGenTextChunkEvent(OpenRouter.ImageGenTextChunkEvent)
        indirect case imageGenCompletedEvent(OpenRouter.ImageGenCompletedEvent)
        indirect case imageGenStreamErrorEvent(OpenRouter.ImageGenStreamErrorEvent)
        case other(JSON)
    }
}

extension OpenRouter.ImageStreamEvent {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("image_generation.partial_image") { return .imageGenPartialImageEvent(try OpenRouter.ImageGenPartialImageEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_generation.text_chunk") { return .imageGenTextChunkEvent(try OpenRouter.ImageGenTextChunkEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_generation.completed") { return .imageGenCompletedEvent(try OpenRouter.ImageGenCompletedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("error") { return .imageGenStreamErrorEvent(try OpenRouter.ImageGenStreamErrorEvent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .imageGenPartialImageEvent(let value): try OpenRouter.ImageGenPartialImageEvent.coder.json(value)
                case .imageGenTextChunkEvent(let value): try OpenRouter.ImageGenTextChunkEvent.coder.json(value)
                case .imageGenCompletedEvent(let value): try OpenRouter.ImageGenCompletedEvent.coder.json(value)
                case .imageGenStreamErrorEvent(let value): try OpenRouter.ImageGenStreamErrorEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
