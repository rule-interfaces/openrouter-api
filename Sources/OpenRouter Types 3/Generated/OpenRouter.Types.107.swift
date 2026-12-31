public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubagentServerToolConfig: Hashable, Sendable, JSON.Coded {
        public var inheritFunctions: Bool?
        public var inheritedFunctionNames: [String]?
        public var instructions: String?
        public var maxCompletionTokens: Int64?
        public var maxToolCalls: Int64?
        public var model: String?
        public var name: String?
        public var reasoning: OpenRouter.SubagentReasoning?
        public var temperature: Double?
        public var tools: [OpenRouter.SubagentNestedTool]?

        public init(
            inheritFunctions: Bool? = nil,
            inheritedFunctionNames: [String]? = nil,
            instructions: String? = nil,
            maxCompletionTokens: Int64? = nil,
            maxToolCalls: Int64? = nil,
            model: String? = nil,
            name: String? = nil,
            reasoning: OpenRouter.SubagentReasoning? = nil,
            temperature: Double? = nil,
            tools: [OpenRouter.SubagentNestedTool]? = nil
        ) {
            self.inheritFunctions = inheritFunctions
            self.inheritedFunctionNames = inheritedFunctionNames
            self.instructions = instructions
            self.maxCompletionTokens = maxCompletionTokens
            self.maxToolCalls = maxToolCalls
            self.model = model
            self.name = name
            self.reasoning = reasoning
            self.temperature = temperature
            self.tools = tools
        }
    }
}
