public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetGuardrailResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.Guardrail

        public init(data: OpenRouter.Guardrail) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateGuardrailResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.Guardrail

        public init(data: OpenRouter.Guardrail) {
            self.data = data
        }
    }
}
