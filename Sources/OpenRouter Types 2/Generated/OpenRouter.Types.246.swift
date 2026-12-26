public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerToolOutputName: Hashable, Sendable, JSON.Coded {
        public var apiFormat: OpenRouter.ServerToolOutputName.ApiFormat
        public var type: String
        public var name: String?

        public init(apiFormat: OpenRouter.ServerToolOutputName.ApiFormat, type: String, name: String? = nil) {
            self.apiFormat = apiFormat
            self.type = type
            self.name = name
        }
    }
}

extension OpenRouter.ServerToolOutputName.ApiFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "responses": .responses
            case "chat-completions": .chatCompletions
            case "anthropic-messages": .anthropicMessages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .responses: "responses"
        case .chatCompletions: "chat-completions"
        case .anthropicMessages: "anthropic-messages"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ServerToolOutputName {
    public enum ApiFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case responses
        case chatCompletions
        case anthropicMessages
        case other(String)
    }
}
