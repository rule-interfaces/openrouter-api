public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSearchServerToolConfig: Hashable, Sendable, JSON.Coded {
        public var maxResults: Int64?

        public init(maxResults: Int64? = nil) {
            self.maxResults = maxResults
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicContainer: Hashable, Sendable, JSON.Coded {
        public var expiresAt: String
        public var id: String
        public var skills: [OpenRouter.AnthropicContainerSkill]?

        public init(expiresAt: String, id: String, skills: [OpenRouter.AnthropicContainerSkill]? = nil) {
            self.expiresAt = expiresAt
            self.id = id
            self.skills = skills
        }
    }
}
