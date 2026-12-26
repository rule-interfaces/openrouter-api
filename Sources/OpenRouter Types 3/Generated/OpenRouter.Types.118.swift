public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerationContentError: Hashable, Sendable, JSON.Coded {
        public var previousErrors: [OpenRouter.GenerationContentErrorAttempt]
        public var message: String?
        public var providerName: String?
        public var raw: String?
        public var status: Int64?

        public init(previousErrors: [OpenRouter.GenerationContentErrorAttempt], message: String? = nil, providerName: String? = nil, raw: String? = nil, status: Int64? = nil) {
            self.previousErrors = previousErrors
            self.message = message
            self.providerName = providerName
            self.raw = raw
            self.status = status
        }
    }
}
