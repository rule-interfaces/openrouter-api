public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListGuardrailsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.Guardrail]
        public var totalCount: Int64

        public init(data: [OpenRouter.Guardrail], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateGuardrailResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.Guardrail

        public init(data: OpenRouter.Guardrail) {
            self.data = data
        }
    }
}
