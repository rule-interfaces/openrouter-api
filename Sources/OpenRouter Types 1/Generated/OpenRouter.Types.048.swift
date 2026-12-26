public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostDetails: Hashable, Sendable, JSON.Coded {
        public var upstreamInferenceCompletionsCost: Double
        public var upstreamInferencePromptCost: Double
        public var serverToolCost: Double?
        public var upstreamInferenceCost: Double?
        public var upstreamInferenceRequestCost: Double?

        public init(
            upstreamInferenceCompletionsCost: Double,
            upstreamInferencePromptCost: Double,
            serverToolCost: Double? = nil,
            upstreamInferenceCost: Double? = nil,
            upstreamInferenceRequestCost: Double? = nil
        ) {
            self.upstreamInferenceCompletionsCost = upstreamInferenceCompletionsCost
            self.upstreamInferencePromptCost = upstreamInferencePromptCost
            self.serverToolCost = serverToolCost
            self.upstreamInferenceCost = upstreamInferenceCost
            self.upstreamInferenceRequestCost = upstreamInferenceRequestCost
        }
    }
}
