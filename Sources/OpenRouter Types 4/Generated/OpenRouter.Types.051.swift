public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerationContentData: Hashable, Sendable, JSON.Coded {
        public var input: OpenRouter.GenerationContentData.Input
        public var output: OpenRouter.GenerationContentData.Output
        public var error: OpenRouter.GenerationContentError?

        public init(input: OpenRouter.GenerationContentData.Input, output: OpenRouter.GenerationContentData.Output, error: OpenRouter.GenerationContentError? = nil) {
            self.input = input
            self.output = output
            self.error = error
        }
    }
}

extension OpenRouter.GenerationContentData.Input {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenRouter.has(json, ["prompt"]) { return .prompt(try OpenRouter.GenerationContentData.Input.Prompt.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["messages"]) { return .messages(try OpenRouter.GenerationContentData.Input.Messages.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .prompt(let value): try OpenRouter.GenerationContentData.Input.Prompt.coder.json(value)
                case .messages(let value): try OpenRouter.GenerationContentData.Input.Messages.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.GenerationContentData.Input {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prompt: Hashable, Sendable, JSON.Coded {
        public var prompt: String

        public init(prompt: String) {
            self.prompt = prompt
        }
    }
}

extension OpenRouter.GenerationContentData.Input {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var messages: [JSON]

        public init(messages: [JSON]) {
            self.messages = messages
        }
    }
}

extension OpenRouter.GenerationContentData {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case prompt(OpenRouter.GenerationContentData.Input.Prompt)
        indirect case messages(OpenRouter.GenerationContentData.Input.Messages)
        case other(JSON)
    }
}

extension OpenRouter.GenerationContentData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        public var completion: String?
        public var reasoning: String?

        public init(completion: String? = nil, reasoning: String? = nil) {
            self.completion = completion
            self.reasoning = reasoning
        }
    }
}
