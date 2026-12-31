public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegacyChatContentVideoInput: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var endOffset: String?
        public var fps: Double?
        public var processing: OpenRouter.LegacyChatContentVideoInput.Processing?
        public var startOffset: String?

        public init(url: String, endOffset: String? = nil, fps: Double? = nil, processing: OpenRouter.LegacyChatContentVideoInput.Processing? = nil, startOffset: String? = nil) {
            self.url = url
            self.endOffset = endOffset
            self.fps = fps
            self.processing = processing
            self.startOffset = startOffset
        }
    }
}

extension OpenRouter.LegacyChatContentVideoInput.Processing {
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

extension OpenRouter.LegacyChatContentVideoInput {
    public enum Processing: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agentic
        case `static`
        case other(String)
    }
}
