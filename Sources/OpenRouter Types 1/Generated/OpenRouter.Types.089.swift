public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityItem: Hashable, Sendable, JSON.Coded {
        public var byokUsageInference: Double
        public var cachedTokens: Int64
        public var completionTokens: Int64
        public var date: String
        public var endpointId: String
        public var model: String
        public var modelPermaslug: String
        public var promptTokens: Int64
        public var providerName: String
        public var reasoningTokens: Int64
        public var requests: Int64
        public var usage: Double
        public var workspaceId: String?

        public init(
            byokUsageInference: Double,
            cachedTokens: Int64,
            completionTokens: Int64,
            date: String,
            endpointId: String,
            model: String,
            modelPermaslug: String,
            promptTokens: Int64,
            providerName: String,
            reasoningTokens: Int64,
            requests: Int64,
            usage: Double,
            workspaceId: String? = nil
        ) {
            self.byokUsageInference = byokUsageInference
            self.cachedTokens = cachedTokens
            self.completionTokens = completionTokens
            self.date = date
            self.endpointId = endpointId
            self.model = model
            self.modelPermaslug = modelPermaslug
            self.promptTokens = promptTokens
            self.providerName = providerName
            self.reasoningTokens = reasoningTokens
            self.requests = requests
            self.usage = usage
            self.workspaceId = workspaceId
        }
    }
}
