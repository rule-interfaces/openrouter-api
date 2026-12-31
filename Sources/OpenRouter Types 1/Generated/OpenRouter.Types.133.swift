public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenTextChunkEvent: Hashable, Sendable, JSON.Coded {
        public var phase: OpenRouter.ImageGenTextChunkEvent.Phase
        public var text: String
        public let type: OpenRouter.ImageGenTextChunkEvent.TypeValue

        public init(phase: OpenRouter.ImageGenTextChunkEvent.Phase, text: String) {
            self.phase = phase
            self.text = text
            self.type = .imageGenerationTextChunk
        }

        private init(phase: OpenRouter.ImageGenTextChunkEvent.Phase, text: String, type: OpenRouter.ImageGenTextChunkEvent.TypeValue) {
            self.phase = phase
            self.text = text
            self.type = type
        }
    }
}

extension OpenRouter.ImageGenTextChunkEvent.Phase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "content": .content
            case "reasoning": .reasoning
            case "draft": .draft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .content: "content"
        case .reasoning: "reasoning"
        case .draft: "draft"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ImageGenTextChunkEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ImageGenTextChunkEvent {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case content
        case reasoning
        case draft
        case other(String)
    }
}

extension OpenRouter.ImageGenTextChunkEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageGenerationTextChunk = "image_generation.text_chunk"
    }
}
