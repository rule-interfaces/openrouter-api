public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnifiedBenchmarkPricing: Hashable, Sendable, JSON.Coded {
        public var completion: String
        public var prompt: String

        public init(completion: String, prompt: String) {
            self.completion = completion
            self.prompt = prompt
        }
    }
}
