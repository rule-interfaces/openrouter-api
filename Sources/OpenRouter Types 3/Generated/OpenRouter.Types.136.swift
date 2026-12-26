public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerToolInputName: Hashable, Sendable, JSON.Coded {
        public var apiFormats: [OpenRouter.ServerToolInputName.ApiFormats]
        public var outputNames: [OpenRouter.ServerToolOutputName]
        public var type: String

        public init(apiFormats: [OpenRouter.ServerToolInputName.ApiFormats], outputNames: [OpenRouter.ServerToolOutputName], type: String) {
            self.apiFormats = apiFormats
            self.outputNames = outputNames
            self.type = type
        }
    }
}

extension OpenRouter.ServerToolInputName.ApiFormats {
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

extension OpenRouter.ServerToolInputName {
    public enum ApiFormats: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case responses
        case chatCompletions
        case anthropicMessages
        case other(String)
    }
}
