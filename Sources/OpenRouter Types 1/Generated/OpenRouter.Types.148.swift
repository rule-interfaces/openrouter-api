public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicRefusalStopDetails: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.AnthropicRefusalStopDetails.TypeValue
        public var category: OpenRouter.AnthropicRefusalStopDetails.Category?
        public var explanation: String?

        public init(category: OpenRouter.AnthropicRefusalStopDetails.Category? = nil, explanation: String? = nil) {
            self.category = category
            self.explanation = explanation
            self.type = .refusal
        }

        private init(type: OpenRouter.AnthropicRefusalStopDetails.TypeValue, category: OpenRouter.AnthropicRefusalStopDetails.Category?, explanation: String?) {
            self.type = type
            self.category = category
            self.explanation = explanation
        }
    }
}

extension OpenRouter.AnthropicRefusalStopDetails.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cyber": .cyber
            case "bio": .bio
            case "frontier_llm": .frontierLlm
            case "reasoning_extraction": .reasoningExtraction
            case "general_harms": .generalHarms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cyber: "cyber"
        case .bio: "bio"
        case .frontierLlm: "frontier_llm"
        case .reasoningExtraction: "reasoning_extraction"
        case .generalHarms: "general_harms"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AnthropicRefusalStopDetails.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicRefusalStopDetails {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cyber
        case bio
        case frontierLlm
        case reasoningExtraction
        case generalHarms
        case other(String)
    }
}

extension OpenRouter.AnthropicRefusalStopDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case refusal
    }
}
