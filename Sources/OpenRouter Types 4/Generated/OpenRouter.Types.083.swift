public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseOutputText: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: OpenRouter.ResponseOutputText.TypeValue
        public var annotations: [OpenRouter.OpenAIResponsesAnnotation]?
        public var logprobs: [OpenRouter.ResponseOutputText.Logprobs]?

        public init(text: String, annotations: [OpenRouter.OpenAIResponsesAnnotation]? = nil, logprobs: [OpenRouter.ResponseOutputText.Logprobs]? = nil) {
            self.text = text
            self.annotations = annotations
            self.logprobs = logprobs
            self.type = .outputText
        }

        private init(text: String, type: OpenRouter.ResponseOutputText.TypeValue, annotations: [OpenRouter.OpenAIResponsesAnnotation]?, logprobs: [OpenRouter.ResponseOutputText.Logprobs]?) {
            self.text = text
            self.type = type
            self.annotations = annotations
            self.logprobs = logprobs
        }
    }
}

extension OpenRouter.ResponseOutputText.Logprobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopLogprobs: Hashable, Sendable, JSON.Coded {
        public var bytes: [Int64]
        public var logprob: Double
        public var token: String

        public init(bytes: [Int64], logprob: Double, token: String) {
            self.bytes = bytes
            self.logprob = logprob
            self.token = token
        }
    }
}

extension OpenRouter.ResponseOutputText.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ResponseOutputText {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Logprobs: Hashable, Sendable, JSON.Coded {
        public var bytes: [Int64]
        public var logprob: Double
        public var token: String
        public var topLogprobs: [OpenRouter.ResponseOutputText.Logprobs.TopLogprobs]

        public init(bytes: [Int64], logprob: Double, token: String, topLogprobs: [OpenRouter.ResponseOutputText.Logprobs.TopLogprobs]) {
            self.bytes = bytes
            self.logprob = logprob
            self.token = token
            self.topLogprobs = topLogprobs
        }
    }
}

extension OpenRouter.ResponseOutputText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outputText = "output_text"
    }
}
