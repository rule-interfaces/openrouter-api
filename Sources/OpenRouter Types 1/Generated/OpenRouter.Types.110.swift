public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlignmentRule: Hashable, Sendable, JSON.Coded {
        public var rule: String
        public var watch: [OpenRouter.AlignmentRule.Watch]

        public init(rule: String, watch: [OpenRouter.AlignmentRule.Watch]) {
            self.rule = rule
            self.watch = watch
        }
    }
}

extension OpenRouter.AlignmentRule.Watch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "content": .content
            case "tool_calls": .toolCalls
            case "refusal": .refusal
            case "images": .images
            case "audio": .audio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .content: "content"
        case .toolCalls: "tool_calls"
        case .refusal: "refusal"
        case .images: "images"
        case .audio: "audio"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AlignmentRule {
    public enum Watch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case content
        case toolCalls
        case refusal
        case images
        case audio
        case other(String)
    }
}
