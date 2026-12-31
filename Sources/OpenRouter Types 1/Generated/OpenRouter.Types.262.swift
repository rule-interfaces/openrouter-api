public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatContentVideoInput: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var endOffset: String?
        public var fps: Double?
        public var processing: OpenRouter.ChatContentVideoInput.Processing?
        public var startOffset: String?

        public init(url: String, endOffset: String? = nil, fps: Double? = nil, processing: OpenRouter.ChatContentVideoInput.Processing? = nil, startOffset: String? = nil) {
            self.url = url
            self.endOffset = endOffset
            self.fps = fps
            self.processing = processing
            self.startOffset = startOffset
        }
    }
}

extension OpenRouter.ChatContentVideoInput.Processing {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "agentic": .agentic
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agentic: "agentic"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ChatContentVideoInput {
    public enum Processing: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agentic
        case `static`
        case other(String)
    }
}
