public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvisorServerToolConfig: Hashable, Sendable, JSON.Coded {
        public var forwardTranscript: Bool?
        public var instructions: String?
        public var maxCompletionTokens: Int64?
        public var model: String?
        public var name: String?
        public var reasoning: OpenRouter.AdvisorReasoning?
        public var stream: Bool?
        public var temperature: Double?

        public init(
            forwardTranscript: Bool? = nil,
            instructions: String? = nil,
            maxCompletionTokens: Int64? = nil,
            model: String? = nil,
            name: String? = nil,
            reasoning: OpenRouter.AdvisorReasoning? = nil,
            stream: Bool? = nil,
            temperature: Double? = nil
        ) {
            self.forwardTranscript = forwardTranscript
            self.instructions = instructions
            self.maxCompletionTokens = maxCompletionTokens
            self.model = model
            self.name = name
            self.reasoning = reasoning
            self.stream = stream
            self.temperature = temperature
        }
    }
}
